FROM nginx:stable
LABEL maintainer="abdelfadeel.farag@stud.th-deg.de"
ARG BUILD_DATE
LABEL org.label-schema.build-date=$BUILD_DATE

RUN mkdir /etc/nginx/sites-available && rm /etc/nginx/conf.d/default.conf
ADD nginx.conf /etc/nginx/

COPY scripts /root/scripts/
#COPY certs /etc/ssl/
RUN mkdir /etc/nginx/templates/
COPY sites/* /etc/nginx/templates/

ARG WEB_REVERSE_PROXY_PORT=8000
ARG WEB_SSL=false
ARG SELF_SIGNED=false
ARG NO_DEFAULT=false

ENV WEB_REVERSE_PROXY_PORT=$WEB_REVERSE_PROXY_PORT
ENV WEB_SSL=$WEB_SSL
ENV SELF_SIGNED=$SELF_SIGNED
ENV NO_DEFAULT=$NO_DEFAULT

RUN /bin/bash /root/scripts/build-nginx.sh

CMD nginx

FROM python:3.12-alpine

RUN apk add --no-cache caddy sqlite

WORKDIR /app

COPY Caddyfile /etc/caddy/Caddyfile
COPY site /srv

RUN mkdir -p /data

EXPOSE 80

CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
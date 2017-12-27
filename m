From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Wed, 27 Dec 2017 22:55:57 +0000
Message-ID: <33116.c354191420@nixpkgs.nixlore.dev>
In-Reply-To: <33116@nixpkgs.nixlore.dev>
References: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116#issuecomment-354191420
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contents of 6mvj4mlb8ldpa33wdp2i13fq6a81r3d8-nginx.conf

```
user nginx nginx;
error_log stderr;
daemon off;



events {
  
}


http {
  include /nix/store/hzfvxq1g1awvzabhhzlmbgsyfxarf9f8-nginx-1.12.1/conf/mime.types;
  include /nix/store/hzfvxq1g1awvzabhhzlmbgsyfxarf9f8-nginx-1.12.1/conf/fastcgi.conf;
  include /nix/store/hzfvxq1g1awvzabhhzlmbgsyfxarf9f8-nginx-1.12.1/conf/uwsgi_params;

  
  

  # optimisation
sendfile on;
tcp_nopush on;
tcp_nodelay on;
keepalive_timeout 65;
types_hash_max_size 2048;


  ssl_protocols TLSv1.2;
  ssl_ciphers EECDH+aRSA+AESGCM:EDH+aRSA:EECDH+aRSA:+AES256:+AES128:+SHA1:!CAMELLIA:!SEED:!3DES:!DES:!RC4:!eNULL;
  

  ssl_session_cache shared:SSL:42m;
ssl_session_timeout 23m;
ssl_ecdh_curve secp384r1;
ssl_prefer_server_ciphers on;
ssl_stapling on;
ssl_stapling_verify on;


  gzip on;
gzip_disable "msie6";
gzip_proxied any;
gzip_comp_level 9;
gzip_types text/plain text/css application/json application/javascript text/xml application/xml application/xml+rss text/javascript;
gzip_vary on;


  proxy_redirect          off;
proxy_connect_timeout   90;
proxy_send_timeout      90;
proxy_read_timeout      90;
proxy_http_version      1.0;
include /nix/store/1xx57vizpzwz22b0al0cwbqv8sp9zyix-nginx-recommended-proxy-headers.conf;


  # $connection_upgrade is used for websocket proxying
  map $http_upgrade $connection_upgrade {
      default upgrade;
      ''      close;
  }
  client_max_body_size 10m;

  server_tokens off;

  

  

server {
  listen 0.0.0.0:80 ;
listen [::]:80 ;
  server_name joseph-long.com www.joseph-long.com;
  location /.well-known/acme-challenge {
  
  root /var/lib/acme/acme-challenge;
  auth_basic off;
}


  
  
  

  

  location / {
  
  
  
  
  
  root /srv/www;
  
  
  
}


  
}


  

  
}




```

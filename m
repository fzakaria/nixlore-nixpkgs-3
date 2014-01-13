From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Mon, 13 Jan 2014 13:39:55 +0000
Message-ID: <487.c32169622@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-32169622
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't do much PHP either, but I was doing some proof-of-concept. The most finicky part was the nginx location line and the parameter passing. Here's what worked for me. The lines that refer to opcache depend on PR #1487. 
Good luck! 

```
{ config, pkgs, ... }:


let "php54" = {
        daemonCfg.id = "php54";
        daemonCfg.php = pkgs.php5_4fpm;
        daemonCfg.phpIniLines = ''
ping.path = /ping
zend_extension=${pkgs.php_opcache}/lib/php/extensions/opcache.so
opcache.enable=1
opcache.memory_consumption=128
opcache.interned_strings_buffer=8
opcache.max_accelerated_files=4000
opcache.revalidate_freq=60
opcache.fast_shutdown=1
opcache.enable_cli=1
'';
        poolItemCfg = {
            user = "nginx";
            group = "nginx";
            listen = { owner = config.services.nginx.user; group = config.services.nginx.group; mode = "0700"; };
            slowlog = "/srv/php/slowlog";
        };
    };
in
{
  environment.systemPackages = with pkgs; [ php5_4 php_opcache ];

  services.nginx.enable = true;
  services.nginx.config = ''
worker_processes 2;  # 2*number of CPUs
events {
  worker_connections 8192;
}
worker_rlimit_nofile 32768;
http {

    server {
    listen 0.0.0.0:4040;
    root /srv/php;
    location / {
        try_files $uri $uri/ = 404;
    }

    location ~ ^(.+\.php)(.*)$ {
        fastcgi_pass unix:${config.services.phpfpm.socketPathFun php54};
        fastcgi_index index.php;

        fastcgi_param   QUERY_STRING            $query_string;
        fastcgi_param   REQUEST_METHOD          $request_method;
        fastcgi_param   CONTENT_TYPE            $content_type;
        fastcgi_param   CONTENT_LENGTH          $content_length;

        fastcgi_param   SCRIPT_FILENAME         $document_root$fastcgi_script_name;
        fastcgi_param   SCRIPT_NAME             $fastcgi_script_name;
        fastcgi_param   PATH_INFO               $fastcgi_path_info;
        fastcgi_param   PATH_TRANSLATED     $document_root$fastcgi_path_info;
        fastcgi_param   REQUEST_URI             $request_uri;
        fastcgi_param   DOCUMENT_URI            $document_uri;
        fastcgi_param   DOCUMENT_ROOT           $document_root;
        fastcgi_param   SERVER_PROTOCOL         $server_protocol;

        fastcgi_param   GATEWAY_INTERFACE       CGI/1.1;
        fastcgi_param   SERVER_SOFTWARE         nginx/$nginx_version;

        fastcgi_param   REMOTE_ADDR             $remote_addr;
        fastcgi_param   REMOTE_PORT             $remote_port;
        fastcgi_param   SERVER_ADDR             $server_addr;
        fastcgi_param   SERVER_PORT             $server_port;
        fastcgi_param   SERVER_NAME             $server_name;

        fastcgi_param   HTTPS                   $https;

        # PHP only, required if PHP was built with --enable-force-cgi-redirect
        fastcgi_param   REDIRECT_STATUS         200;

    }
}
}
'';

  services.phpfpm.enable = true;
  services.phpfpm.pools = [ php54 ];
}
```

From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Fri, 20 Jan 2017 18:50:48 +0000
Message-ID: <19139.c274149308@nixpkgs.nixlore.dev>
In-Reply-To: <19139@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#issuecomment-274149308
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92
```nix
services.nginx = {
  enable = true;
  virtualHosts = {
    "example.com" = {
      root = "/var/www";
      locations."/".extraConfig = ''
        include ${pkgs.nginx}/conf/uwsgi_params;
        uwsgi_modifier1 14;
        uwsgi_pass unix:${config.services.uwsgi.instance.vassals.php.socket};
      '';
    };
  };
};

services.uwsgi = {
  enable = true;
  user = "nginx";
  group = "nginx";
  instance = {
    type = "emperor";
    vassals = {
      php = {
        type = "normal";
        socket = "/run/uwsgi/php.sock";
        master = true;
        vacuum = true;
        processes = 4;
        cheaper = 1;
        php-sapi-name = "apache"; # performance tweak
        socket-modifier1 = 14;
        php-index = "index.php";
        php-set = [ "session.save_handler=files" "session.save_path=/var/www/sessions" ]; # fixes session issues with Nextcloud
        plugins = [ "php" ];
      };
    };
  };
  plugins = [ "php" ];
};
```
index.php:
```php
<?php phpinfo(); ?>
```

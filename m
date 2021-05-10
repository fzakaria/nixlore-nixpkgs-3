From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Mon, 10 May 2021 21:10:26 +0000
Message-ID: <84446.c837348087@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-837348087
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being offtopic, but I also added support for Caddy:

```
  (mkIf (cfg.webserver == "caddy") {
    services.caddy = {
      enable = true;
      config = toString (mapAttrsToList ( hostName: cfg: "
        http://${hostName}  {

          root    * /${pkg hostName cfg}/share/wordpress
          file_server

          php_fastcgi unix/${config.services.phpfpm.pools."wordpress-${hostName}".socket}

          @uploads {
            path_regexp path /uploads\/(.*)\.php
          }
          rewrite @uploads /

          @wp-admin {
            path  not ^\/wp-admin/*
          }
          rewrite @wp-admin {path}/index.php?{query}

        }
      ") eachSite);
    };
  })
```

Since this also requires changes to the caddy.nix module (it also have to support user and group options), it is too early for a seperate or new pull request. But I like this approach and is working very well :)

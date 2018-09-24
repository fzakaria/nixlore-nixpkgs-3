From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 14:59:56 +0000
Message-ID: <47159.rc219869745@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc219862984@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc219862984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219869745
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -71,6 +71,16 @@ with lib;
>          These lines go to the end of the location verbatim.
>        '';
>      };
> +
> +    priority = mkOption {

```
            locations = {
              "= /robots.txt" = {
                priority = 100;
                extraConfig = ''
                  allow all;
                  log_not_found off;
                  access_log off;
                '';
              };
...
```

Implementation in `nixos/modules/services/nginx/default.nix`:
```
...
  '') (sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations)));
...
```

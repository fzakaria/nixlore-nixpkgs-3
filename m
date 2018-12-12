From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Wed, 12 Dec 2018 19:12:24 +0000
Message-ID: <51918.rc241148117@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241148117
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -76,7 +76,7 @@ in {
>  
>      prunePaths = mkOption {
>        type = listOf path;
> -      default = ["/tmp" "/var/tmp" "/var/cache" "/var/lock" "/var/run" "/var/spool" "/nix/store"];
> +      default = ["/tmp" "/run" "/var/tmp" "/var/cache" "/var/lock" "/var/run" "/var/spool" "/nix/store"];

This probably should be
```suggestion
      default = ["/tmp" "/var/tmp" "/var/cache" "/run/lock" "/run" "/var/spool" "/nix/store"];
```

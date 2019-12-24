From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Tue, 24 Dec 2019 16:53:57 +0000
Message-ID: <73223.rc361200421@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r361200421
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -133,14 +128,16 @@ let
> [...]
> -          group = poolOpts.group;
> +        settings = mapAttrs (name: mkDefault) {
> +          "listen" = poolOpts.socket;
> +          "listen.owner" = poolOpts.user;
> +          "listen.group" = poolOpts.group;
> +          "listen.mode" = "0660";
> +          "user" = poolOpts.user;
> +          "group" = poolOpts.group;

This options not used
```
дек 24 19:50:05 NixOS-Test php-fpm[6321]: [NOTICE] [pool test-02] 'user' directive is ignored when FPM is not running as root
дек 24 19:50:05 NixOS-Test php-fpm[6321]: [NOTICE] [pool test-02] 'group' directive is ignored when FPM is not running as root
```

From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Wed, 05 Jun 2019 14:01:35 +0000
Message-ID: <62153.rc290753425@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc290748454@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc290748454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r290753425
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,245 @@ let
> [...]
> -      browseDomains = mkOption {
> -        default = [ ];
> -        example = [ "0pointer.de" "zeroconf.org" ];
> -        description = ''
> -          List of non-local DNS domains to be browsed.
> -        '';
> -      };
> +    openFirewall = mkOption {

Ah good, I'd prefer it to be like that as well, didn't want to change the current behaviour when refactoring though. I'll set it to false :+1:

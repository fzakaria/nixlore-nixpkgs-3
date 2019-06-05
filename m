From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Wed, 05 Jun 2019 14:09:19 +0000
Message-ID: <62153.rc290757454@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc290748454@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc290748454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r290757454
X-GitHub-Login: flokli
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

Ah, missed that part that we previously already opened the firewall unconditionally.

In that case, I guess it's fine to have that option, keep it set to true (to not break things), and allow people to set it to false and restrict the firewall.

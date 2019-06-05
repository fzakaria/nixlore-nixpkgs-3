From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Wed, 05 Jun 2019 13:57:22 +0000
Message-ID: <62153.rc290751316@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc290748454@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc290748454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r290751316
X-GitHub-Login: elseym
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

changing this would probably break something: https://github.com/NixOS/nixpkgs/pull/62153/files#diff-3d530481bce69e8dfb7d962446f9d8faL249

i think in this case it's a good idea to have the option to not open the port.

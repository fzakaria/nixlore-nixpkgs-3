From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Sat, 01 Jun 2019 13:13:25 +0000
Message-ID: <62153.rc289604374@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc289579773@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc289579773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289604374
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> -        description = ''
> -          Number of resource records to be cached per interface. Use 0 to
> -          disable caching. Avahi daemon defaults to 4096 if not set.
> -        '';
> +      workstation = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''Whether to register a service of type "_workstation._tcp" on the local LAN.'';

what do you think about keeping a consistent style by inserting line breaks right after the opening and before the closing quotes (as one would do with multiline-descriptions)?

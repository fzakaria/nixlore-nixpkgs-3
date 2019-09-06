From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 16:40:35 +0000
Message-ID: <57123.rc321818802@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.bc61a1b6695a@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.bc61a1b6695a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321818802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -36,8 +41,110 @@ let
> [...]
> +      description = ''
> +        If we're in hydra, we can dispense with the more verbose error
> +        messages and make problems easier to spot.
> +      '';
> +    };
> +
> +    allowBroken = mkMeta {
> +      default = builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";

It would be nice if all the impurities could be put into a separate module which then gets imported with `imports = [ ./impure.nix ]`. With nixpkgs becoming a [Flake](https://github.com/NixOS/rfcs/pull/49) eventually, these impurities will have to be removed, so this would be a good preparation. And it's nice to know all impurities upfront too.

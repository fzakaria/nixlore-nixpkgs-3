From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Thu, 07 Nov 2019 00:45:15 +0000
Message-ID: <72949.rc343402147@nixpkgs.nixlore.dev>
In-Reply-To: <72949.patch.7a71057cd6d1@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev> <72949.patch.7a71057cd6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949#discussion_r343402147
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -141,7 +144,11 @@ rec {
> [...]
>        };
>  
> -  applyIfFunction = key: f: args@{ config, options, lib, ... }: if isFunction f then
> +
> +  applyIfFunction = key: f: args@{ config, options, lib, ... }:
> +    # We only want to apply module arguments if we're actually dealing with a
> +    # module function, an opaque wrapper isn't one
> +    if isFunction f && ! isOpaqueWrapper f then

This right here is a bit hacky. It's needed because the module system assumes that if you have a function as a module, it must be a NixOS module function. This worked fine with `imports = [ (mkMerge [ ... ]) ];` previously, because `mkMerge` didn't return a function but an attrset. But with this change it does. So we need to prevent it trying to call the opaque wrapper function (which is really just an implementation detail) with NixOS arguments.

I'll argue that the module system allowing both attribute sets and functions as modules on a guessing basis is hacky already, so this is just a counter-hack!

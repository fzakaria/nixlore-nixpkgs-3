From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Thu, 05 Mar 2020 10:04:45 +0000
Message-ID: <81713.rc388191467@nixpkgs.nixlore.dev>
In-Reply-To: <81713.patch.b63f684b3d0b@nixpkgs.nixlore.dev>
References: <81713@nixpkgs.nixlore.dev> <81713.patch.b63f684b3d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713#discussion_r388191467
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -131,7 +131,10 @@ rec {
>        origArgs = auto // args;
>        pkgs = f origArgs;
>        mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
> -    in lib.mapAttrs mkAttrOverridable pkgs;
> +    in
> +      if lib.isDerivation pkgs then throw
> +        "function callPackages called on a *single* derivation `${pkgs.name or "<unknown-name>"}`."
> +      else lib.mapAttrs mkAttrOverridable pkgs;

Parenthetical to this PR but doing a `mapAttrs` over all of `pkgs` seems like a really bad idea for performance. Hadn't noticed that before.

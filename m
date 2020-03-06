From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Fri, 06 Mar 2020 11:08:49 +0000
Message-ID: <81713.rc388844430@nixpkgs.nixlore.dev>
In-Reply-To: <81713.patch.b63f684b3d0b@nixpkgs.nixlore.dev>
References: <81713@nixpkgs.nixlore.dev> <81713.patch.b63f684b3d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713#discussion_r388844430
X-GitHub-Login: infinisil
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

I suggest this message instead: "`callPackages` was called on a single derivation `${pkgs.name or "<unknown-name>"}`, but it should be called on a set of derivations instead"

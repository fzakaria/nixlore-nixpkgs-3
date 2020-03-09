From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Mon, 09 Mar 2020 17:39:54 +0000
Message-ID: <81713.rc389852437@nixpkgs.nixlore.dev>
In-Reply-To: <81713.rc388844430@nixpkgs.nixlore.dev>
References: <81713@nixpkgs.nixlore.dev> <81713.rc388844430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713#discussion_r389852437
X-GitHub-Login: vcunat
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

Or the other way, we may suggest using `callPackage` instead.  I'd expect that to be the action to take in most cases.

In any case, my main point is to prevent these mistakes from reaching our master; I don't feel strongly about particular formulation of the message.

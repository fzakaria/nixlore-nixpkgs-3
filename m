From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.callPackages(With): guard against a repeated mistake
Date: Tue, 10 Mar 2020 21:09:15 +0000
Message-ID: <81713.rc390613120@nixpkgs.nixlore.dev>
In-Reply-To: <81713.rc388844430@nixpkgs.nixlore.dev>
References: <81713@nixpkgs.nixlore.dev> <81713.rc388844430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81713#discussion_r390613120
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

Sounds good, I suggest this then: "`callPackages` was called on the single derivation `${pkgs.name or "<unknown-name>"}`, did you mean to use `callPackage` instead?"

I think good error messages are very important, they can make a big difference to user experience.

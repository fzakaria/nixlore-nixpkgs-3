From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 09:52:42 +0000
Message-ID: <84122.rc405401659@nixpkgs.nixlore.dev>
In-Reply-To: <84122.rc402730665@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev> <84122.rc402730665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405401659
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -133,9 +137,7 @@ rec {
>        mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
>      in
>        if lib.isDerivation pkgs then throw
> -        ("function `callPackages` was called on a *single* derivation "
> -          + ''"${pkgs.name or "<unknown-name>"}";''
> -          + " did you mean to use `callPackage` instead?")
> +        ("function `callPackages` was called on a *single* derivation " + ''"${pkgs.name or "<unknown-name>"}";'' + " did you mean to use `callPackage` instead?")

The latest commit on nixpkgs-fmt remove auto wrap on binops.

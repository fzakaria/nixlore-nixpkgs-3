From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:29:59 +0000
Message-ID: <84122.rc402730665@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402730665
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

binops: I'm not sure do we need to wrap it up or not. But looking at binops' rule, there will be no space between `+`

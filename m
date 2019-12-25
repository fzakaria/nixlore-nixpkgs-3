From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 25 Dec 2019 03:01:17 +0000
Message-ID: <76349.rc361246198@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361070667@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361070667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361246198
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,46 +281,28 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -        packageInputs = map getBuildInputs selected;
> -
> -        name = if pkgs.lib.length selected == 1
> -          then "ghc-shell-for-${(pkgs.lib.head selected).name}"
> -          else "ghc-shell-for-packages";
> +        pname = if pkgs.lib.length selected == 1
> +          then (pkgs.lib.head selected).name
> +          else "packages";

Ah, I see how this works.  Thanks for pointing this out.

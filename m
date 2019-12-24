From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 18:13:51 +0000
Message-ID: <76349.rc361209471@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361070667@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361070667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361209471
X-GitHub-Login: Ericson2314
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

I agree, and it's still there! The `ghc-shell-for-` is always added by the `env` now, so this is just a sneaky way to end up with the same result.

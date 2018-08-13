From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next
Date: Mon, 13 Aug 2018 11:34:54 +0000
Message-ID: <44867.rc209576495@nixpkgs.nixlore.dev>
In-Reply-To: <44867@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867#discussion_r209576495
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -139,37 +139,40 @@ stdenv.mkDerivation rec {
> [...]
> +    "-exceptions" "-xmlpatterns"
> +
> +    "-make" "libs" "-make" "tools" "-make" "translations"
> +    "-no-phonon" (mk buildWebkit "webkit") (mk buildMultimedia "multimedia") "-audio-backend"
> +  ]) ++ [
> +    (mk demos "make") "demos"
> +    (mk examples "make") "examples"
> +    (mk docs "make") "docs"

This expands to `-no-make docs` instead of the previous `-nomake docs`, so qt48 will pass the seemingly incorrect `-no-make docs`. Though due to `mk` doing the opposite the problem arises with [qt48Full](https://hydra.nixos.org/build/79362276/nixlog/2).

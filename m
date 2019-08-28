From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ensure blas produces pkg config files
Date: Wed, 28 Aug 2019 15:50:12 +0000
Message-ID: <67629.rc318658840@nixpkgs.nixlore.dev>
In-Reply-To: <67629.patch.5a14342ce163@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev> <67629.patch.5a14342ce163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629#discussion_r318658840
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
> @@ -44,6 +44,19 @@ stdenv.mkDerivation rec {
>      install ${dashD} -m755 libblas.so.${version} "$out/lib/libblas.so.${version}"
>      ln -s libblas.so.${version} "$out/lib/libblas.so.3"
>      ln -s libblas.so.${version} "$out/lib/libblas.so"
> +    # Write pkgconfig aliases. Upstream report:
> +    # https://github.com/xianyi/OpenBLAS/issues/1740
> +    # This is a copy from openblas/default.nix
> +    mkdir $out/lib/pkgconfig
> +    for alias in blas cblas lapack; do

This package only contains `blas`. `cblas` and `lapack` are not part of this package. However `openblas` provides those interfaces.

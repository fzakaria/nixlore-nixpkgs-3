From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 20:36:36 +0000
Message-ID: <52543.rc243066736@nixpkgs.nixlore.dev>
In-Reply-To: <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev> <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#discussion_r243066736
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -43,16 +30,23 @@ stdenvNoCC.mkDerivation rec {
>    '' else ''
>      rpmextract rpm/intel-mkl-common-c-${date}-${rel}-${date}-${rel}.noarch.rpm
>      rpmextract rpm/intel-mkl-core-rt-${date}-${rel}-${date}-${rel}.x86_64.rpm
> +    rpmextract rpm/intel-openmp-19.0.0-${rel}-19.0.0-${rel}.x86_64.rpm

This is the meat of the change: we're just unpacking this extra RPM and putting it next to `libmkl_rt.so` so it has its dependencies available.  Since this comes in the same src tarball, we can maintain this package as an efficient fixed-output derivation while still keeping the nix expression relatively simple.

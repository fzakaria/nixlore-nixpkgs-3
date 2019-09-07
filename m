From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 07 Sep 2019 21:44:54 +0000
Message-ID: <65041.rc321984263@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc321850571@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc321850571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r321984263
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,25 +1,50 @@
> -{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack }:
> +{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack
> +, mklSupport ? false, mkl ? null
> +}:

For magma? Magma is now merged and these diffs will be removed from the PR.


---


For pytorch:

Protobuf requires more digging to see how to correctly hook it into pytorch's build process since environment variables are masked. Really this means that I need to figure out how to build the nix derivation with https://github.com/pytorch/pytorch#adjust-build-options-optional. I'm on board, but I think this should be another PR.

MKLDNN is not yet in nix, the open PR is here: https://github.com/NixOS/nixpkgs/pull/68014. It's not clear that `USE_MKLDNN` does the thing you want, however, since I believe MKLDNN is built by default if mkl is present (hence the [mkldnn hack](https://github.com/NixOS/nixpkgs/blob/187025529c4edeb42ed7e688675083097ac05ff5/pkgs/development/python-modules/pytorch/default.nix#L142)). `USE_*` flags generally just toggle, from what I've seen, and I can't find anything in https://github.com/pytorch/pytorch/blob/v1.2.0/setup.py which would allow us to set the path. Using CMake directly might, but then I'd have to figure out how to partially run `buildPythonPackage` and then run `ccmake`. w.r.t. mkldnn I'm also a little concerned in version-matching if there isn't a clean configuration in the setup.py.

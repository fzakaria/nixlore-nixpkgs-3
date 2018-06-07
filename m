From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Thu, 07 Jun 2018 00:31:17 +0000
Message-ID: <41453.rc193598115@nixpkgs.nixlore.dev>
In-Reply-To: <41453.rc193182847@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev> <41453.rc193182847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#discussion_r193598115
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -31,10 +31,13 @@ buildPythonPackage rec {
> [...]
> +  #
> +  # Disable the tests "test_coerce_to_numpy" on aarch64.
>    checkPhase = ''
>      export HOME="$NIX_BUILD_TOP"
>      ${python.interpreter} runtests.py \
> -      ${if stdenv.cc.isClang or false then ''--exclude="(cpdef_extern_func|libcpp_algo)"'' else ""}
> +      ${if stdenv.cc.isClang or false then ''--exclude="(cpdef_extern_func|libcpp_algo)"'' else ""} \
> +      ${if stdenv.isArch64 or false then ''--exclude="test_coerce_to_numpy"''  else ""}

Actually, it appears, multiple exclude options are allowed: https://github.com/cython/cython/commit/7631e5d42665062fb2c140f067d70a393bf145f9

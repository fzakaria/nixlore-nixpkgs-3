From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Tue, 05 Jun 2018 18:52:55 +0000
Message-ID: <41453.rc193182847@nixpkgs.nixlore.dev>
In-Reply-To: <41453.patch.370f41b0e831@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev> <41453.patch.370f41b0e831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#discussion_r193182847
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

No ```or false``` here - stdenv.isArch64 is always defined.

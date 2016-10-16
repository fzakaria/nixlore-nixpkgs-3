From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Sun, 16 Oct 2016 17:20:45 +0000
Message-ID: <19585.rc83555648@nixpkgs.nixlore.dev>
In-Reply-To: <19585.rc83554302@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev> <19585.rc83554302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#discussion_r83555648
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy.nix b/pkgs/development/python-modules/numpy.nix
> @@ -12,6 +12,12 @@ in buildPythonPackage (args // rec {
>    buildInputs = args.buildInputs or [ gfortran nose ];
>    propagatedBuildInputs = args.propagatedBuildInputs or [ passthru.blas ];
>  
> +  patches = lib.optionals isPy27 [
> +    # See cpython 2.7 patches.
> +    # numpy.distutils is used by cython during it's check phase
> +    ./numpy-distutils-C++.patch

I made this patch myself. I don't see the point of reporting the issue before the main distutils patch is merged to python2, which won't happen.

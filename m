From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Wed, 26 Oct 2016 15:41:57 +0000
Message-ID: <19585.c256387898@nixpkgs.nixlore.dev>
In-Reply-To: <19585@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#issuecomment-256387898
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because this patch depends on the other one

> 26 окт. 2016 г., в 10:45, Frederik Rietdijk notifications@github.com написал(а):
> 
> @FRidh commented on this pull request.
> 
> In pkgs/development/python-modules/numpy.nix:
> 
> > @@ -12,6 +12,12 @@ in buildPythonPackage (args // rec {
> >    buildInputs = args.buildInputs or [ gfortran nose ];
> >    propagatedBuildInputs = args.propagatedBuildInputs or [ passthru.blas ];
> -  patches = lib.optionals isPy27 [
> -    # See cpython 2.7 patches.
> -    # numpy.distutils is used by cython during it's check phase
> -    ./numpy-distutils-C++.patch
>   it should probably be lib.optionals (isPy27 && !(stdenv.cc.isGNU or false))
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.

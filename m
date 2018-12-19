From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 20:33:30 +0000
Message-ID: <52543.rc243065891@nixpkgs.nixlore.dev>
In-Reply-To: <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev> <52543.patch.c28495ceb727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#discussion_r243065891
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numexpr/default.nix b/pkgs/development/python-modules/numexpr/default.nix
> @@ -16,16 +15,11 @@ buildPythonPackage rec {
> [...]
>  
>    # Remove existing site.cfg, use the one we built for numpy.
> -  # Somehow openmp needs to be added to LD_LIBRARY_PATH
> -  # https://software.intel.com/en-us/forums/intel-system-studio/topic/611682
>    preBuild = ''
>      rm site.cfg
>      ln -s ${numpy.cfg} site.cfg
> -    export LD_LIBRARY_PATH=${llvmPackages.openmp}/lib

This kind of stuff worked fine during the nix build and in nix shells, but fails immediately if you try to install and use it; this whole package as a whole has gotten significantly simpler now that we provide a sane default and just stick with Intel's recommendation to use a runtime LD_PRELOAD if you want something else, since it's not used at build-time and is binary compatible with the LLVM openmp.

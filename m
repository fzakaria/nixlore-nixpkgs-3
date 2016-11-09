From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Activate darwin build - Fixes #18194
Date: Wed, 09 Nov 2016 17:51:04 +0000
Message-ID: <20242.rc87242858@nixpkgs.nixlore.dev>
In-Reply-To: <20242.rc86942961@nixpkgs.nixlore.dev>
References: <20242@nixpkgs.nixlore.dev> <20242.rc86942961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20242#discussion_r87242858
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -20,14 +20,13 @@ composableDerivation.composableDerivation {} (fixed: rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  # Don't use optimization for gcc >= 4.3. That's said to be causing segfaults.
>    # Unset CC and CXX as they confuse libtool.
> -  preConfigure = "export CFLAGS=-O0 CXXFLAGS=-O0; unset CC CXX";

@LnL7: The [conda-forge/gdal-feedstock](https://github.com/conda-forge/gdal-feedstock), also doesn't disable any optimizations in the build. I can't really find any reference for the harmfulness of the optimizations. I don't think disabling optimizations is a good option for gdal. If there are segfaults when enabling optimizations this must be due to some parts of the code relying on undefined behaviour, i.e. a bug in gdal. The only thing I found is this: https://trac.osgeo.org/gdal/wiki/SupportedCompilers but it never states anything about optimization levels.

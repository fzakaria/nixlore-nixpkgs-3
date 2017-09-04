From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.geopandas: init at 0.3.0
Date: Mon, 04 Sep 2017 07:23:10 +0000
Message-ID: <28953.rc136757773@nixpkgs.nixlore.dev>
In-Reply-To: <28953.rc136753701@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev> <28953.rc136753701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953#discussion_r136757773
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21672,8 +21682,12 @@ in {
>        export LANG="en_US.UTF-8";
>      '';
>  
> -    patchPhase = ''
> -      sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.so'])|" shapely/geos.py
> +    patchPhase = let
> +      libgeos = if stdenv.isDarwin then "libgeos_c.dylib" else "libgeos_c.so";

I initially wanted to do it like that. However I realized that it can only be applied to the `libgeos_c` case, since for `libc` we actually need to link against the `libc.so.6` version, as `libc.so` is a linker ASCII text file which `load_dll` cannot deal with.
So I decided to be consistent and bind both `libgeos` and `libc`.
If you prefer to use `sharedLibraryExtension` in the libgeos-case, I can change it to that.

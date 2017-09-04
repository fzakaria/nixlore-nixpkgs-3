From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.geopandas: init at 0.3.0
Date: Mon, 04 Sep 2017 20:24:35 +0000
Message-ID: <28953.rc136867881@nixpkgs.nixlore.dev>
In-Reply-To: <28953.rc136753701@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev> <28953.rc136753701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953#discussion_r136867881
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

@FRidh: I incorporated your suggestion to use `sharedLibraryExtension` for libgeos_c

From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corrected postgresql support for gdal 3.0+
Date: Fri, 14 Feb 2020 20:36:37 +0000
Message-ID: <80127.rc379633222@nixpkgs.nixlore.dev>
In-Reply-To: <80127.rc379631124@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev> <80127.rc379631124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127#discussion_r379633222
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -20,22 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
>  
>    buildInputs = [ unzip libjpeg libtiff libpng proj openssl sqlite
>      libspatialite libgeotiff poppler hdf4 qhull giflib expat libxml2 ]
> -  ++ (with pythonPackages; [ python numpy wrapPython ])
> -  ++ stdenv.lib.optional stdenv.isDarwin libiconv
> -  ++ stdenv.lib.optionals netcdfSupport [ netcdf hdf5 curl ];
> +    ++ (with pythonPackages; [ python numpy wrapPython ])

I can test. Didn't tinker around with this to be honest. I did this change, because I wasn't able to use ogr2ogr with PG plugin.

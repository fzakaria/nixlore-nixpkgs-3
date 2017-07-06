From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Thu, 06 Jul 2017 06:34:40 +0000
Message-ID: <27152.rc125820798@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125820798
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -31,11 +31,12 @@ stdenv.mkDerivation rec {
> [...]
>      "-DHDF4_ENABLE_NETCDF=OFF"
> -    "-DHDF4_ENABLE_SZIP_ENCODING=ON"
> -    "-DHDF4_ENABLE_SZIP_SUPPORT=ON"
>      "-DHDF4_ENABLE_Z_LIB_SUPPORT=ON"
>      "-DHDF4_BUILD_FORTRAN=OFF"
>      "-DJPEG_DIR=${libjpeg}"
> +  ] ++ stdenv.lib.optionals (szip != null) [
> +    "-DHDF4_ENABLE_SZIP_ENCODING=ON"

@phile314-fh  `And this is first-time contributor.` is a claim introduced by @7c6f434c. He implied the same. Why is it suddenly a bad thing when I do it?

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Wed, 05 Jul 2017 16:52:06 +0000
Message-ID: <27152.rc125698865@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125698865
X-GitHub-Login: 7c6f434c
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

> Now, there is another class of users, the commercial user with a license to use szip encoding (or someone who believes the patent is not valid (which, incidentally is everyone in Europe(!)) who could still build the software including all the features, in particular the szip encoding (which is "-DHDF4_ENABLE_SZIP_ENCODING=ON").

It is false that for everyone in Europe () building `szip` is legally safe, as the restriction is in copyright license, too.

> if the user is building from source, then ENCODING should be ON.

It is false because even for local builds NixPkgs should produce free software unless explicitly specified, and everyone agrees that `szip` is unfree and so linking against it should be avoided.

> other PRs (with higher quality code)

And the ease of review is usually related to the number of lines changed, I don't know how to make GitHub sort by that… And this is first-time contributor.

As for the quality of code, I consider this way to make this change to be one of the optimal ways.

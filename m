From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Wed, 05 Jul 2017 20:16:43 +0000
Message-ID: <27152.rc125746024@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125746024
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

>They are just bad at writing down what they want.

But they write an explicit prohibition on uses of the code other than encoding and decoding SZIP format. I think what they are writing is close to what they mean.

> In its current form using szip as packaged in NixPkgs is only possible for commercial users with a license.

Of for non-commercial users.

> if someone would e-mail them, they would likely welcome people to distribute binary versions of it

That is probably true, but the NixPkgs policy decision is that we want it to be easy to check if your system is free-software-only (and find exceptions, if any). So even with an explicit permission to distribute binaries, the user would still need to jump through some hoops to install (because if avoiding non-libre software is maximally easy, as it has deliberately been made in NixPkgs, installing non-libre software has to include some explicit override somewhere in the process).

Fixing the free-software-only build of PostGIS is a reasonable goal, and it has been achieved by this PR.

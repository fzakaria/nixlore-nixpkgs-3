From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Wed, 05 Jul 2017 23:06:00 +0000
Message-ID: <27152.rc125778665@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125778665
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

I probably should have made at least some effort to understand the actual meaning of some of the remarks instead of immediately nitpicking the most literal interpretation.

Re: pending PRs: I did argue the context, but in general you are right. I even tried to search for small (in terms of meaningful lines changed) PRs approved by you, assuming there could be a few quick merges for little reviewing effort, but I haved failed to make GitHub usefully process any one of these two conditions — am I just failing GitHub usage check, or am I failing but it is also impossible?

I do try to read mentions even in the review-burnout stage (which is, unfortunately, what happens every time I try to actively do anything with more than 20 PRs in a single day), feel free to use that fact in case some PR looks like a no-brainer-merge to you (of course I might disagree, but average outcome could be still positive)

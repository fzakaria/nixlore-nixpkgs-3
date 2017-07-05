From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Wed, 05 Jul 2017 16:02:02 +0000
Message-ID: <27152.rc125686988@nixpkgs.nixlore.dev>
In-Reply-To: <27152.rc125664351@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev> <27152.rc125664351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#discussion_r125686988
X-GitHub-Login: phile314-fh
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

A quick github search didn't yield any other package which does have this kind of logic, do you maybe have a link to an example?

Even with my patch, you can still enable szip (untested):
```
{
  packageOverrides = pkgs: {
    hdf4 = pkgs.hdf4.override { szip = pkgs.szip; };
  };
}
```

(I am not sure what patents have to do with any of this, licenses can be enforced by copyright alone)

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Thu, 09 Feb 2017 14:58:57 +0000
Message-ID: <22496.rc100323878@nixpkgs.nixlore.dev>
In-Reply-To: <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r100323878
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ${if with_gnu_ld then       "--with-gnu-ld" else ""}
> +    ${if with_hdf5 then         "--with-hdf5=${hdf5}" else "--with-hdf5=no"}
> +    ${if with_netcdf then       "--with-netcdf=${netcdf}" else "--with-netcdf=no"}
> +    '';
> +
> +  meta = {
> +    description = "collection of command line Operators to manipulate and analyse Climate and NWP model Data";
> +    longDescription = '' Supported data formats are GRIB 1/2, netCDF 3/4, SERVICE, EXTRA and IEG.

A better/more idiomatic syntax for `longDescription` (or multi-line Nix strings in general) is
```
''
  Lorem ipsum
  Lorem ipsum.
''
```

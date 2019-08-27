From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Tue, 27 Aug 2019 17:20:49 +0000
Message-ID: <67338.rc318201023@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r318201023
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -1,50 +1,73 @@
> [...]
> -, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime
> -}:
> -buildPythonPackage rec {
> -  pname = "netCDF4";
> -  version = "1.5.1.2";
> +, numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime 
> +,mpi4py ? null, openssh ? null}:
> +assert (mpi4py!= null) ->

```suggestion
assert (mpi4py != null) -> 
```

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 16:34:16 +0000
Message-ID: <67338.rc432602304@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.76123afc277c@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.76123afc277c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432602304
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5391,6 +5391,11 @@ in
>    netcdfcxx4 = callPackage ../development/libraries/netcdf-cxx4 { };
>  
>    netcdffortran = callPackage ../development/libraries/netcdf-fortran { };
> +  
> +  netcdffortran-mpi = appendToName "mpi" (netcdffortran.override {
> +    hdf5 = hdf5-mpi;
> +    netcdf= netcdf-mpi;

```suggestion
    netcdf = netcdf-mpi;
```

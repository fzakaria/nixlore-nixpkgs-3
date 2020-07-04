From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Sat, 04 Jul 2020 18:22:40 +0000
Message-ID: <67338.rc449794584@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.76123afc277c@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.76123afc277c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r449794584
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5381,6 +5381,11 @@ in
>    netcdfcxx4 = callPackage ../development/libraries/netcdf-cxx4 { };
>  
>    netcdffortran = callPackage ../development/libraries/netcdf-fortran { };
> +  
> +  netcdffortran-mpi = appendToName "mpi" (netcdffortran.override {
> +    hdf5 = hdf5-mpi;
> +    netcdf = netcdf-mpi;
> +  });

We haven't done anything with `mpi`, but the direction we went with blas/lapack was to have 1 variable at the top level specifying your variant, and then an overlay can -- in one place -- consistently override everything to be the right flavor.

This ensures you don't end up with two incoherent flavors of something like numpy in your stack.  CC @matthewbauer not sure if we should do something similar for `mpi`.

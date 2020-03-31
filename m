From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 20:06:09 +0000
Message-ID: <83888.rc401181553@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.97fc083fd4b8@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.97fc083fd4b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401181553
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
> @@ -0,0 +1,91 @@
> [...]
> +    "suitesparse_4_2" "scs" "scalapack" "petsc" "magma" "cholmod-extra"
> +    "arpack" "qrupdate" "libcint" "iml" "globalarrays" "arrayfire" "armadillo"
> +    "xfitter" "lammps" "plink-ng" "quantum-espresso" "siesta"
> +    "siesta-mpi" "shogun" "calculix" "csdp" "getdp" "giac" "gmsh" "jags"
> +    "lammps" "lammps-mpi"
> +
> +    # requires openblas
> +    # "caffe" "mxnet" "flint" "sage" "sageWithDoc"

I don't think `flint` and `sage` necessarily require openblas. But since you added the comment I'm assuming you tested them. Maybe I'll have time to look into that once this is merged.

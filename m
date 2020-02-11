From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 09:29:50 +0000
Message-ID: <79771.rc377519964@nixpkgs.nixlore.dev>
In-Reply-To: <79771.patch.11f5ef585cae@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.patch.11f5ef585cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377519964
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -40,21 +52,28 @@ in stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ perl ];
>  
> -  configureFlags = with stdenv; lib.optional (!cudaSupport) "--disable-mca-dso"
> +  configureFlags = with stdenv; [
> +    "--with-cma"
> +    "--with-hwloc=${hwloc.dev}"
> +    "--with-ofi=${libfabric}"
> +    "--with-pmi=${pmix}"

I have tried to build with pmix in the past but could not get it work properly with slurm. Did you try if you can run openmpi binaries with `srun` instead of `mpirun`?
In general I would say pmix is not strictly necessary as openmpi already works nicely with slurm and detects the resource allocations properly. From how i understand pmix it is designed for large mpi jobs (>100 nodes).

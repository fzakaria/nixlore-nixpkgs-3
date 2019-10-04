From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 20:27:59 +0000
Message-ID: <65041.rc331673233@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc330674100@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc330674100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r331673233
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -73,38 +143,83 @@ in buildPythonPackage rec {
> [...]
> +    my_numpy.blas
> +  ] ++ lib.optionals cudaSupport [ cudnn my_magma nccl ]
>      ++ lib.optionals stdenv.isLinux [ numactl ];
>  
>    propagatedBuildInputs = [
>      cffi
> -    numpy
> +    my_numpy

Rebuilding pytorch-world with changes now. I'm going to assert that the same mkl/cudatoolkit is sync'd across all dependencies (note the enforced mkl instead of the verbose build output). This mimics how the derivation works now, but requires the user to supply correct dependencies. 

Asserts look something like:
```
assert !cudaSupport || lib.lists.any (inp: inp == cudatoolkit) magma.buildInputs;
```

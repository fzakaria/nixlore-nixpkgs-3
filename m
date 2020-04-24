From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 02:01:29 +0000
Message-ID: <75827.rc414238936@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r414238936
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,23 +1,23 @@
> -{ stdenv, fetchurl, fetchgit, buildPythonPackage, python, pythonOlder,
> +{ stdenv, fetchurl, fetchgit, fetchpatch, buildPythonPackage, python, pythonOlder,
>    cudaSupport ? false, cudatoolkit ? null, cudnn ? null, nccl ? null, magma ? null,
> -  mklSupport ? false, mkl ? null,
> +  mklSupport ? false, mkl ? null, openblas ? null,

We've now stabilized all of the blas and lapack provider infra in master, which means you can now rebase this and:

1. Delete the `mklSupport`, `mkl`, and `openblas` arguments
2. Add a `blas` argument, which is the virtual pkg that will be consistently instantiated with one provider across the stack.
3. When you need to figure out what it is or switch on it for doing things like adding MKL flags, you can use `blas.implementation`, which will be a string like `mkl` or `openblas`:

```
nix-repl> blas.implementation
"mkl"
```

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Fri, 14 Sep 2018 11:39:44 +0000
Message-ID: <46583.rc217684510@nixpkgs.nixlore.dev>
In-Reply-To: <46583.patch.2c7295ebe09d@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev> <46583.patch.2c7295ebe09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217684510
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, fetchurl
> +, gfortran
> +, fftw
> +, blas
> +, liblapack
> +, mpi ? null
> +}:
> +

`bash` is now not needed anymore. Have you tried using `openblas` instead of `blas` and `lapack`? OpenBLAS is supposed to have better performance and is preferred over the reference implementations.

The coding convention says that you can put multiple arguments in one line in pattern like that:
```
{ stdenv,  fetchurl, ...
, ..., ...
}  :
```

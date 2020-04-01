From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 01 Apr 2020 02:28:28 +0000
Message-ID: <83888.rc401320905@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401320905
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -5,23 +5,22 @@
> [...]
> -        library_dirs = "${blas}/lib";
> -      } // lib.optionalAttrs (blasImplementation == "mkl") {
> -        mkl_libs = "mkl_rt";
> -        lapack_libs = "";
> +      ${blas.implementation} = {
> +        include_dirs = "${blas}/include:${lapack}/include";
> +        library_dirs = "${blas}/lib:${lapack}/lib";
>        };

Just checking that the missing `mkl_libs = "mkl_rt";` is intentional?

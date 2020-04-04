From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Sat, 04 Apr 2020 07:06:25 +0000
Message-ID: <83888.rc403435841@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc401320905@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc401320905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r403435841
X-GitHub-Login: FRidh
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

As far as I can tell that is indeed still needed.

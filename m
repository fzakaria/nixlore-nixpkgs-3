From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.prox-tv: init at 3.3.0
Date: Thu, 02 Jan 2020 12:47:20 +0000
Message-ID: <76640.rc362461831@nixpkgs.nixlore.dev>
In-Reply-To: <76640.rc361871626@nixpkgs.nixlore.dev>
References: <76640@nixpkgs.nixlore.dev> <76640.rc361871626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76640#discussion_r362461831
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prox-tv/dependencies.patch b/pkgs/development/python-modules/prox-tv/dependencies.patch
> @@ -0,0 +1,11 @@
> [...]
> +--- a/prox_tv/prox_tv_build.py
> ++++ b/prox_tv/prox_tv_build.py
> +@@ -109,6 +109,6 @@ ffi.set_source(
> +     define_macros=[('NOMATLAB', 1)],
> +     extra_compile_args=extra_compile_args,
> +     extra_link_args=extra_link_args,
> +-    libraries=['blas', 'lapack'],
> ++    libraries=['openblas', 'blas', 'lapack', 'gfortran'],

I think this code expects a thunk library called `blas` to be there, which would pull in the `gfortran` and `openblas` dependencies

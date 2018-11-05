From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Mon, 05 Nov 2018 04:46:37 +0000
Message-ID: <48926.rc230633450@nixpkgs.nixlore.dev>
In-Reply-To: <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r230633450
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -28,6 +28,9 @@ in buildPythonPackage rec {
>    nativeBuildInputs = [ gfortran pytest ];
>    buildInputs = [ blas ];
>  
> +  # If the blas imlementation is MKL, we need to propagate it for the setup-hook.
> +  propagatedBuildInputs = [ ] ++ lib.optional (blasImplementation == "mkl") blas;

Since callers all the way up to the top of the stack will need to run `mkl`'s `setup-hook`, it has to be propagated as far as I can tell.

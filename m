From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 21 Feb 2019 09:17:52 +0000
Message-ID: <55358.rc258838766@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.689c107d1e60@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.689c107d1e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r258838766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -46,14 +46,18 @@ buildPythonPackage rec {
> [...]
> +  # The "build_src --force" flag is used to re-build the package's cython code.
> +  # This prevents issues when using multiple cython-based packages
> +  # together (for example, mpi4py and petsc4py) due to code that has been
> +  # generated with incompatible cython versions.
> +  setupPyBuildFlags = [ "--mpicc=${mpi}/bin/mpicc" "build_src --force" ];
>  
> -  buildInputs = [ mpi openssh ];
> +  buildInputs = [ cython mpi openssh ];

I guess `cython` belongs into `nativeBuildInputs` because it's listed in `setup_requires`: https://bitbucket.org/mpi4py/mpi4py/src/0d17284a209ebcc7af362e7d110d518308d43299/setup.py#setup.py-464.
See also the new explanation not yet available in the published manual: https://github.com/NixOS/nixpkgs/blob/b4acd97/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters

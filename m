From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Mon, 17 Jun 2019 12:45:59 +0000
Message-ID: <55358.rc294279091@nixpkgs.nixlore.dev>
In-Reply-To: <55358.rc258838766@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.rc258838766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r294279091
X-GitHub-Login: jamtrott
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

Thanks, this should be fixed now.

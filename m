From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Sat, 09 Feb 2019 11:26:44 +0000
Message-ID: <55358.rc255295938@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.689c107d1e60@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.689c107d1e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r255295938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -46,14 +46,14 @@ buildPythonPackage rec {
>      export OMPI_MCA_rmaps_base_oversubscribe=yes
>    '';
>  
> -  setupPyBuildFlags = ["--mpicc=${mpi}/bin/mpicc"];
> +  setupPyBuildFlags = [ "--mpicc=${mpi}/bin/mpicc" "build_src --force" ];

Can you explain what `build_src --force` does? Maybe a comment inside the expression would be nice.

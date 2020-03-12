From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lammps
Date: Thu, 12 Mar 2020 16:29:30 +0000
Message-ID: <80614.rc391741861@nixpkgs.nixlore.dev>
In-Reply-To: <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
References: <80614@nixpkgs.nixlore.dev> <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80614#discussion_r391741861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,54 +1,63 @@
> [...]
> +  buildInputs = [ fftw libpng openblas gzip python2 ]
> +    ++ (stdenv.lib.optionals withMPI [ mpi ]);
>  
> -  installPhase = ''
> -    mkdir -p $out/bin $out/include $out/lib
> +  cmakeFlags = with stdenv;
> +  map (pkg: "-DPKG_${lib.toUpper pkg}=yes") packages
> +  ++ lib.optionals withMPI [ "-DBUILD_MPI=yes" ]

Continuing the idea of putting `mpi` in the packages list, perhaps here, you can check if `"mpi"` exists in `packages` and add this cmake flag accordingly.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lammps
Date: Thu, 12 Mar 2020 16:13:02 +0000
Message-ID: <80614.rc391730708@nixpkgs.nixlore.dev>
In-Reply-To: <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
References: <80614@nixpkgs.nixlore.dev> <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80614#discussion_r391730708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,54 +1,63 @@
> [...]
> +  packages = [
> +    "asphere" "body" "class2" "colloid" "compress" "coreshell" "dipole"
> +    "granular" "kspace" "manybody" "mc" "meam" "misc" "molecule" "opt"
> +    "peri" "poems" "qeq" "replica" "rigid" "shock" "snap" "srd" "user-atc"
> +    "user-fep" "user-manifold" "user-misc" "user-molfile" "user-reaxc"
> +    "kokkos" "python"
> +  ]
> +  ++ stdenv.lib.optionals withMPI [ "mpiio" ];

So you won't need this.

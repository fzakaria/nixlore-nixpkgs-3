From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 18 Sep 2018 16:56:33 +0000
Message-ID: <46667.rc218512847@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r218512847
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20894,14 +20894,19 @@ with pkgs;
> [...]
> +
>    lammps = callPackage ../applications/science/molecular-dynamics/lammps {
>      fftw = fftw;
>    };
>  
> -  lammps-mpi = appendToName "mpi" (lammps.override {
> -    mpiSupport = true;
> +  lammps-mpi = callPackage ../applications/science/molecular-dynamics/lammps {

Don't call again but use override.

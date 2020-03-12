From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lammps
Date: Thu, 12 Mar 2020 16:17:17 +0000
Message-ID: <80614.rc391733615@nixpkgs.nixlore.dev>
In-Reply-To: <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
References: <80614@nixpkgs.nixlore.dev> <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80614#discussion_r391733615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,54 +1,63 @@
> [...]
>  
> -  buildInputs = [ fftw libpng openblas gzip ]
> -    ++ (stdenv.lib.optionals withMPI [ mpi ]);
> -
> -  configurePhase = ''
> -    cd src
> -    for pack in ${stdenv.lib.concatStringsSep " " packages}; do make "yes-$pack" SHELL=$SHELL; done
> +  patchPhase = ''

```suggestion
  prePatch = ''
```

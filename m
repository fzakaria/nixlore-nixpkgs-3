From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 20:30:37 +0000
Message-ID: <600199.rc4906073204@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906073204
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213203037.3n9yY5UmxjYJEjM_h9SWdXGfaJ9Ahgd4-qnPVpESufs@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/XooCYiA2NdPS9Djzwe4SymPnZNNpfYoGHKxd68kSmc=";
> +  };
> +
> +  env = {
> +    FFTW_PATH = "${lib.getDev fftw'}";
> +    MPI_PATH = "${lib.getDev openmpi}";
> +    CC = "${openmpi}/bin/mpicc";

A few problems with setting `CC` here:

- The `mpicc` binary is in openmpi's `$dev`, not in `$out`.
- Instead of `openmpi`, the `mpi` attribute should be used to build MPI software, as pointed out in `all-packages.nix`.
- Setting `CC` here doesn't actually take effect. (Try `nix-shell -A python3Packages.dedalus --run 'echo $CC'`.) You could e.g. set it in `preConfigure` or `preBuild` instead.

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 20:41:56 +0000
Message-ID: <46667.rc217836677@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r217836677
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,63 +1,57 @@
> [...]
> +  # the libraries and executable. Also non-typical make script
> +  buildPhase = ''
> +    make mode=exe ${if (mpi != null) then "mpi" else "serial"} SHELL=$SHELL LMP_INC="${lammps_includes}" FFT_PATH=-DFFT_FFTW3 FFT_LIB=-lfftw3 JPG_LIB=-lpng
> +    make mode=shlib ${if (mpi != null) then "mpi" else "serial"} SHELL=$SHELL LMP_INC="${lammps_includes}" FFT_PATH=-DFFT_FFTW3 FFT_LIB=-lfftw3 JPG_LIB=-lpng
> +  '';
>  
> +  installPhase = ''
>      mkdir -p $out/bin

A single `mkdir` line should also work here: `mkdir -p $out/bin $out/include $out/lib`.

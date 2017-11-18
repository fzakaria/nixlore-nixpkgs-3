From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Sat, 18 Nov 2017 03:08:59 +0000
Message-ID: <31781.rc151826677@nixpkgs.nixlore.dev>
In-Reply-To: <31781.patch.eb43cc569aaa@nixpkgs.nixlore.dev>
References: <31781@nixpkgs.nixlore.dev> <31781.patch.eb43cc569aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781#discussion_r151826677
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -45,6 +49,7 @@ stdenv.mkDerivation rec {
>    configureFlags = []
>      ++ optional cpp "--enable-cxx"
>      ++ optional (gfortran != null) "--enable-fortran"
> +    ++ optional fortran2003 "--enable-fortran2003"

Why not just throw ```--enable-fortran2003``` in with ```--enable-fortran```?

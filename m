From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Fri, 17 Nov 2017 22:53:58 +0000
Message-ID: <31781.rc151807982@nixpkgs.nixlore.dev>
In-Reply-To: <31781.patch.eb43cc569aaa@nixpkgs.nixlore.dev>
References: <31781@nixpkgs.nixlore.dev> <31781.patch.eb43cc569aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781#discussion_r151807982
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -14,17 +15,20 @@
>  # (--enable-unsupported could be used to force the build)
>  assert !cpp || mpi == null;
>  
> +# Need a Fortran compiler for Fortran2003 bindings
> +assert fortran2003 -> gfortran == null;

Shouldn't this be `!= null`?

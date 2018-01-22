From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpack: 3.3.0 -> 3.5.0
Date: Mon, 22 Jan 2018 23:48:47 +0000
Message-ID: <34181.rc163105847@nixpkgs.nixlore.dev>
In-Reply-To: <34181.patch.a16880533f33@nixpkgs.nixlore.dev>
References: <34181@nixpkgs.nixlore.dev> <34181.patch.a16880533f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34181#discussion_r163105847
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
> @@ -4,23 +4,27 @@
> [...]
>    nativeBuildInputs = [ autoconf automake gettext libtool ];
>    buildInputs = [ gfortran openblas ];
>  
> +  doCheck = true;
> +
>    BLAS_LIBS = "-L${openblas}/lib -lopenblas";
>  
>    FFLAGS = optional openblas.blas64 "-fdefault-integer-8";

Is this line still necessary if setting `INTERFACE64`?

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Mon, 20 Apr 2020 06:32:31 +0000
Message-ID: <83888.rc411126209@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc410704966@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc410704966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r411126209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -18,7 +18,7 @@ in stdenv.mkDerivation {
>    };
>  
>    buildInputs = [ gfortran cudatoolkit libpthreadstubs cmake ]
> -    ++ (if mklSupport then [ mkl ] else [ liblapack ]);
> +    ++ (if mklSupport then [ mkl ] else [ lapack blas ]);

Either that or add a source-code comment why it does not, I think.

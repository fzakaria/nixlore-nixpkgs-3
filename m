From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Sat, 18 Apr 2020 14:29:15 +0000
Message-ID: <83888.rc410704966@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.1c8aba83340b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r410704966
X-GitHub-Login: bhipple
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

Why is this still needed?  Shouldn't it use the switching mechanism consistently?

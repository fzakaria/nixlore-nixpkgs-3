From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 01 Apr 2020 14:47:25 +0000
Message-ID: <83888.rc401673486@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc401174925@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc401174925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401673486
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +
> +  is64bit = blasProvider.blas64 or false;
> +  blasImplementation = lib.nameFromURL blasProvider.name "-";
> +
> +in
> +
> +assert is64bit -> (blasImplementation == "openblas" && blasProvider.blas64 or false) || blasImplementation == "mkl";

so this assertion is saying that only `openblas.blas64 = true` and mkl have the ILP64 blas / lapack abi. but the or false is not strictly needed, since we know we have openblas.

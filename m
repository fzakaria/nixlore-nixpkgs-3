From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 15 Apr 2020 16:30:19 +0000
Message-ID: <83888.rc408976038@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r408976038
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  is64bit = blasProvider.blas64 or false;
> +  blasImplementation = lib.getName blasProvider.name;
> +
> +in
> +
> +assert is64bit -> (blasImplementation == "openblas" && blasProvider.blas64) || blasImplementation == "mkl";
> +
> +runCommandCC "blas-${version}" {

Can we use multiple outputs for these? Probably better to use `mkDerivation` so we get fixup phase etc too.

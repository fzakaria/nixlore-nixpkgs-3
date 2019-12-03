From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Dec 2019 05:29:36 +0000
Message-ID: <68014.rc352990450@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc336727915@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc336727915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r352990450
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = lib.optional (mkl != null) mkl;

@timokau is right: a quick test demonstrates that this will fail to build if you don't have the unfree packages enabled.  Since `callPackage` will fill in `mkl` from `all-packages.nix`, the default value inside `dnnl/default.nix` has no effect.

An additional issue is that `dnnl`'s CMake build requires a non-default flag to use MKL: https://github.com/intel/mkl-dnn/blob/master/cmake/options.cmake#L157

This PR follows up on what's implemented here and fixes the above two issues:
https://github.com/NixOS/nixpkgs/pull/74893

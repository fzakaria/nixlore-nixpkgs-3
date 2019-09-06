From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Fri, 06 Sep 2019 23:26:36 +0000
Message-ID: <68014.rc321939777@nixpkgs.nixlore.dev>
In-Reply-To: <68014.r285136735@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.r285136735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r321939777
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  outputs = [ "out" "dev" "doc" ];
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];

`mkl-dnn` can optionally be built against the `mkl` package:
https://github.com/intel/mkl-dnn/blob/master/cmake/MKL.cmake

This has a proprietary license so it's not built/distributed by default in NixPkg and Hydra, but it is packaged.  For users who want to use it it might be nice to give them an optional switch, like we do with `numpy`:
https://nixos.org/nixpkgs/manual/#how-to-use-intels-mkl-with-numpy-and-scipy

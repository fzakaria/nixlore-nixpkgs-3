From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 19:51:32 +0000
Message-ID: <83888.rc401173484@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401173484
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    "zher2k" "zherk" "zhpmv" "zhpr" "zhpr2" "zrotg" "zscal" "zswap" "zsymm"
> +    "zsyr2k" "zsyrk" "ztbmv" "ztbsv" "ztpmv" "ztpsv" "ztrmm" "ztrmv" "ztrsm"
> +    "ztrsv"
> +  ];
> +
> +  version = "3";
> +  canonicalExtension = if stdenv.hostPlatform.isDarwin then ".dylib"
> +                       else ".so.${version}";

Couldn't this use `stdenv.hostPlatform.extensions.sharedLibrary`?

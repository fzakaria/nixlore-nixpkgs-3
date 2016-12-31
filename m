From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.1.0 -> 3.2.0 (with caveats)
Date: Sat, 31 Dec 2016 17:55:38 +0000
Message-ID: <21552.rc94276154@nixpkgs.nixlore.dev>
In-Reply-To: <21552.patch.3fd2918bc37e@nixpkgs.nixlore.dev>
References: <21552@nixpkgs.nixlore.dev> <21552.patch.3fd2918bc37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21552#discussion_r94276154
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -110,8 +94,12 @@ stdenv.mkDerivation rec {
> [...]
>      (opencvFlag "CUDA" enableCuda)
>      (opencvFlag "CUBLAS" enableCuda)
> -  ] ++ lib.optionals enableContrib [ "-DOPENCV_EXTRA_MODULES_PATH=${contribSrc}/modules" ]
> -    ++ lib.optionals enableCuda [ "-DCUDA_FAST_MATH=ON" ];
> +  ] ++ lib.optionals enableContrib [
> +    "-DOPENCV_EXTRA_MODULES_PATH=${contribSrc}/modules"
> +    # the following modules are badly behaved and attempt to download 3rd party libs as part of the build process:
> +    "-DBUILD_opencv_dnn=OFF"          # attempts to download protobuf src and googlenet caffe model

Can we change the Makefile script using `sed` to remove the command to download neural nets?

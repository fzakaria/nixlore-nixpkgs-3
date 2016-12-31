From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.1.0 -> 3.2.0 (with caveats)
Date: Sat, 31 Dec 2016 18:29:36 +0000
Message-ID: <21552.rc94276435@nixpkgs.nixlore.dev>
In-Reply-To: <21552.rc94276154@nixpkgs.nixlore.dev>
References: <21552@nixpkgs.nixlore.dev> <21552.rc94276154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21552#discussion_r94276435
X-GitHub-Login: risicle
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

prrrrobably, I'm not 100% sure what the ramifications would be.

Digging deeper, it seems like the `dnn` module does at least have some provision for *not* building protobuf itself (see https://github.com/opencv/opencv_contrib/blob/3.2.0/modules/dnn/cmake/OpenCVFindLibProtobuf.cmake)

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.1.0 -> 3.2.0 (with caveats)
Date: Sun, 01 Jan 2017 08:44:59 +0000
Message-ID: <21552.rc94281277@nixpkgs.nixlore.dev>
In-Reply-To: <21552.rc94276154@nixpkgs.nixlore.dev>
References: <21552@nixpkgs.nixlore.dev> <21552.rc94276154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21552#discussion_r94281277
X-GitHub-Login: Mic92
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

I think upstream would accept patches, which uses a flag to point to the source instead of downloading something.

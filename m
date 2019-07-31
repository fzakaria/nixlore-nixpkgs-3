From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Wed, 31 Jul 2019 13:03:37 +0000
Message-ID: <65606.rc309207145@nixpkgs.nixlore.dev>
In-Reply-To: <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r309207145
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -58,13 +57,10 @@ stdenv.mkDerivation rec {
> [...]
>        "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
> +      "-DPYTHON_NUMPY_PATH=${pythonPackages.numpy}/${python.sitePackages}"
>      ]
>      ++ optional jackaudioSupport "-DWITH_JACK=ON"
> -    ++ optionals cudaSupport
> -      [ "-DWITH_CYCLES_CUDA_BINARIES=ON"
> -        # Disable architectures before sm_30 to support new CUDA toolkits.
> -        "-DCYCLES_CUDA_BINARIES_ARCH=sm_30;sm_35;sm_37;sm_50;sm_52;sm_60;sm_61"

Seems like it isn't needed anymore [1].

[1] https://git.blender.org/gitweb/gitweb.cgi/blender.git/blob/v2.80:/CMakeLists.txt#l410

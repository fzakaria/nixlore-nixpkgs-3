From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Tue, 30 Jul 2019 18:14:43 +0000
Message-ID: <65606.rc308868432@nixpkgs.nixlore.dev>
In-Reply-To: <65606.rc308854638@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.rc308854638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r308868432
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
>        "-DWITH_PYTHON_INSTALL=OFF"
>        "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
>      ]
> +    ++ optional enableNumpy "-DPYTHON_NUMPY_PATH=${pythonPackages.numpy}/${python.sitePackages}"

```
cc1plus: warning: /build/blender/extern/audaspace/PYTHON_NUMPY_PATH-NOTFOUND/numpy/core/include: No such file or directory [-Wmissing-include-dirs]
[ 91%] Building C object source/blender/makesrna/intern/CMakeFiles/makesrna.dir/rna_boid.c.o
/build/blender/extern/audaspace/bindings/python/PySound.cpp:70:10: fatal error: numpy/ndarrayobject.h: No such file or directory
 #include <numpy/ndarrayobject.h>
          ^~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [extern/audaspace/CMakeFiles/audaspace-py.dir/build.make:154: extern/audaspace/CMakeFiles/audaspace-py.dir/bindings/python/PySound.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2594: extern/audaspace/CMakeFiles/audaspace-py.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

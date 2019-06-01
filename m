From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sat, 01 Jun 2019 00:00:42 +0000
Message-ID: <29661.c497893560@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497893560
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without success, I have tried this added to my `build.nix` file inpsired by the root nix package:

the main modification is the `++ stdenv.lib.optional (stdenv.cc.libc != null) "-DCLING_INCLUDE_PATH=${stdenv.lib.getDev stdenv.cc.libc}/include"` based on the solution achieved in https://github.com/conda-forge/cling-feedstock/issues/18

```
cmakeFlags = [
        "-Drpath=ON"
        "-DCMAKE_INSTALL_LIBDIR=lib"
        "-DCMAKE_INSTALL_INCLUDEDIR=include"
        "-Dalien=OFF"
        "-Dbonjour=OFF"
        "-Dcastor=OFF"
        "-Dchirp=OFF"
        "-Ddavix=OFF"
        "-Ddcache=OFF"
        "-Dfftw3=OFF"
        "-Dfitsio=OFF"
        "-Dfortran=OFF"
        "-Dimt=OFF"
        "-Dgfal=OFF"
        "-Dgviz=OFF"
        "-Dhdfs=OFF"
        "-Dkrb5=OFF"
        "-Dldap=OFF"
        "-Dmonalisa=OFF"
        "-Dmysql=OFF"
        "-Dodbc=OFF"
        "-Dopengl=ON"
        "-Doracle=OFF"
        "-Dpgsql=OFF"
        "-Dpythia6=OFF"
        "-Dpythia8=OFF"
        "-Drfio=OFF"
        "-Dsqlite=OFF"
        "-Dssl=OFF"
        "-Dxml=ON"
        "-Dxrootd=OFF"
      ]
      ++ stdenv.lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${stdenv.lib.getDev stdenv.cc.libc}/include"
      ++ stdenv.lib.optional (stdenv.cc.libc != null) "-DCLING_INCLUDE_PATH=${stdenv.lib.getDev stdenv.cc.libc}/include"
      ++ stdenv.lib.optional stdenv.isDarwin "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks";

    enableParallelBuilding = true;
    buildPhase = ''
      mv clang llvm/tools
      mv cling llvm/tools
      mkdir -p $out
      mkdir build
      cd build
      cmake -DCMAKE_INSTALL_PREFIX=$out -DLLVM_ENABLE_FFI=ON -DLLVM_ENABLE_RTTI=ON -DLLVM_INSTALL_UTILS=ON -DCMAKE_BUILD_TYPE=Release ../llvm
      cmake --build .
      cmake --build . --target install
    '';
```
Much probably much of my added flags are not relevant. I just copy.pasted from the root nix package.
But my main concern is that defining cmakeFlags in nix langauge, and later invoking cmake with defined flags in the buildPhase: `cmake -DCMAKE_INSTALL_PREFIX=$out -DLLVM_ENABLE_FFI=ON -DLLVM_ENABLE_RTTI=ON -DLLVM_INSTALL_UTILS=ON -DCMAKE_BUILD_TYPE=Release ../llvm` 
could be interfering.

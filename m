From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Fri, 27 Sep 2019 20:04:23 +0000
Message-ID: <69584.c536078831@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#issuecomment-536078831
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64.

```
collect2: error: ld returned 1 exit status
[7904/7904] Linking CXX executable test/OCAFExport_test/OCAFExport_test
FAILED: test/OCAFExport_test/OCAFExport_test
: && /nix/store/bqaxflzgb6i1br71ilinf730lqc7wf2h-gcc-wrapper-8.3.0/bin/g++  -O3 -DNDEBUG  -rdynamic test/OCAFExport_test/CMakeFiles/OCAFExport_test.dir/OCAFExport_test.cpp.o  -o test/OCAFExport_test/OCAFExport_test  Unix/aarch64-Release-64/libFWOSPlugin.so.11.0.0 Unix/aarch64-Release-64/libTKBin.so.11.0.0 Unix/aarch64-Release-64/libgtest.a Unix/aarch64-Release-64/libTKCAF.so.11.0.0 Unix/aarch64-Release-64/libTKBO.so.11.0.0 Unix/aarch64-Release-64/libTKPrim.so.11.0.0 Unix/aarch64-Release-64/libTKV3d.so.11.0.0 Unix/aarch64-Release-64/libTKService.so.11.0.0 -lSM -lICE -lX11 -lfreeimage -lfontconfig Unix/aarch64-Release-64/libTKShHealing.so.11.0.0 -lGL -lGLU -lfreetype Unix/aarch64-Release-64/libTKMesh.so.11.0.0 Unix/aarch64-Release-64/libTKHLR.so.11.0.0 Unix/aarch64-Release-64/libTKTopAlgo.so.11.0.0 Unix/aarch64-Release-64/libTKGeomAlgo.so.11.0.0 Unix/aarch64-Release-64/libTKBRep.so.11.0.0 Unix/aarch64-Release-64/libTKGeomBase.so.11.0.0 Unix/aarch64-Release-64/libTKG3d.so.11.0.0 Unix/aarch64-Release-64/libTKG2d.so.11.0.0 Unix/aarch64-Release-64/libTKMath.so.11.0.0 Unix/aarch64-Release-64/libTKBinL.so.11.0.0 Unix/aarch64-Release-64/libTKLCAF.so.11.0.0 Unix/aarch64-Release-64/libTKCDF.so.11.0.0 Unix/aarch64-Release-64/libTKernel.so.11.0.0 -ldl -lm -lpthread && :
/nix/store/fm9jqjh7qgamlb2pllm6vaw7kgannx3s-binutils-2.31.1/bin/ld: /nix/store/19x7dfkrszzp540hi9ighhrx652h16x3-freeimage-3.18.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
builder for '/nix/store/9kifcs5r29rkr8gxckn8a5ks3g2wxwd7-opencascade-oce-0.18.3.drv' failed with exit code 1
cannot build derivation '/nix/store/2dvpbqnhpwzxjva65z3fqwgdlflylf18-kicad-5.1.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2dvpbqnhpwzxjva65z3fqwgdlflylf18-kicad-5.1.4.drv' failed```

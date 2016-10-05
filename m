From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: darwin compatibility
Date: Wed, 05 Oct 2016 19:53:06 +0000
Message-ID: <19261.c251780569@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261#issuecomment-251780569
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you recent changes fixed this or not (rebuilding,) but:
``````
[ 94%] Linking CXX shared library ../../lib/libopencv_videostab.dylib
[ 94%] Built target opencv_videostab
[ 94%] Generating pyopencv_generated_include.h, pyopencv_generated_funcs.h, pyopencv_generated_types.h, pyopencv_generated_type_reg.h, pyopencv_generated_ns_reg.h
[ 94%] Building CXX object modules/videostab/CMakeFiles/opencv_videostab.dir/src/wobble_suppression.cpp.o
[ 94%] Building CXX object modules/videostab/CMakeFiles/opencv_videostab.dir/src/stabilizer.cpp.o
Scanning dependencies of target opencv_python2
[ 95%] Building CXX object modules/python2/CMakeFiles/opencv_python2.dir/__/src2/cv2.cpp.o
/tmp/nix-build-opencv-3.1.0.drv-0/opencv-3.1.0-src/modules/python/src2/cv2.cpp:6:10: fatal error: 'Python.h' file not found
#include <Python.h>
         ^
[ 94%] Linking CXX shared library ../../lib/libopencv_videostab.dylib
[ 94%] Built target opencv_videostab
[ 94%] Generating pyopencv_generated_include.h, pyopencv_generated_funcs.h, pyopencv_generated_types.h, pyopencv_generated_type_reg.h, pyopencv_generated_ns_reg.h
1 error generated.
make[2]: *** [modules/python2/CMakeFiles/opencv_python2.dir/build.make:176: modules/python2/CMakeFiles/opencv_python2.dir/__/src2/cv2.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3792: modules/python2/CMakeFiles/opencv_python2.dir/all] Error 2
make: *** [Makefile:161: all] Error 2
builder for ‘/nix/store/0sjbgm1cs64z7ql7rvrhb6sk2saqxnjh-opencv-3.1.0.drv’ failed with exit code 2
error: build of ‘/nix/store/0sjbgm1cs64z7ql7rvrhb6sk2saqxnjh-opencv-3.1.0.drv’ failed
The invocation of "nix-build -A python35Packages.opencv3 -A opencv3 -A python27Packages.opencv3 /Users/graham/.nox/nixpkgs" failed```
``````

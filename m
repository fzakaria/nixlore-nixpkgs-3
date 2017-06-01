From: "alexozer" <alexozer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCV contrib python build fails
Date: Thu, 01 Jun 2017 18:58:04 +0000
Message-ID: <26304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26304
X-GitHub-Login: alexozer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The OpenCV Python 3 package fails to build with `enableContrib = true` enabled right at 100% completion.
```
[100%] Building CXX object modules/stitching/CMakeFiles/opencv_perf_stitching.dir/perf/perf_matchers.cpp.o
[100%] Linking CXX executable ../../bin/opencv_test_structured_light
[100%] Built target opencv_test_structured_light
[100%] Building CXX object modules/stitching/CMakeFiles/opencv_perf_stitching.dir/perf/perf_stich.cpp.o
Traceback (most recent call last):
  File "/tmp/nix-build-opencv-3.2.0.drv-0/opencv-3.2.0-src/modules/python/python3/..//src2/gen2.py", line 959, in <module>
    generator.gen(srcfiles, dstdir)
  File "/tmp/nix-build-opencv-3.2.0.drv-0/opencv-3.2.0-src/modules/python/python3/..//src2/gen2.py", line 871, in gen
    self.code_include.write( '#include "{0}"\n'.format(hdr[hdr.rindex('opencv2/'):]) )
ValueError: substring not found
make[2]: *** [modules/python3/CMakeFiles/opencv_python3.dir/build.make:312: modules/python3/pyopencv_generated_include.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:13931: modules/python3/CMakeFiles/opencv_python3.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Linking CXX executable ../../bin/opencv_perf_stitching
[100%] Built target opencv_perf_stitching
make: *** [Makefile:161: all] Error 2
builder for ‘/nix/store/cab110mn70l7aca7b7i33jbwl7bl1hjd-opencv-3.2.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/cbb980gscpxzwnyv1s9v7rlfaa9y1fq0-python3-3.5.3-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/cbb980gscpxzwnyv1s9v7rlfaa9y1fq0-python3-3.5.3-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce

Instantiate: `pkgs.python35Packages.opencv3.override { enableContrib = true; }`

## Technical details

* System: 17.03.1247.05126bc850 (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: "17.03.1247.05126bc850"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26304

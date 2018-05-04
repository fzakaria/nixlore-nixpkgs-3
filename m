From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: {upgrade,drop} GStreamer 0.10 dependency
Date: Fri, 04 May 2018 23:15:38 +0000
Message-ID: <39985.c386757808@nixpkgs.nixlore.dev>
In-Reply-To: <39985@nixpkgs.nixlore.dev>
References: <39985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39985#issuecomment-386757808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39985&attempt_id=08e7c6f6-246e-4425-b08a-cf84ad909aa6)

Attempted: libcanberra, opencv, qstopmotion

Partial log (click to expand)
```
In file included from /build/source/modules/core/include/opencv2/core/gpumat.hpp:49:0,
                 from /build/source/modules/ts/include/opencv2/ts/gpu_test.hpp:47,
                 from /build/source/modules/nonfree/test/test_precomp.hpp:17,
                 from /build/source/modules/nonfree/test/test_detectors.cpp:43:
/build/source/modules/core/include/opencv2/core/cuda_devptrs.hpp:138:61: note: declared here
         template <typename T> struct __CV_GPU_DEPR_BEFORE__ DevMem2D_ : public PtrStepSz<T>
                                                             ^~~~~~~~~
[ 81%] Building CXX object modules/nonfree/CMakeFiles/opencv_test_nonfree.dir/test/test_features2d.cpp.o
building of '/nix/store/6f2i44g3q2mq5wga94wgpznan9yj5366-opencv-2.4.13.drv' timed out after 3600 seconds
error: build of '/nix/store/6f2i44g3q2mq5wga94wgpznan9yj5366-opencv-2.4.13.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 15:16:31 +0000
Message-ID: <44616.c411093554@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411093554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=2fdfc93e-4c93-42b6-8013-d1ca5b6c1dbe)

Attempted: caffe

Partial log (click to expand)
```
In file included from /nix/store/z12257cijwyrffn3v2r25zf75xrgdq4r-apple-framework-Accelerate/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage.h:200:
/nix/store/z12257cijwyrffn3v2r25zf75xrgdq4r-apple-framework-Accelerate/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h:14:10: fatal error: 'CoreGraphics/CoreGraphics.h' file not found
#include <CoreGraphics/CoreGraphics.h>  /* #define vImage_Utilities_h 1 before including Accelerate headers to turn this header off */
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/caffe/CMakeFiles/caffe.dir/build.make:63: src/caffe/CMakeFiles/caffe.dir/blob.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:236: src/caffe/CMakeFiles/caffe.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/0jn0jci3m71kx10xc2wvk2k23i0yfpv9-caffe-1.0.drv' failed with exit code 2
error: build of '/nix/store/0jn0jci3m71kx10xc2wvk2k23i0yfpv9-caffe-1.0.drv' failed
```

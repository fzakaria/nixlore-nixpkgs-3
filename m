From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCV 4 fails to build with cuda enabled due to missing NVIDIA optical flow sdk
Date: Wed, 26 Feb 2020 09:54:40 +0000
Message-ID: <81103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81103
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
OpenCV 4 fails to build with cuda enabled due to missing NVIDIA optical flow sdk

```
In file included from /build/source/modules/core/include/opencv2/core.hpp:54,
                 from /build/source/modules/core/include/opencv2/core/cuda.hpp:51,
                 from /build/source/opencv_contrib/cudaoptflow/include/opencv2/cudaoptflow.hpp:50,
                 from /build/source/opencv_contrib/cudaoptflow/src/precomp.hpp:48,
                 from /build/source/opencv_contrib/cudaoptflow/src/nvidiaOpticalFlow.cpp:7:
/build/source/modules/core/include/opencv2/core/base.hpp:320:40: error: expected constructor, destructor, or type conversion before '(' token
  320 | #define CV_Error( code, msg ) cv::error( code, msg, CV_Func, __FILE__, __LINE__ )
      |                                        ^
/build/source/opencv_contrib/cudaoptflow/src/nvidiaOpticalFlow.cpp:15:1: note: in expansion of macro 'CV_Error'
   15 | CV_Error(cv::Error::HeaderIsNull, "Nvidia Optical Flow headers not found. Make sure cmake downloads it properly");
      | ^~~~~~~~
make[2]: *** [modules/cudaoptflow/CMakeFiles/opencv_cudaoptflow.dir/build.make:110: modules/cudaoptflow/CMakeFiles/opencv_cudaoptflow.dir/src/nvidiaOpticalFlow.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:5658: modules/cudaoptflow/CMakeFiles/opencv_cudaoptflow.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/jiklcp5gzafrszikvrglykqiffk873js-opencv-4.1.2.drv' failed with exit code 2
error: build of '/nix/store/jiklcp5gzafrszikvrglykqiffk873js-opencv-4.1.2.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A opencv4

**Expected behavior**
Either we disable OpenCV 4's option to compile with the NVIDIA optical flow SDK or allow compilation against the NVIDIA optical flow sdk headers.

See: https://devtalk.nvidia.com/default/topic/1066111/cuda-setup-and-installation/nvidiaopticalflow-header-missing-opencv/

I've done some preliminary work towards this on the following branch:
https://github.com/NixOS/nixpkgs/commit/fda377a880e8eebd92010d7fe07f5685e00f184b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81103

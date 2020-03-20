From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Fri, 20 Mar 2020 18:08:09 +0000
Message-ID: <61253.c601840704@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-601840704
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

conflicts resolved. Build failed due to OpenCV error, which is fixed by https://github.com/NixOS/nixpkgs/pull/81922, so would be great to get that merged.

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
builder for '/nix/store/9bsivb2f60wffgsqm552dyqbr96lcyp6-opencv-4.1.2.drv' failed with exit code 2
cannot build derivation '/nix/store/z1984r5h2f0fj6mh3ipfsrk3acy28av4-gst-plugins-bad-1.16.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/95g90mwl5kw95lpw31lznmzdqy4c7ic2-webkitgtk-2.26.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9gyx1vxdpc90v7qpkaign33vhn1s5hn0-wxwidgets-3.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ayv888qcz0a8h5c57w5c8y565rn1mfhj-python3.7-wxPython-4.0.7.post2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jb6y4snxlr5jjiqfa066b7jzcji1n6s1-python3.7-deeplabcut-2.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jb6y4snxlr5jjiqfa066b7jzcji1n6s1-python3.7-deeplabcut-2.1.3.drv' failed
```

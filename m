From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 19 Dec 2019 11:11:41 +0000
Message-ID: <61253.c567446033@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-567446033
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with imgaug ready & tensorflow fixed, this should be unblocked, but alas, an opencv problem has since cropped up with nvidia:

```
In file included from /build/source/modules/core/include/opencv2/core.hpp:54,                                                         
                 from /build/source/modules/core/include/opencv2/core/cuda.hpp:51,                                                    
                 from /build/source/opencv_contrib/cudaoptflow/include/opencv2/cudaoptflow.hpp:50,                                    
                 from /build/source/opencv_contrib/cudaoptflow/src/precomp.hpp:48,                                                    
                 from /build/source/opencv_contrib/cudaoptflow/src/nvidiaOpticalFlow.cpp:7:                                           
/build/source/modules/core/include/opencv2/core/base.hpp:320:40: error: expected constructor, destructor, or type conversion before '(
' token                                                                                                                               
 #define CV_Error( code, msg ) cv::error( code, msg, CV_Func, __FILE__, __LINE__ )                                                    
                                        ^                                                                                             
/build/source/opencv_contrib/cudaoptflow/src/nvidiaOpticalFlow.cpp:15:1: note: in expansion of macro 'CV_Error'                       
 CV_Error(cv::Error::HeaderIsNull, "Nvidia Optical Flow headers not found. Make sure cmake downloads it properly");
 ^~~~~~~~
make[2]: *** [modules/cudaoptflow/CMakeFiles/opencv_cudaoptflow.dir/build.make:110: modules/cudaoptflow/CMakeFiles/opencv_cudaoptflow.
dir/src/nvidiaOpticalFlow.cpp.o] Error 1
```

What's especially bizarre is my derivation actually calls for `opencv3` but this build log shows `opencv2`. Even weirder, the build begins by saying `opencv4` will be built:

```
❯ nix-build -I nixpkgs=. -A python3Packages.deeplabcut                                                                                
these derivations will be built:                                                                                                      
  /nix/store/20k4pjkwg953wcf6ybfarprddjy68f4w-opencv-4.1.2.drv                                                                        
  /nix/store/vnlzk6pnpywks52zi2z8i05kps7i4kaj-gst-plugins-bad-1.16.1.drv                                                              
  /nix/store/36xc9vcvvl16lnrcgzhjw5l8c2mfwyrn-webkitgtk-2.26.2.drv                                                                    
  /nix/store/3xcr7qn2amwpn8i5s62r7ry32ansv01m-wxwidgets-3.0.4.drv                                                                     
  /nix/store/1v079nrggs2g814ix33l9g0xgdj0lvvm-python3.7-wxPython-4.0.7.post2.drv                                                      
  /nix/store/ip33qg72z8g82ym5a9pcfgzjqzin3id8-python3.7-deeplabcut-2.1.3.drv                                                          
building '/nix/store/20k4pjkwg953wcf6ybfarprddjy68f4w-opencv-4.1.2.drv'...
```

Edit: if anyone wants to try building, execute the following: `nix-shell -I nixpkgs=https://github.com/tbenst/nixpkgs/archive/a6d77b1403caaf46f19223eab8638f55927f56e2.tar.gz -A python3Packages.deeplabcut` which uses my fork of nixpkgs that has the [imgaug-patch](https://github.com/NixOS/nixpkgs/pull/67494) + deeplabcut.

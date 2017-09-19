From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ants: bump version and fix sandboxed build
Date: Tue, 19 Sep 2017 00:16:13 +0000
Message-ID: <29538.c330391658@nixpkgs.nixlore.dev>
In-Reply-To: <29538@nixpkgs.nixlore.dev>
References: <29538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29538#issuecomment-330391658
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:

```
[ 98%] Linking CXX executable CompositeTransformUtilTestDriver
[ 98%] Built target CompositeTransformUtilTestDriver
Scanning dependencies of target ANTSFetchData
[ 98%] Generating /tmp/nix-build-ANTs-2.2.0.drv-0/ANTs-37ad4e20be3a5ecd26c2e4e41b49e778a0246c3d-src/build/ExternalData/TestData/Data/r16slice.nii.gz
-- Fetching "file:////tmp/nix-build-ANTs-2.2.0.drv-0/ANTs-37ad4e20be3a5ecd26c2e4e41b49e778a0246c3d-src/.ExternalData/MD5/37aaa33029410941bf4affff0479fa18"
-- Fetching "http://slicer.kitware.com/midas3/api/rest?method=midas.bitstream.download&checksum=37aaa33029410941bf4affff0479fa18"
-- Fetching "http://midas3.kitware.com/midas/api/rest?method=midas.bitstream.download&checksum=37aaa33029410941bf4affff0479fa18&algorithm=MD5"
-- Fetching "http://www.itk.org/files/ExternalData/MD5/37aaa33029410941bf4affff0479fa18"
CMake Error at /tmp/nix-build-ANTs-2.2.0.drv-0/ANTs-37ad4e20be3a5ecd26c2e4e41b49e778a0246c3d-src/CMake/ExternalData.cmake:743 (message):
  Object MD5=37aaa33029410941bf4affff0479fa18 not found at:

    file:////tmp/nix-build-ANTs-2.2.0.drv-0/ANTs-37ad4e20be3a5ecd26c2e4e41b49e778a0246c3d-src/.ExternalData/MD5/37aaa33029410941bf4affff0479fa18 ("Couldn't read a file:// file")
    http://slicer.kitware.com/midas3/api/rest?method=midas.bitstream.download&checksum=37aaa33029410941bf4affff0479fa18 ("Couldn't resolve host name")
    http://midas3.kitware.com/midas/api/rest?method=midas.bitstream.download&checksum=37aaa33029410941bf4affff0479fa18&algorithm=MD5 ("Couldn't resolve host name")
    http://www.itk.org/files/ExternalData/MD5/37aaa33029410941bf4affff0479fa18 ("Couldn't resolve host name")
Call Stack (most recent call first):
  /tmp/nix-build-ANTs-2.2.0.drv-0/ANTs-37ad4e20be3a5ecd26c2e4e41b49e778a0246c3d-src/CMake/ExternalData.cmake:765 (_ExternalData_download_object)


make[2]: *** [Examples/TestSuite/CMakeFiles/ANTSFetchData.dir/build.make:68: ExternalData/TestData/Data/r16slice.nii.gz.md5-stamp] Error 1
make[1]: *** [CMakeFiles/Makefile2:9377: Examples/TestSuite/CMakeFiles/ANTSFetchData.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/29vmlr8fp39l9z9w0cn6d2np5ikki2j7-ANTs-2.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/29vmlr8fp39l9z9w0cn6d2np5ikki2j7-ANTs-2.2.0.drv’ failed
```

From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clblas-cuda install failure due to nvidiatoolkit providing libOpenCL.so that refers to libOpenCL.so.1 but doesn't provide it
Date: Thu, 18 May 2017 21:06:30 +0000
Message-ID: <25902.c302541663@nixpkgs.nixlore.dev>
In-Reply-To: <25902@nixpkgs.nixlore.dev>
References: <25902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25902#issuecomment-302541663
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to give the latest unstable a try as well.  It dies during the `configurePhase` as it cannot find *libOpenCL.so* at all anymore.
```bash
nix-build '<nixpkgs>' -A clblas-cuda
```
```
...
-- Defined OPENCL_ROOT: /nix/store/lb8yzw0xsw7kd2ahzjsa7dgyhgll5n62-cudatoolkit-7.5.18, ENV{OPENCL_ROOT}: 
-- OPENCL_INCLUDE_DIRS: /nix/store/lb8yzw0xsw7kd2ahzjsa7dgyhgll5n62-cudatoolkit-7.5.18/include
-- Looking for CL_VERSION_2_0
-- Looking for CL_VERSION_2_0 - not found
-- Looking for CL_VERSION_1_2
-- Looking for CL_VERSION_1_2 - found
-- Looking for CL_VERSION_1_1
-- Looking for CL_VERSION_1_1 - found
-- FindOpenCL searching for 64-bit libraries
-- Could NOT find OPENCL (missing:  OPENCL_LIBRARIES) (found version "1.2")
-- FindOpenCL looked for libraries named: OpenCL
...
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
OPENCL_LIBRARIES (ADVANCED)
...
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-clblas-cuda-git-20160505.drv-0/clBLAS-d20977ec4389c6b3751e318779410007c5e272f8-src/Build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-clblas-cuda-git-20160505.drv-0/clBLAS-d20977ec4389c6b3751e318779410007c5e272f8-src/Build/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/ki7pirlcxs9317s5ras52cw32izikdr9-clblas-cuda-git-20160505.drv’ failed with exit code 1
error: build of ‘/nix/store/ki7pirlcxs9317s5ras52cw32izikdr9-clblas-cuda-git-20160505.drv’ failed
```
Looking through the [nvidiatoolkit](https://github.com/NixOS/nixpkgs/blob/32033f5bf300f0d94a786983110270fb8e053246/pkgs/development/compilers/cudatoolkit/default.nix#L83) source it looks like the recent commit 044a49f stripped out *libOpenCL.so* all together.  I guess that makes (1) above the correct solution.

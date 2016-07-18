From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Mon, 18 Jul 2016 23:44:34 +0000
Message-ID: <17076.c233491946@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233491946
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that superlu is missing openblas. Is this intended?

```
CMake Warning at CMakeLists.txt:78 (find_package):
  By not providing "FindOpenBlas.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "OpenBlas",
  but CMake did not find one.

  Could not find a package configuration file provided by "OpenBlas" with any
  of the following names:

    OpenBlasConfig.cmake
    openblas-config.cmake

  Add the installation prefix of "OpenBlas" to CMAKE_PREFIX_PATH or set
  "OpenBlas_DIR" to a directory containing one of the above files.  If
  "OpenBlas" provides a separate development package or SDK, be sure it has
  been installed.
```

Also, armadillo won't build for me on NixOS:

```
-- Generating '/tmp/nix-build-armadillo-7.200.2.drv-0/armadillo-7.200.2/build/ArmadilloConfig.cmake'
-- Generating '/tmp/nix-build-armadillo-7.200.2.drv-0/armadillo-7.200.2/build/ArmadilloConfigVersion.cmake'
-- Generating '/tmp/nix-build-armadillo-7.200.2.drv-0/armadillo-7.200.2/build/InstallFiles/ArmadilloConfig.cmake'
-- Generating '/tmp/nix-build-armadillo-7.200.2.drv-0/armadillo-7.200.2/build/InstallFiles/ArmadilloConfigVersion.cmake'
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
HDF5_z_LIBRARY
    linked by target "armadillo" in directory /tmp/nix-build-armadillo-7.200.2.drv-0/armadillo-7.200.2

-- Configuring incomplete, errors occurred!
```

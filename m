From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Thu, 18 Jul 2019 14:25:57 +0000
Message-ID: <64962.c512838896@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#issuecomment-512838896
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know Cmake, I need some help to fix it. I'm seeing this when I try to build it.


```
configuring                                                                                                                                          [110/372]
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUIL
D_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/03k57iy9jzacl8g8l6lqnmrb2p04m4xv-h3-3.4.4/include -DCMAKE
_INSTALL_LIBDIR=/nix/store/03k57iy9jzacl8g8l6lqnmrb2p04m4xv-h3-3.4.4/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/03k57iy9jzacl8g8l6lqnmrb2p04m4xv-h3-3.4.4/lib -DC
MAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/2pj2hdfy8jqy41hbh5h6z
7sqhmcpi7xy-cctools-binutils-darwin/bin/strip -DCMAKE_RANLIB=/nix/store/2pj2hdfy8jqy41hbh5h6z7sqhmcpi7xy-cctools-binutils-darwin/bin/ranlib -DCMAKE_AR=/nix/st
ore/2pj2hdfy8jqy41hbh5h6z7sqhmcpi7xy-cctools-binutils-darwin/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/03
k57iy9jzacl8g8l6lqnmrb2p04m4xv-h3-3.4.4 -DBUILD_SHARED_LIBS=ON
-- The C compiler identification is Clang 7.1.0
-- Check for working C compiler: /nix/store/qvagarl5ghs07v39zhszm5x9rn08k231-clang-wrapper-7.1.0/bin/clang                                                    -- Check for working C compiler: /nix/store/qvagarl5ghs07v39zhszm5x9rn08k231-clang-wrapper-7.1.0/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- Configuring done
CMake Warning (dev):
  Policy CMP0068 is not set: RPATH settings on macOS do not affect
  install_name.  Run "cmake --help-policy CMP0068" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

  For compatibility with older versions of CMake, the install_name fields for
  the following targets are still affected by RPATH settings:

   h3

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_POLICY_DEFAULT_CMP0025
```

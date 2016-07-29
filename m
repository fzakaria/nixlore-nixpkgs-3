From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt55.fcitx-qt5 don't build qt5 plugin folder
Date: Fri, 29 Jul 2016 05:49:51 +0000
Message-ID: <17252.c236100064@nixpkgs.nixlore.dev>
In-Reply-To: <17252@nixpkgs.nixlore.dev>
References: <17252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17252#issuecomment-236100064
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build `qt55.fcitx-qt5` on master and it fails because it don't find the `extra-cmake-modules`:

``` shell
$ nix-build -A qt55.fcitx-qt5 
these derivations will be built:
  /nix/store/his0c8izdx443cnhdn3vnmz6g1xzhnhz-fcitx-qt5-1.0.5.drv
building path(s) ‘/nix/store/9d179mghjmbk7l1q5dwiawwczxhq3cb8-fcitx-qt5-1.0.5’
unpacking sources
unpacking source archive /nix/store/alyq7vzrakkacj8mqps76fmmblzcp4g5-fcitx-qt5-1.0.5.tar.xz
source root is fcitx-qt5-1.0.5
setting SOURCE_DATE_EPOCH to timestamp 1450396957 of file fcitx-qt5-1.0.5/widgetsaddons/qtkeytransdata.h
patching sources
configuring
qmake: File exists
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9d179mghjmbk7l1q5dwiawwczxhq3cb8-fcitx-qt5-1.0.5/include -DCMAKE_INSTALL_LIBDIR=/nix/store/9d179mghjmbk7l1q5dwiawwczxhq3cb8-fcitx-qt5-1.0.5/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/9d179mghjmbk7l1q5dwiawwczxhq3cb8-fcitx-qt5-1.0.5/lib -DCMAKE_INSTALL_PREFIX=/nix/store/9d179mghjmbk7l1q5dwiawwczxhq3cb8-fcitx-qt5-1.0.5  
-- The C compiler identification is GNU 5.4.0
-- The CXX compiler identification is GNU 5.4.0
-- Check for working C compiler: /nix/store/4mhq8ic8wk46wpwjyghap1x7xfdk2rj3-gcc-wrapper-5.4.0/bin/gcc
-- Check for working C compiler: /nix/store/4mhq8ic8wk46wpwjyghap1x7xfdk2rj3-gcc-wrapper-5.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/4mhq8ic8wk46wpwjyghap1x7xfdk2rj3-gcc-wrapper-5.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/4mhq8ic8wk46wpwjyghap1x7xfdk2rj3-gcc-wrapper-5.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:8 (find_package):
  Could not find a package configuration file provided by "ECM" (requested
  version 1.4.0) with any of the following names:

    ECMConfig.cmake
    ecm-config.cmake

  Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
  to a directory containing one of the above files.  If "ECM" provides a
  separate development package or SDK, be sure it has been installed.


-- Configuring incomplete, errors occurred!
```

Shouldn't the derivation be something like below now that `extra-cmake-modules` are in the `qt5LibsFun`?

``` nix
{ stdenv, lib, fetchurl, cmake, fcitx, pkgconfig, qtbase, extra-cmake-modules }:

stdenv.mkDerivation rec {
  name = "fcitx-qt5-${version}";
  version = "1.0.5";

  src = fetchurl {
    url = "http://download.fcitx-im.org/fcitx-qt5/${name}.tar.xz";
    sha256 = "1pj1b04n8r4kl7jh1qdv0xshgzb3zrmizfa3g5h3yk589h191vwc";
  };

  buildInputs = [ cmake fcitx pkgconfig qtbase extra-cmake-modules ];

  preInstall = ''
    substituteInPlace platforminputcontext/cmake_install.cmake \
      --replace ${qtbase.out} $out
  '';

  meta = with stdenv.lib; {
    homepage    = "https://github.com/fcitx/fcitx-qt5";
    description = "Qt5 IM Module for Fcitx";
    license     = licenses.gpl2;
    platforms   = platforms.linux;
    maintainers = with maintainers; [ ericsagnes ];
  };

}
```

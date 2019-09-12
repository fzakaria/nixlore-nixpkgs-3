From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scribusUnstable fails to build on nixos-unstable
Date: Thu, 12 Sep 2019 11:48:45 +0000
Message-ID: <68548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68548
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't build or install the current `scribusUnstable` package.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p scribusUnstable`

Nix neither attempts fetch a build from the binary cache nor does it succeed at building.

**Expected behavior**

Nix downloads a pre-built scribus from the binary cache, or at least succeeds in building.

**Screenshots**

```
these derivations will be built:
  /nix/store/vkyrg754nlq6fvxyb9d103amm780ih8x-scribus-1.5.5.drv
building '/nix/store/vkyrg754nlq6fvxyb9d103amm780ih8x-scribus-1.5.5.drv'...
unpacking sources
unpacking source archive /nix/store/x0ck7g30bpazs63vhfwd0apf2zydjvsx-scribus-1.5.5.tar.xz
source root is scribus-1.5.5
setting SOURCE_DATE_EPOCH to timestamp 1564526264 of file scribus-1.5.5/scribus.kdevprj
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/m5wwsdqmb62xzjxa7q70x7j46f5b2d1m-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/m5wwsdqmb62xzjxa7q70x7j46f5b2d1m-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/m5wwsdqmb62xzjxa7q70x7j46f5b2d1m-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5 -DCMAKE_BUILD_TYPE=Release
-- Shared Library Flags:
-- The C compiler identification is GNU 7.4.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/382vgzzm7xrkqfply7y1h3fn03hp68m5-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/382vgzzm7xrkqfply7y1h3fn03hp68m5-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/382vgzzm7xrkqfply7y1h3fn03hp68m5-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/382vgzzm7xrkqfply7y1h3fn03hp68m5-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Scribus 1.5.5 will be built and installed into /nix/store/znnv1hbgmbflk3fg83r5nhl5xxbw094i-scribus-1.5.5
-- Machine: x86_64-unknown-linux-gnu, void pointer size: 8
-- Found target X86_64
-- Building for target x86_64-unknown-linux-gnu
-- Using standard ApplicationDataDir. You can change it with -DAPPLICATION_DATA_DIR
-- Using standard ApplicationConfigDir. You can change it with -DAPPLICATION_CONFIG_DIR
-- ----- USE QT 5-----
-- ----- USE QT Widgets-----
-- ----- USE Qt5Gui -----
-- ----- USE QT 5 XML -----
-- ----- USE Qt5Network -----
-- ----- USE Qt5OpenGL -----
-- ----- USE Qt5LinguistTools -----
-- ----- USE Qt5PrintSupport -----
-- Qt VERSION: 5.12.3
-- Enabling C++11 compiler features
-- Found ZLIB: /nix/store/62ar9xmrlcnlgmwgfi77xz6bq1180vhi-zlib-1.2.11/lib/libz.so
ZLIB Library Found OK
No OSG found, building without 3D Extension
-- Found JPEG: /nix/store/7g4403hm16wcya1ffn92n4icckvvyi0j-libjpeg-turbo-2.0.2/lib/libjpeg.so (found version "62")
JPEG Library Found OK
-- Found TIFF: /nix/store/yzf9167vr5idf3ziqjyhhqwmv9r0ibpy-libtiff-4.0.10/lib/libtiff.so (found version "4.0.10")
TIFF Library Found OK
-- Found PythonInterp: /nix/store/sxsxby9k9hni1zn55b8gqqxnkgv218dk-python-2.7.16-env/bin/python2 (found suitable version "2.7.16", minimum required is "2")
-- Found PythonLibs: /nix/store/sxsxby9k9hni1zn55b8gqqxnkgv218dk-python-2.7.16-env/lib/libpython2.7.so (found suitable version "2.7.16", minimum required is "2")
Python Library Found OK
-- Found Freetype: /nix/store/ry701aw6b19hi53h6l515y8yga54ia31-freetype-2.10.1/lib/libfreetype.so (found version "2.10.1")
-- FreeType2 Library Found OK
-- Looking for FT_Get_First_Char in /nix/store/ry701aw6b19hi53h6l515y8yga54ia31-freetype-2.10.1/lib/libfreetype.so
-- Looking for FT_Get_First_Char in /nix/store/ry701aw6b19hi53h6l515y8yga54ia31-freetype-2.10.1/lib/libfreetype.so - found
-- Looking for FT_Get_Next_Char in /nix/store/ry701aw6b19hi53h6l515y8yga54ia31-freetype-2.10.1/lib/libfreetype.so
-- Looking for FT_Get_Next_Char in /nix/store/ry701aw6b19hi53h6l515y8yga54ia31-freetype-2.10.1/lib/libfreetype.so - found
-- Found PkgConfig: /nix/store/4v0hxgxccb2i4k2j2gd96mpkmcxsy99x-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for one of the modules 'libcairo>=1.14.0;cairo>=1.14.0'
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
CAIRO Library Found OK
-- Found Cups: /nix/store/74p13c9l8av29drgkiln13rgsgzqb1gk-cups-2.2.11-lib/lib/libcups.so (found version "2.2.11")
CUPS Library Found OK
-- Found LibXml2: /nix/store/2falbql0rlhwd7xwwgzb7zx54a1bvbd3-libxml2-2.9.9/lib/libxml2.so (found version "2.9.9")
LIBXML2 Library Found OK
LCMS 2 ReleaseLibrary: /nix/store/sdzp6rh2b07vl15bdvdlv59a9vf6z97n-lcms2-2.9/lib/liblcms2.so
LCMS 2 Debug Library: LCMS2_LIBRARY_DEBUG-NOTFOUND
LCMS 2 Library: /nix/store/sdzp6rh2b07vl15bdvdlv59a9vf6z97n-lcms2-2.9/lib/liblcms2.so
LittleCMS-2 Library Found OK
-- Checking for one of the modules 'fontconfig'
FontConfig Found OK
-- Checking for one of the modules 'hunspell'
-- New HUNSPELL API found. Hunspell version 1.7.0
-- HUNSPELL INCLUDE
-- HUNSPELL LIBRARIES hunspell-1.7
Hunspell Found OK
-- Found OpenSSL: /nix/store/p9vc85c2bhsd3pyny65z2c8a6qv0c1bz-openssl-1.1.1c/lib/libcrypto.so (found version "1.1.1c")
OpenSSL found OK for installed version of PoDoFo (>= 0.9.5) - Enabling support for PDF embedded in AI
PoDoFo found OK
-- Found Boost: /nix/store/p01k2kxh6vvd4h3mkkr1fkp6hz5rw6wl-boost-1.67.0-dev/include (found version "1.67.0")
Boost Library Found OK
Building without  GraphicsMagick (use -DWANT_GRAPHICSMAGICK=1 to enable)
-- Checking for one of the modules 'libpoppler>=0.58.0;poppler>=0.58.0'
-- Checking for one of the modules 'libpoppler-cpp>=0.58.0;poppler-cpp>=0.58.0'
-- Found poppler
-- Found poppler libs: /nix/store/lcw41fq24syyi4wgzw52m8qbc98gq2ic-poppler-qt5-0.74.0/lib/libpoppler.so
-- Found poppler includes: /nix/store/y91qbanswjdiqzjc08h98q5k9a77flw8-poppler-qt5-0.74.0-dev/include/poppler
-- Checking for module 'librevenge-0.0'
--   No package 'librevenge-0.0' found
-- Checking for modules 'harfbuzz>=0.9.42;harfbuzz-icu'
--   No package 'harfbuzz-icu' found
CMake Error at /nix/store/97g3zdlrz7jr11w6p13w6l4dj2qcxjm3-cmake-3.15.1/share/cmake-3.15/Modules/FindPkgConfig.cmake:458 (message):
  A required package was not found
Call Stack (most recent call first):
  /nix/store/97g3zdlrz7jr11w6p13w6l4dj2qcxjm3-cmake-3.15.1/share/cmake-3.15/Modules/FindPkgConfig.cmake:637 (_pkg_check_modules_internal)
  CMakeLists.txt:1023 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/build/scribus-1.5.5/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/vkyrg754nlq6fvxyb9d103amm780ih8x-scribus-1.5.5.drv' failed with exit code 1
error: build of '/nix/store/vkyrg754nlq6fvxyb9d103amm780ih8x-scribus-1.5.5.drv' failed
```

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.09.git.1059e5b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(shane): `""`
 - channels(root): `"nixos-19.03pre170194.2a81eceeba6, home-manager"`
 - nixpkgs: `/pkgs/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- scribusUnstable
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68548

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: owncloud-client-2.4.1 fails to build: Unknown CMake command "qt5_use_modules".
Date: Wed, 04 Jul 2018 18:21:09 +0000
Message-ID: <43025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43025
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building `owncloud-client`, it fails with the following error:

```
CMake Error at src/csync/std/CMakeLists.txt:39 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".
```
(Full log below)

### Steps to reproduce

`nix-env -iA nixos.owncloud-client`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.09pre144878.687f5d2fa17 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre144959.be1461fc0ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Full log

```
building '/nix/store/q70p9m62g8mxqb3c63axy6v4j7kl2z08-owncloud-client-2.4.1.drv'...
unpacking sources
unpacking source archive /nix/store/nwi3y7842mby6pkyrrdk5ir8cy36w5yn-owncloudclient-2.4.1.tar.xz
source root is owncloudclient-2.4.1
setting SOURCE_DATE_EPOCH to timestamp 1519923295 of file owncloudclient-2.4.1/src/3rdparty/qtmacgoodies/src/src.pri
patching sources
applying patch /nix/store/x48wpi9m722f540ybljwjqd0zmkal311-find-sql.patch
patching file cmake/modules/QtVersionAbstraction.cmake
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/13kbbvsx7fzgkqjns11z65nadpk7mcbj-owncloud-client-2.4.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/13kbbvsx7fzgkqjns11z65nadpk7mcbj-owncloud-client-2.4.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/13kbbvsx7fzgkqjns11z65nadpk7mcbj-owncloud-client-2.4.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip -DCMAKE_RANLIB=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ranlib -DCMAKE_AR=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/13kbbvsx7fzgkqjns11z65nadpk7mcbj-owncloud-client-2.4.1 -UCMAKE_INSTALL_LIBDIR
-- The C compiler identification is GNU 7.3.0
-- The CXX compiler identification is GNU 7.3.0
-- Check for working C compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/gcc
-- Check for working C compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/g++
-- Check for working CXX compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build of crashreporter disabled.
cd60c2b88ac858339637575f124c58d88b42e78c
-- GIT_SHA1 cd60c2b88ac858339637575f124c58d88b42e78c
-- Could NOT find INOTIFY (missing: INOTIFY_LIBRARY_DIR)
-- Could NOT find Sphinx (missing: SPHINX_EXECUTABLE)
-- Could NOT find PdfLatex (missing: PDFLATEX_EXECUTABLE)
-- Found PkgConfig: /nix/store/f3bskwdag22502bvm6nfwkmg995jdiwb-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'sqlite3'
--   Found sqlite3, version 3.24.0
-- Found SQLite3: /nix/store/qi56lsi3j7bykk96hijbmar4bjf3vj3f-sqlite-3.24.0/lib/libsqlite3.so (Required is at least version "3.8.0")
-- Found ZLIB: /nix/store/yyv98fx38riz5q2sfhfsqbn6c9byri9y-zlib-1.2.11/lib/libz.so (found version "1.2.11")
CMake Warning at cmake/modules/QtVersionAbstraction.cmake:65 (find_package):
  By not providing "FindQt5LinguistTools.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "Qt5LinguistTools", but CMake did not find one.

  Could not find a package configuration file provided by "Qt5LinguistTools"
  with any of the following names:

    Qt5LinguistToolsConfig.cmake
    qt5linguisttools-config.cmake

  Add the installation prefix of "Qt5LinguistTools" to CMAKE_PREFIX_PATH or
  set "Qt5LinguistTools_DIR" to a directory containing one of the above
  files.  If "Qt5LinguistTools" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:218 (include)


Qt 5.11.0 at /nix/store/8xqn0hc98kaz3vwjvbrlqa0ywzfy97sz-qtbase-5.11.0-dev/include/;/nix/store/8xqn0hc98kaz3vwjvbrlqa0ywzfy97sz-qtbase-5.11.0-dev/include/QtCore;/nix/store/8xqn0hc98kaz3vwjvbrlqa0ywzfy97sz-qtbase-5.11.0-dev/.//mkspecs/linux-g++
-- Found Qt5Keychain: /nix/store/448y9msz32wdwbfkriic7w7mj6vasyw5-qtkeychain-qt5-0.8.0/lib/libqt5keychain.so
-- Performing Test WITH_FPIC
-- Performing Test WITH_FPIC - Success
-- Performing Test WITH_STACK_PROTECTOR
-- Performing Test WITH_STACK_PROTECTOR - Success
-- Performing Test WITH_FORTIFY_SOURCE
-- Performing Test WITH_FORTIFY_SOURCE - Success
-- Found SQLite3: /nix/store/qi56lsi3j7bykk96hijbmar4bjf3vj3f-sqlite-3.24.0/lib/libsqlite3.so;/nix/store/qi56lsi3j7bykk96hijbmar4bjf3vj3f-sqlite-3.24.0/lib/libsqlite3.so (Required is at least version "3.8.0")
-- Looking for argp.h
-- Looking for argp.h - found
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for asprintf
-- Looking for asprintf - found
-- Looking for fnmatch
-- Looking for fnmatch - found
-- Looking for timegm
-- Looking for timegm - found
-- Looking for strerror_r
-- Looking for strerror_r - found
-- Looking for utimes
-- Looking for utimes - found
-- Looking for lstat
-- Looking for lstat - found
CMake Error at src/csync/std/CMakeLists.txt:39 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43025

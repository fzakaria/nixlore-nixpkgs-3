From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spectral: broken in nixos-unstable, can't build - can't find `olm`
Date: Mon, 06 Jan 2020 09:49:13 +0000
Message-ID: <77034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77034
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update `spectral` since it seems broken on `nixos-unstable`.

However, I get an error indicating it can't find `olm` even though:
 1. `olm` is in `buildInputs`
 2. `olm` is at latest

I'm not sure if `olm` is not properly dropping files for pkg-config (I tried `nix-shell -p pkg-config -p olm` and then `pkg-config olm` had no output, so maybe the issue is with `olm`).

But I've also had difficulties packaging spectral previously, so maybe I'm doing something wrong.

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/6h4vmridjfrsc9vzpvkqaxrjj85c500k-spectral-unstable-2020-01-05.drv
building '/nix/store/6h4vmridjfrsc9vzpvkqaxrjj85c500k-spectral-unstable-2020-01-05.drv'...
unpacking sources
unpacking source archive /nix/store/fv89j9pc1a8bn1qs4g68id4jgqcfpvqf-spectral-23237d0
source root is spectral-23237d0
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/include -DCMAKE_INSTALL_SBINDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/py44bcdf8lf70px3ma0j77h400abb4w9-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/py44bcdf8lf70px3ma0j77h400abb4w9-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/py44bcdf8lf70px3ma0j77h400abb4w9-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/5vdkkybda05bb18dl73g4b6bxmh7r26m-spectral-unstable-2020-01-05
-- The CXX compiler identification is GNU 9.2.0
-- Check for working CXX compiler: /nix/store/2x9vxkwmxd8cwwly0b6qy0f5cb5zlh8f-gcc-wrapper-9.2.0/bin/g++
-- Check for working CXX compiler: /nix/store/2x9vxkwmxd8cwwly0b6qy0f5cb5zlh8f-gcc-wrapper-9.2.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test WARN__SUPPORTED
-- Performing Test WARN__SUPPORTED - Success
-- Performing Test WARN_all_SUPPORTED
-- Performing Test WARN_all_SUPPORTED - Success
-- Performing Test WARN_pedantic_SUPPORTED
-- Performing Test WARN_pedantic_SUPPORTED - Success
-- Performing Test WARN_extra_SUPPORTED
-- Performing Test WARN_extra_SUPPORTED - Success
-- Performing Test WARN_no-unused-parameter_SUPPORTED
-- Performing Test WARN_no-unused-parameter_SUPPORTED - Success
CMake Warning (dev) at CMakeLists.txt:67 (set):
  implicitly converting 'string' to 'STRING' type.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Performing Test WARN_error=return-type_SUPPORTED
-- Performing Test WARN_error=return-type_SUPPORTED - Success
-- Performing Test WARN_no-gnu-zero-variadic-macro-arguments_SUPPORTED
-- Performing Test WARN_no-gnu-zero-variadic-macro-arguments_SUPPORTED - Failed
CMake Error at include/libQuotient/3rdparty/libQtOlm/CMakeLists.txt:47 (find_package):
  By not providing "FindOlm.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Olm", but
  CMake did not find one.

  Could not find a package configuration file provided by "Olm" (requested
  version 3.0.0) with any of the following names:

    OlmConfig.cmake
    olm-config.cmake

  Add the installation prefix of "Olm" to CMAKE_PREFIX_PATH or set "Olm_DIR"
  to a directory containing one of the above files.  If "Olm" provides a
  separate development package or SDK, be sure it has been installed.


-- Configuring incomplete, errors occurred!
See also "/build/spectral-23237d0/build/CMakeFiles/CMakeOutput.log".
See also "/build/spectral-23237d0/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/6h4vmridjfrsc9vzpvkqaxrjj85c500k-spectral-unstable-2020-01-05.drv' failed with exit code 1
error: build of '/nix/store/6h4vmridjfrsc9vzpvkqaxrjj85c500k-spectral-unstable-2020-01-05.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77034

From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 16 Feb 2019 20:44:52 +0000
Message-ID: <55422.c464383208@nixpkgs.nixlore.dev>
In-Reply-To: <55422@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#issuecomment-464383208
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A ethminer     
these derivations will be built:
  /nix/store/jy4m3y3bvwj1v0vm7ciy3ydrbj4svi2j-ethminer-0.17.0.drv
building '/nix/store/jy4m3y3bvwj1v0vm7ciy3ydrbj4svi2j-ethminer-0.17.0.drv'...
unpacking sources
unpacking source archive /nix/store/myajjwbj782daxz6h69j9c6m4dq9b1m8-source
source root is source
patching sources
configuring
/build/source/build /build/source
-- [cable ] Cable 0.2.14 initialized
-- The C compiler identification is GNU 7.4.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/bzxfiz7l38g7b4d8rdlf4wc43fklah5h-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/bzxfiz7l38g7b4d8rdlf4wc43fklah5h-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/bzxfiz7l38g7b4d8rdlf4wc43fklah5h-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/bzxfiz7l38g7b4d8rdlf4wc43fklah5h-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- [cable ] Build type: Release
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   system
--   filesystem
--   thread
--   chrono
--   date_time
--   atomic
----------------------------------------------------------------------------
-- CMake 3.12.1
-- Build Release / Linux
----------------------------------------------------------------- components
-- ETHASHCL         Build OpenCL components                      ON
-- ETHASHCUDA       Build CUDA components                        ON
-- ETHASHCPU        Build CPU components (only for development)  OFF
-- ETHDBUS          Build D-Bus components                       ON
-- APICORE          Build API Server components                  ON
-- BINKERN          Install AMD binary kernels                   ON
-- DEVBUILD         Build with dev logging                       OFF
----------------------------------------------------------------------------

-- Performing Test ffunction-sections
-- Performing Test ffunction-sections - Success
-- Performing Test fdata-sections
-- Performing Test fdata-sections - Success
-- Performing Test Wl,--gc-sections
-- Performing Test Wl,--gc-sections - Success
-- Found Git: /nix/store/qyp22r9zfhpiykkj57rj6jcd6iwgdccy-git-2.19.2/bin/git (found version "2.19.2")
-- Found CUDA: /nix/store/qqpzxqw5nxxqyxlbjb9rw4sx8m2nfy8m-cudatoolkit-9.2.148.1 (found version "9.2")
-- Found OpenSSL: /nix/store/zxi65ww7bws5lqlxgljq0p2j6pd4waiv-openssl-1.0.2q/lib/libcrypto.so (found version "1.0.2q")
-- Looking for CL_VERSION_2_2
-- Looking for CL_VERSION_2_2 - found
-- Found OpenCL: /nix/store/cp6nlngvrhs5fbbkjh4c4dpafxzrxr8d-ocl-icd-2.2.10/lib/libOpenCL.so (found version "2.2")
-- Found PkgConfig: /nix/store/zq9pg3xg7d1v48ac10icw2li8qyjwqiz-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'dbus-1'
--   Found dbus-1, version 1.12.12
-- Configuring done
CMake Error in libethcore/CMakeLists.txt:
  Imported target "ethash::ethash" includes non-existent path

    "/nix/store/4bhcm2l7385z8rpbl1lkjpq61r6pppip-ethash-0.4.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in libethcore/CMakeLists.txt:
  Imported target "ethash::ethash" includes non-existent path

    "/nix/store/4bhcm2l7385z8rpbl1lkjpq61r6pppip-ethash-0.4.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in libpoolprotocols/CMakeLists.txt:
  Imported target "ethash::ethash" includes non-existent path

    "/nix/store/4bhcm2l7385z8rpbl1lkjpq61r6pppip-ethash-0.4.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in libpoolprotocols/CMakeLists.txt:
  Imported target "ethash::ethash" includes non-existent path

    "/nix/store/4bhcm2l7385z8rpbl1lkjpq61r6pppip-ethash-0.4.2/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in ethminer/CMakeLists.txt:
  Imported target "CLI11::CLI11" includes non-existent path

    "/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in ethminer/CMakeLists.txt:
  Imported target "CLI11::CLI11" includes non-existent path

    "/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done
-- Build files have been written to: /build/source/build
builder for '/nix/store/jy4m3y3bvwj1v0vm7ciy3ydrbj4svi2j-ethminer-0.17.0.drv' failed with exit code 1
error: build of '/nix/store/jy4m3y3bvwj1v0vm7ciy3ydrbj4svi2j-ethminer-0.17.0.drv' failed
```
ethash and cli11 are apparently not exporting the correct include path. any ideas here?

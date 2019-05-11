From: "mkovaxx" <mkovaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation that depends on CGAL fails
Date: Sat, 11 May 2019 07:27:52 +0000
Message-ID: <61276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61276
X-GitHub-Login: mkovaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nix-build` fails on a derivation that depends on CGAL.
It's quite strange because the same derivation worked fine just about a week ago.

### Steps to reproduce

```
git clone git@github.com:mkovacs/repro-cgal-nef3-triangulation-bug.git
cd repro-cgal-nef3-triangulation-bug
nix-build
```

## Technical details

Some paths in CMake's output seem erroneous, e.g.:
```
/nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_SetupBoost.cmake
```

Tried reinstalling `nix` (removing the `/nix` directory, etc.) to no avail.

Output of `nix-info`:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-17134-Microsoft, Ubuntu, 16.04.4 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(mate): `"nixpkgs-19.09pre178895.9ebc6ad944c"`
 - nixpkgs: `/home/mate/.nix-defexpr/channels/nixpkgs`

## Complete Build Output

```
mate@demorig:~/winhome/prog/repro-cgal-nef3-triangulation-bug$ nix-build
these derivations will be built:
  /nix/store/zd0hn0bxnqg9n29hv9xsn9lrif39hw2g-repro-0.1.0.drv
building '/nix/store/zd0hn0bxnqg9n29hv9xsn9lrif39hw2g-repro-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/g5r5wn568kzi9mjfwf3sisnb1vj4ic2m-repro-cgal-nef3-triangulation-bug
source root is repro-cgal-nef3-triangulation-bug
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9ihdv702v7yn5mdya1jwvxdxjyl05yc8-repro-0.1.0/include -DCMAKE_INSTALL_LIBDIR=/nix/store/9ihdv702v7yn5mdya1jwvxdxjyl05yc8-repro-0.1.0/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/9ihdv702v7yn5mdya1jwvxdxjyl05yc8-repro-0.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/6yjpyqkx6d9k5f2s2g8h9kz40q6rz1yx-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/6yjpyqkx6d9k5f2s2g8h9kz40q6rz1yx-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/6yjpyqkx6d9k5f2s2g8h9kz40q6rz1yx-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9ihdv702v7yn5mdya1jwvxdxjyl05yc8-repro-0.1.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working CXX compiler: /nix/store/ra3441ikg993p85kw3p1cnnm1g73h6hk-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/ra3441ikg993p85kw3p1cnnm1g73h6hk-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for C++ include pthread.h
-- Looking for C++ include pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   thread
--   chrono
--   system
--   date_time
--   atomic
CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:87 (include):
  include could not find load file:

    /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_SetupBoost.cmake
Call Stack (most recent call first):
  /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:142 (check_cgal_component)
  CMakeLists.txt:14 (find_package)


CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:115 (include):
  include could not find load file:

    /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_SetupCGAL_CoreDependencies.cmake
Call Stack (most recent call first):
  /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:147 (check_cgal_component)
  CMakeLists.txt:14 (find_package)


CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:163 (include):
  include could not find load file:

    /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_CreateSingleSourceCGALProgram.cmake
Call Stack (most recent call first):
  CMakeLists.txt:14 (find_package)


CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:164 (include):
  include could not find load file:

    /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_Macros.cmake
Call Stack (most recent call first):
  CMakeLists.txt:14 (find_package)


CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:165 (include):
  include could not find load file:

    /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14//nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGAL_Common.cmake
Call Stack (most recent call first):
  CMakeLists.txt:14 (find_package)


CMake Error at /nix/store/r0xq175sspg4ijw0kqjk0fyqh6ca7iz0-cgal-4.14/lib/cmake/CGAL/CGALConfig.cmake:168 (cgal_setup_module_path):
  Unknown CMake command "cgal_setup_module_path".
Call Stack (most recent call first):
  CMakeLists.txt:14 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-repro-0.1.0.drv-0/repro-cgal-nef3-triangulation-bug/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-repro-0.1.0.drv-0/repro-cgal-nef3-triangulation-bug/build/CMakeFiles/CMakeError.log".
killing process 256: No such process
builder for '/nix/store/zd0hn0bxnqg9n29hv9xsn9lrif39hw2g-repro-0.1.0.drv' failed with exit code 1
error: build of '/nix/store/zd0hn0bxnqg9n29hv9xsn9lrif39hw2g-repro-0.1.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61276

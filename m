From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antimony: could not find boost::python3
Date: Sat, 19 Jan 2019 17:00:28 +0000
Message-ID: <54329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54329
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[nix-shell:~]$ nix-shell -p antimony
warning: Nix search path entry '/etc/nixos/overlay' does not exist, ignoring
these derivations will be built:
  /nix/store/bjasadmdmk5p0jq7glbqh9ij758xp6fk-antimony-2018-07-17.drv
building '/nix/store/bjasadmdmk5p0jq7glbqh9ij758xp6fk-antimony-2018-07-17.drv'...
unpacking sources
unpacking source archive /nix/store/3wa89r6hm457ram1qg76jzviw7n4kpaj-source
source root is source
patching sources
applying patch /nix/store/07ar6yc0ccpyx9sb18ap7wz7k2zszc8l-paths-fix.patch
patching file app/CMakeLists.txt
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/izk681qfw08mkbg7hi2ww6mzkrcci9rn-antimony-2018-07-17/include -DCMAKE_INSTALL_LIBDIR=/nix/store/izk681qfw08mkbg7hi2ww6mzkrcci9rn-antimony-2018-07-17/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/izk681qfw08mkbg7hi2ww6mzkrcci9rn-antimony-2018-07-17/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/strip -DCMAKE_RANLIB=/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/ranlib -DCMAKE_AR=/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/izk681qfw08mkbg7hi2ww6mzkrcci9rn-antimony-2018-07-17 -DGITREV=60a58688e552f12501980c4bdab034ab0f2ba059 -DGITTAG=0.9.3 -DGITBRANCH=develop
-- The C compiler identification is GNU 7.4.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PythonLibs: /nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/lib/libpython3.7m.so (found suitable version "3.7.2", minimum required is "3.3")
CMake Warning at /nix/store/lw4xr0x2p6xyfgbk961lxh8vnnx7vn2r-cmake-3.12.1/share/cmake-3.12/Modules/FindBoost.cmake:1723 (message):
  No header defined for python-py36; skipping header check
Call Stack (most recent call first):
  CMakeLists.txt:28 (find_package)


CMake Warning at /nix/store/lw4xr0x2p6xyfgbk961lxh8vnnx7vn2r-cmake-3.12.1/share/cmake-3.12/Modules/FindBoost.cmake:1723 (message):
  No header defined for python-py34; skipping header check
Call Stack (most recent call first):
  CMakeLists.txt:28 (find_package)


CMake Error at CMakeLists.txt:36 (message):
  Could not find boost::python3


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/bjasadmdmk5p0jq7glbqh9ij758xp6fk-antimony-2018-07-17.drv' failed with exit code 1
error: build of '/nix/store/bjasadmdmk5p0jq7glbqh9ij758xp6fk-antimony-2018-07-17.drv' failed
```

### Steps to reproduce

nix-shell -p antimony

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.15-rt12, NixOS, 19.03.git.c8bf183 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(milan): `"nixos-17.03pre96925.1c50bdd"`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54329

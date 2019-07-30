From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.datatable is failing to build on Darwin
Date: Tue, 30 Jul 2019 19:47:36 +0000
Message-ID: <65611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65611
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Unable to build python3Packages.datatable.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A python3Packages.datatable`

**Expected behavior**
Derivation builds correctly

**Additional context**

Build error log
```
 λ nix-build -A python3Packages.datatable
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/nj0fakfpf6adxzsq7yx2lhf64afdrv4s-python3.7-datatable-0.8.0.drv
building '/nix/store/nj0fakfpf6adxzsq7yx2lhf64afdrv4s-python3.7-datatable-0.8.0.drv'...
unpacking sources
unpacking source archive /nix/store/6sv9c1j377k9gb2s62zsg7ph2w4hxhkz-datatable-0.8.0.tar.gz
source root is datatable-0.8.0
setting SOURCE_DATE_EPOCH to timestamp 1549398170 of file datatable-0.8.0/setup.cfg
patching sources
configuring
building

Start setup.py
  command = `bdist_wheel`

Determine the compiler
  Using compiler from environment variable `CXX`: clang++

Prepare the environment
  CC = clang++
  CXX = clang++
  LDFLAGS =
  ARCHFLAGS = -m64
  LLVM_CONFIG =
  MACOSX_DEPLOYMENT_TARGET = 10.10

Find an LLVM installation
  Environment variable LLVM = /nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0
  Llvm directory: /nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0
  Version: llvm7

Find compile include directories
  `c` is the main C++ source directory
  `/nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include/python3.7m` added from CONFINCLUDEPY
  `/nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include` added from sys.prefix
  `/nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/include` added from Llvm package
  `/nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/include/c++/v1` added from Llvm package
  Directory `/nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/include/c++/v1` not found, ignoring

Determine the extra compiler flags
  -fopenmp
  -std=c++11
  -stdlib=libc++
  -Ic
  -fPIC
  -O3
  -g0
  -Weverything
  -Wno-c++98-compat-pedantic
  -Wno-c99-extensions
  -Wno-exit-time-destructors
  -Wno-float-equal
  -Wno-global-constructors
  -Wno-switch-enum
  -Wno-weak-template-vtables
  -I/nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include
  -isystem /nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include
  -I/nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include/python3.7m
  -isystem /nix/store/7z8qn9wsilmsa92ipc1qvg5zq9npi9lm-python3-3.7.4/include/python3.7m
  -I/nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/include
  -isystem /nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/include
  -Ic

Find the required dynamic libraries
  /nix/store/m9zwymfk81y2vvwjbsb4hn2pjcq8s22m-llvm-7.1.0/lib/libomp.dylib does not exist

Determine the extra linker flags


SystemExit: `locate` command returned the following error:


builder for '/nix/store/nj0fakfpf6adxzsq7yx2lhf64afdrv4s-python3.7-datatable-0.8.0.drv' failed with exit code 1
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(yl): `"darwin, nixpkgs-19.09pre185256.5b8b5a694c7"`
 - nixpkgs: `/run/current-system/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pythonPackages.datatable
# a list of nixos modules affected by the problem
module:
```
cc @abbradar @jonringer @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65611

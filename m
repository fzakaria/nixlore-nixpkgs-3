From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkl: incorrect install_name on Darwin
Date: Fri, 15 Mar 2019 14:06:01 +0000
Message-ID: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin, build `numpy` with `mkl` support fails with the following error message:
```
running install tests
/private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python3.7-numpy-1.16.1.drv-0/numpy-1.16.1/dist /private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python3.7-numpy-1.16.1.drv-0/numpy-1.16.1
Traceback (most recent call last):
  File "/nix/store/hkc0b2xa80jwahgbpc1hnlizhn2fs79k-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/__init__.py", line 16, in <module>
    from . import multiarray
  File "/nix/store/hkc0b2xa80jwahgbpc1hnlizhn2fs79k-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/multiarray.py", line 12, in <module>
    from . import overrides
  File "/nix/store/hkc0b2xa80jwahgbpc1hnlizhn2fs79k-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ImportError: dlopen(/nix/store/hkc0b2xa80jwahgbpc1hnlizhn2fs79k-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-darwin.so, 2): Library not loaded: @rpath/libmkl_rt.dylib
  Referenced from: /nix/store/hkc0b2xa80jwahgbpc1hnlizhn2fs79k-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-darwin.so
  Reason: image not found
```
### Steps to reproduce

Create the following overlay (as per the documentation):
```
self: super: {
  python37 = super.python37.override {
    packageOverrides = python-self: python-super: {
      numpy = python-super.numpy.override {
        blas = super.pkgs.mkl;
      };
    };
  };
}
```
and then build the package:
```
nix-build '<nixpkgs>' -A python3Packages.numpy
```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(smaret): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/store/pinfra2z615k0452ya61daqcdg9vxidm-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57697

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.6 depends on ld at run-time
Date: Sat, 13 May 2017 15:27:30 +0000
Message-ID: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Python 3.6 fixed Python bug [ctypes `find_library` should search `LD_LIBRARY_PATH` on Linux](https://bugs.python.org/issue9998).

When you call e.g. `find_library("m")`, it splits `LD_LIBRARY_PATH` by colons (`:`), and for each entry `/path/to/entry/e` shelling out to `ld`, like:

`ld -t -L /path/to/entry/e -o /dev/null -lm`

The code: https://hg.python.org/cpython/rev/385181e809bc

Note that the code fails silently:
```python
            except Exception as e:
                pass  # result will be None
```
We must add `binutils` to `python36`'s (and newer) runtime to make it `find_library()` work.

### Steps to reproduce

With `binutils` providing `ld` in PATH:
```
# nix-shell --pure -p python36 binutils --run "LD_LIBRARY_PATH=$(nix-build --no-out-link -E '(import <nixpkgs> {}).glibc')/lib python -c \"from ctypes.util import *; print(find_library('m'))\""
libm.so.6
```
Without:
```
# nix-shell --pure -p python36 --run "LD_LIBRARY_PATH=$(nix-build --no-out-link -E '(import <nixpkgs> {}).glibc')/lib python -c \"from ctypes.util import *; print(find_library('m'))\""
None
```
## Technical details

* System: 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25763

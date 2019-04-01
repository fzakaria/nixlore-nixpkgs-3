From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyarrow fails to build
Date: Mon, 01 Apr 2019 22:40:12 +0000
Message-ID: <58717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58717
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pyarrow fails to build with the error "error: [Errno 13] Permission denied: 'allocator.h'"


### Steps to reproduce
```
$ nix-env -iA nixpkgs.python3Packages.pyarrow
...
-- Running cmake --build for pyarrow
cmake --build . --config release --
[ 11%] Compiling Cython CXX source for lib...
[ 11%] Built target lib_pyx
Scanning dependencies of target lib
[ 22%] Building CXX object CMakeFiles/lib.dir/lib.cpp.o
[ 33%] Linking CXX shared module release/lib.cpython-37m-x86_64-linux-gnu.so
[ 33%] Built target lib
[ 44%] Compiling Cython CXX source for _csv...
[ 44%] Built target _csv_pyx
Scanning dependencies of target _csv
[ 55%] Building CXX object CMakeFiles/_csv.dir/_csv.cpp.o
[ 66%] Linking CXX shared module release/_csv.cpython-37m-x86_64-linux-gnu.so
[ 66%] Built target _csv
[ 77%] Compiling Cython CXX source for _parquet...
[ 77%] Built target _parquet_pyx
Scanning dependencies of target _parquet
[ 88%] Building CXX object CMakeFiles/_parquet.dir/_parquet.cpp.o
[100%] Linking CXX shared module release/_parquet.cpython-37m-x86_64-linux-gnu.so
[100%] Built target _parquet
-- Finished cmake --build for pyarrow
Bundling includes: release/include
error: [Errno 13] Permission denied: 'allocator.h'
builder for '/nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv' failed with exit code 1
error: build of '/nix/store/mvb29j4y0gf64iplfr0yqsb4ab40jy45-python3.7-pyarrow-0.12.0.drv' failed

```


## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.33.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.4 (Maipo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(nixadm): `"nixpkgs-19.09pre173445.796a8764ab8"`
 - nixpkgs: `/u/avorobiev/.nix-defexpr/channels_nixadm/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58717

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.rocksdb-haskell won't compile on OSX
Date: Fri, 16 Dec 2016 20:27:12 +0000
Message-ID: <21215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21215
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles on Linux, but fails to do so on OSX:

```
Building rocksdb-0.1.0...
Preprocessing library rocksdb-0.1.0...
dyld: Library not loaded: librocksdb.4.13.dylib
  Referenced from: /private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-rocksdb-0.1.0.drv-0/rocksdb-haskell-0a5bced/dist/build/Database/RocksDB/C_hsc_make
  Reason: image not found
running dist/build/Database/RocksDB/C_hsc_make failed (exit code -5)
command was: dist/build/Database/RocksDB/C_hsc_make  >dist/build/Database/RocksDB/C.hs
```

Rocksdb library is passed correctly (as this works on Linux):

```
configureFlags: --verbose --prefix=/nix/store/9426hvvp9cr84yfwv9vjqq6kpd3z5zd0-rocksdb-0.1.0 --libdir=$prefix/lib/$compiler --
libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-rocksdb-0.1.
0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --enable-library-profiling --d
isable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix
/store/ny14y5f1s0fzcz9s2nyayqy3vbrmjgfx-rocksdb-4.13/include --extra-lib-dirs=/nix/store/ny14y5f1s0fzcz9s2nyayqy3vbrmjgfx-rocksdb-4.13/lib
```

and the library is there:

```
$ ls -la /nix/store/ny14y5f1s0fzcz9s2nyayqy3vbrmjgfx-rocksdb-4.13/lib    
total 40464
dr-xr-xr-x  11 admin  wheel       374 Jan  1  1970 .
dr-xr-xr-x   4 admin  wheel       136 Jan  1  1970 ..
-r-xr-xr-x   1 admin  wheel   4825312 Jan  1  1970 librocksdb.4.13.4.dylib
lrwxr-xr-x   1 admin  wheel        23 Jan  1  1970 librocksdb.4.13.dylib -> librocksdb.4.13.4.dylib
lrwxr-xr-x   1 admin  wheel        23 Jan  1  1970 librocksdb.4.dylib -> librocksdb.4.13.4.dylib
lrwxr-xr-x   1 admin  wheel        23 Jan  1  1970 librocksdb.dylib -> librocksdb.4.13.4.dylib
-r-xr-xr-x   1 admin  wheel   5065852 Jan  1  1970 librocksdb_debug.4.13.4.dylib
lrwxr-xr-x   1 admin  wheel        29 Jan  1  1970 librocksdb_debug.4.13.dylib -> librocksdb_debug.4.13.4.dylib
lrwxr-xr-x   1 admin  wheel        29 Jan  1  1970 librocksdb_debug.4.dylib -> librocksdb_debug.4.13.4.dylib
-r-xr-xr-x   1 admin  wheel  10795016 Jan  1  1970 librocksdb_debug.a
lrwxr-xr-x   1 admin  wheel        29 Jan  1  1970 librocksdb_debug.dylib -> librocksdb_debug.4.13.4.dylib
```

Any tips are appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21215

From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RethinkDB 2.2.4 Build Failure Darwin
Date: Wed, 12 Aug 2015 13:19:52 +0000
Message-ID: <9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9216
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to install the newest RethinkDB released yesterday, ver 2.1.0. Only thing I have changed from the `default.nix` file is the src:

``` nix
      src = pkgs.fetchurl {
        url = "http://download.rethinkdb.com/dist/rethinkdb-2.1.0-1.tgz";
        sha256 = "0i1bb6k2bsl15f6a9kq9708hh5n4b6rcg8dbdxq4lh07a4f4c9sx";
      };
```

Here is the tail end of the build that errors:

```
68 warnings generated.
13 warnings generated.
    [398/398] LD build/release_clang_jemalloc/rethinkdb
/nix/store/70k3xljbry6952xbwxhcflfkrh2ch0f9-bash-4.3-p39/bin/bash: objdump: command not found
Failed to link in jemalloc.
src/build.mk:355: recipe for target 'build/release_clang_jemalloc/rethinkdb' failed
make[1]: *** [build/release_clang_jemalloc/rethinkdb] Error 1
make[1]: *** Deleting file 'build/release_clang_jemalloc/rethinkdb'
Makefile:52: recipe for target 'make' failed
make: *** [make] Error 2
builder for ‘/nix/store/x7s39mdah1ak8byp2xagz5d9rzqmaz6w-rethinkdb-2.1.0-1.drv’ failed with exit code 2
error: build of ‘/nix/store/x7s39mdah1ak8byp2xagz5d9rzqmaz6w-rethinkdb-2.1.0-1.drv’ failed
```

So I tried adding binutils-raw to the buildInputs, but then I get this error:

```
68 warnings generated.
    [398/398] LD build/release_clang_jemalloc/rethinkdb
dyld: lazy symbol binding failed: Symbol not found: _libintl_dgettext
  Referenced from: /nix/store/3mx4zr2q68v7jhj1x15vfjngfxhk0rl7-binutils-2.23.1/lib/libbfd-2.23.1.dylib
  Expected in: flat namespace

dyld: Symbol not found: _libintl_dgettext
  Referenced from: /nix/store/3mx4zr2q68v7jhj1x15vfjngfxhk0rl7-binutils-2.23.1/lib/libbfd-2.23.1.dylib
  Expected in: flat namespace

Failed to link in jemalloc.
src/build.mk:355: recipe for target 'build/release_clang_jemalloc/rethinkdb' failed
make[1]: *** [build/release_clang_jemalloc/rethinkdb] Error 1
make[1]: *** Deleting file 'build/release_clang_jemalloc/rethinkdb'
Makefile:52: recipe for target 'make' failed
make: *** [make] Error 2
builder for ‘/nix/store/g7hrsdn0gz9f48s6jyj6lcjwnng2g88b-rethinkdb-2.1.0-1.drv’ failed with exit code 2
error: build of ‘/nix/store/g7hrsdn0gz9f48s6jyj6lcjwnng2g88b-rethinkdb-2.1.0-1.drv’ failed
```

Not sure how to proceed. cc @wkennington @thoughtpolice @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9216

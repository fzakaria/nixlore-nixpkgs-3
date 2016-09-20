From: "mulderr" <mulderr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gi-pango: build failure, missing cairo dependency
Date: Tue, 20 Sep 2016 17:20:19 +0000
Message-ID: <18795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18795
X-GitHub-Login: mulderr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gi-pango` fails to build with the following error:

```
Failed to load shared library 'libcairo-gobject.so.2' referenced by the typelib: libcairo-gobject.so.2: cannot open shared object file: No such file or directory
Could not resolve symbol "cairo_gobject_context_get_type" in namespace "cairo"
```
### Steps to reproduce

```
nix-shell -p 'pkgs.haskell.packages.ghc801.ghcWithPackages (ps: with ps; [ gi-pango ])'

(...)

** (process:22156): WARNING **: Failed to load shared library 'libcairo-gobject.so.2' referenced by the typelib: libcairo-gobject.so.2: cannot open shared object file: No such file or directory
Could not resolve symbol "cairo_gobject_context_get_type" in namespace "cairo"
CallStack (from HasCallStack):
error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:136:8 in
haskell-gi-0.18-6bonzHKr6mb9hJdTalDE3q:Data.GI.CodeGen.LibGIRepository
builder for ‘/nix/store/qas2najqaiir02m0ssf7bprf6wpzl20r-gi-pango-1.0.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/r5v795lgpqqz31mnd3ppfl0w4vgfw8y4-ghc-8.0.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r5v795lgpqqz31mnd3ppfl0w4vgfw8y4-ghc-8.0.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details
- System: 16.09beta335.7617e7e (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09beta335.7617e7e
## Workaround
#16998 has an explanation and solution which seems to have already been applied for `gi-cairo`:

```
preCompileBuildDriver = ''
  PKG_CONFIG_PATH+=":${cairo}/lib/pkgconfig"
  setupCompileFlags+=" $(pkg-config --libs cairo-gobject)"
  '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18795

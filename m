From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc881 gtk related packages: multiple definition of C symbols
Date: Thu, 12 Dec 2019 19:18:59 +0000
Message-ID: <75570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75570
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

A lot of the `gtk` related haskell libraries fails to build with `haskell.packages.ghc881` (GHC `8.8.1`) because of multiple definition of some glibc symbols.

**To Reproduce**
```
$ nix build -f channel:nixpkgs-unstable haskell.packages.ghc881.gio 
builder for '/nix/store/5xdd5x4vyw3hf0kf67jkvw9kdpwn1zw8-gio-0.13.6.1.drv' failed with exit code 1; last 10 log lines:
  /nix/store/a9ms1pkj00sgssxqr2cvryv3h5fki4an-binutils-2.31.1/bin/ld: dist/build/System/GIO/File/File.dyn_o: in function `putchar_unlocked':
  (.text+0x2059a): multiple definition of `putchar_unlocked'; dist/build/System/GIO/Async/AsyncResult.dyn_o:(.text+0x9ca): first defined here
  /nix/store/a9ms1pkj00sgssxqr2cvryv3h5fki4an-binutils-2.31.1/bin/ld: dist/build/System/GIO/File/File.dyn_o: in function `wcstoumax':
  (.text+0x2030b): multiple definition of `wcstoumax'; dist/build/System/GIO/Async/AsyncResult.dyn_o:(.text+0x73b): first defined here
  /nix/store/a9ms1pkj00sgssxqr2cvryv3h5fki4an-binutils-2.31.1/bin/ld: dist/build/System/GIO/File/File.dyn_o: in function `strtoumax':
  (.text+0x202e5): multiple definition of `strtoumax'; dist/build/System/GIO/Async/AsyncResult.dyn_o:(.text+0x715): first defined here
  /nix/store/a9ms1pkj00sgssxqr2cvryv3h5fki4an-binutils-2.31.1/bin/ld: dist/build/System/GIO/File/File.dyn_o: in function `getchar':
  (.text+0x20490): multiple definition of `getchar'; dist/build/System/GIO/Async/AsyncResult.dyn_o:(.text+0x8c0): first defined here
  collect2: error: ld returned 1 exit status
  `cc' failed in phase `Linker'. (Exit code: 1)
[0 built (1 failed)]
error: build of '/nix/store/5xdd5x4vyw3hf0kf67jkvw9kdpwn1zw8-gio-0.13.6.1.drv' failed
```
Works fine with `ghc865`:
```
$ nix build -f channel:nixpkgs-unstable haskell.packages.ghc865.gio
[7 copied (34.7 MiB), 2.2 MiB DL]
```
This can be fixed with:
```
$ nix build -f channel:nixpkgs-unstable '(with import <nixpkgs> {}; haskell.packages.ghc881.gio.overrideAttrs(_: {NIX_LDFLAGS="--allow-multiple-definition";})'
```
It may be an GHC issue however.

**Expected behavior**

It should build without the custom override.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - channels(guillaume): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75570

From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC does not compile on pkgsMusl after the ld.gold change
Date: Tue, 07 Apr 2020 21:24:41 +0000
Message-ID: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

GHC does not compile on `pkgsMusl` anymore, after https://github.com/NixOS/nixpkgs/pull/80466 is merged, failing with this error:

```
...
checking for dllwrap... no
checking for -objdump... objdump
checking for x86_64-unknown-linux-musl-gcc... /nix/store/wv11dyp6p1sk8il4wxqn3rd9bclhf9m8-gcc-wrapper-9.2.0/bin/cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... configure: error: in `/tmp/nix-build-ghc-8.6.5.drv-0/ghc-8.6.5':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use `--host'.
See `config.log' for more details
builder for '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' failed with exit code 1
17403: failed: NixPermanentFailure builder for '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' failed with exit code 1
error: build of '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' on 'ssh://nxb-4' failed: builder for '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' failed with exit code 1
builder for '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' failed with exit code 1
error: build of '/nix/store/ydqgcy4yahnlahbazhj9r69j7ijwvnb3-ghc-8.6.5.drv' failed
```

**To Reproduce**

```
$ nix-build -A pkgsMusl.haskell.packages.ghc865.ghc
```

I only confirmed `ghc865` to be caused by the commit I mentioned. GHC 8.8 and GHC 8.10 also doesn't compile with `pkgsMusl` currently, but I don't know if this exact commit is the cause since compiling them takes a long time.

Edit: I reproduced the issue also with `ghc882` and `ghc8101`.

cc @peti @adamse @nh2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84670

From: "soenkehahn" <soenkehahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build fails for cabal packages with conditionals in test suites
Date: Tue, 15 Jul 2014 12:31:12 +0000
Message-ID: <3283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3283
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a minimal cabal package that is buildable through `cabal-install`, but `nix-build` fails during the configuration phase:

https://github.com/soenkehahn/nix-cabal-bug

This is the error message:

```
these derivations will be built:
  /nix/store/5gdf8zwbsn6m6hc9p2k0zdjq7kdflgln-nix-cabal-bug-0.1.0.0.drv
building path(s) `/nix/store/vq84lmw8x9l9shd8pcmk92sfy18vnwrq-nix-cabal-bug-0.1.0.0'
building /nix/store/vq84lmw8x9l9shd8pcmk92sfy18vnwrq-nix-cabal-bug-0.1.0.0
unpacking sources
unpacking source archive /nix/store/cl9xrva9zinmjh5sm3pzvbl9rvw784zj-nix-cabal-bug
source root is nix-cabal-bug
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, Setup.o )
Linking Setup ...
configure flags: --enable-split-objs --disable-library-profiling --disable-shared --enable-library-vanilla --disable-executable-dynamic --enable-tests 
Setup: nix-cabal-bug.cabal:21: Parse of field 'type' failed.
building
Setup: Run the 'configure' command first.
builder for `/nix/store/5gdf8zwbsn6m6hc9p2k0zdjq7kdflgln-nix-cabal-bug-0.1.0.0.drv' failed with exit code 1
error: build of `/nix/store/5gdf8zwbsn6m6hc9p2k0zdjq7kdflgln-nix-cabal-bug-0.1.0.0.drv' failed
```

(I've looked a bit into the issue and it seems that the cabal file is transformed before being copied into the source directory that is given to the build process. This transformation does something wrong in this special case.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3283

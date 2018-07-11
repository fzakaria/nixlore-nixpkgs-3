From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing stack fails with `clang: Argument list too long`
Date: Wed, 11 Jul 2018 05:41:17 +0000
Message-ID: <43324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43324
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
$ nix-shell -p stack
these derivations will be built:
  /nix/store/7h6kmlvpw0hbnd6nm11vn8dx9hmqh5gc-stack-1.7.1.drv
building '/nix/store/7h6kmlvpw0hbnd6nm11vn8dx9hmqh5gc-stack-1.7.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/4qpi15k2zr3rhw2xmnlyw070vprv97n5-ghc-8.2.2.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/0xr8nd9ga0c1na3mw2jkr6wmq8rjgkwy-stack-1.7.1.tar.gz
source root is stack-1.7.1
setting SOURCE_DATE_EPOCH to timestamp 1524865969 of file stack-1.7.1/stack.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/stack-1.7.1/revision/4.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-stack-1.7.1.drv-0/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-stack-1.7.1.drv-0/Main.o )
Linking Setup ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
builder for '/nix/store/7h6kmlvpw0hbnd6nm11vn8dx9hmqh5gc-stack-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/7h6kmlvpw0hbnd6nm11vn8dx9hmqh5gc-stack-1.7.1.drv' failed
```


## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.6.0, macOS 10.13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(tomc): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43324

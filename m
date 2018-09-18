From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC on macOS fails with undefined symbols related to iconv.
Date: Tue, 18 Sep 2018 00:19:56 +0000
Message-ID: <46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46814
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On macOS 10.13.6, cabal-install (installed with a fresh Nix install) cannot build a new project due to not being able to find `_iconv`, `_iconv_open`, `_iconv_close`, and `_locale_charset`, all referenced by `libHSbase`.

Terminal output attached: [log.txt](https://github.com/NixOS/nixpkgs/files/2390653/log.txt)

The build command executed by cabal is:
```
➜  ~/Test /Users/lukeworth/.nix-profile/bin/ghc --make -fbuilding-cabal-package -O -static -outputdir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -odir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -hidir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -stubdir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -i -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -i. -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/global-autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/global-autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -I/Users/lukeworth/.nix-profile/include -optP-include -optP/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen/cabal_macros.h -L/Users/lukeworth/.nix-profile/lib -hide-all-packages -Wmissing-home-modules -no-user-package-db -package-db /Users/lukeworth/.cabal/store/ghc-8.4.3/package.db -package-db /Users/lukeworth/Test/dist-newstyle/packagedb/ghc-8.4.3 -package-db /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/package.conf.inplace -package-id base-4.11.1.0 -XHaskell2010 ./Main.hs -o /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test -hide-all-packages
```

If I append `-liconv`:
```
➜  ~/Test /Users/lukeworth/.nix-profile/bin/ghc --make -fbuilding-cabal-package -O -static -outputdir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -odir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -hidir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -stubdir /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -i -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -i. -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen -i/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/global-autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/global-autogen -I/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test-tmp -I/Users/lukeworth/.nix-profile/include -optP-include -optP/Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/autogen/cabal_macros.h -L/Users/lukeworth/.nix-profile/lib -hide-all-packages -Wmissing-home-modules -no-user-package-db -package-db /Users/lukeworth/.cabal/store/ghc-8.4.3/package.db -package-db /Users/lukeworth/Test/dist-newstyle/packagedb/ghc-8.4.3 -package-db /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/package.conf.inplace -package-id base-4.11.1.0 -XHaskell2010 ./Main.hs -o /Users/lukeworth/Test/dist-newstyle/build/x86_64-osx/ghc-8.4.3/Test-0.1.0.0/x/Test/build/Test/Test -hide-all-packages -liconv
```
the build succeeds and the generated program executes as expected.

I have just freshly installed Nix 2.1.1 and cabal-install/ghc was one of the first things I installed.

### Steps to reproduce

```
nix-env -i ghc
nix-env -i cabal-install
mkdir Test
cd Test
cabal init
# Accept all default options
cabal new-build
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixpkgs-19.03pre152754.f456d7f5753"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46814

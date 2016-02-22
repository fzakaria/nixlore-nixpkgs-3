From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS fails to build on the latest release-15.09
Date: Mon, 22 Feb 2016 09:05:37 +0000
Message-ID: <13364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13364
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @cstrahan @luite  I noticed that on the latest `release-15.09` GHCJS fails to build:

```
nix-build -A haskell.compiler.ghcjs
...
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0$ [ghcjs-pkg]: /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg "--simple-output" "field" "ghcjs-prim" "key"
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg --simple-output field ghcjs-prim key
ghcjs_B7KLFJ07Vte3zPHAgRIBTb
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0$ writing wiredinkeys.yaml
/tmp/nix-build-ghcjs-0.2.0.drv-0/ghcjs-561365ba1667053b5dc5846e2a8edb33eaa3f6dd-src$ [ghcjs-pkg]: /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg "list" "--simple-output" "--no-user-package-db"
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg list --simple-output --no-user-package-db
Cabal-1.22.4.0 array-0.5.1.0 base-4.8.0.0 binary-0.7.5.0 bytestring-0.10.6.0 containers-0.5.6.3 deepseq-1.4.1.1 directory-1.2.2.0 filepath-1.4.0.0 ghc-prim-0.4.0.0 ghcjs-prim-0.1.0.0 integer-gmp-0.5.1.0 old-locale-1.0.0.7 pretty-1.1.3.2 primitive-0.6.1.0 process-1.2.3.0 rts-1.0 template-haskell-2.10.0.0 time-1.5.0.1 transformers-0.4.3.0 unix-2.7.1.0
unregistering Cabal-1.22.4.0
/tmp/nix-build-ghcjs-0.2.0.drv-0/ghcjs-561365ba1667053b5dc5846e2a8edb33eaa3f6dd-src$ [ghcjs-pkg]: /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg "unregister" "Cabal-1.22.4.0" "--no-user-package-db"
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg unregister Cabal-1.22.4.0 --no-user-package-db
installing Cabal library
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghcjs-boot$ [ghcjs-pkg]: /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg "list" "--simple-output" "--no-user-package-db"
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg list --simple-output --no-user-package-db
array-0.5.1.0 base-4.8.0.0 binary-0.7.5.0 bytestring-0.10.6.0 containers-0.5.6.3 deepseq-1.4.1.1 directory-1.2.2.0 filepath-1.4.0.0 ghc-prim-0.4.0.0 ghcjs-prim-0.1.0.0 integer-gmp-0.5.1.0 old-locale-1.0.0.7 pretty-1.1.3.2 primitive-0.6.1.0 process-1.2.3.0 rts-1.0 template-haskell-2.10.0.0 time-1.5.0.1 transformers-0.4.3.0 unix-2.7.1.0
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghcjs-boot/boot/cabal/Cabal$ rm_rf dist
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghcjs-boot$ [cabal]: /nix/store/p469cjd3fd30yb3bkj9yfxmg4sjkd6w3-cabal-install-1.22.8.0/bin/cabal "--config-file" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig" "--ignore-sandbox" "install" "./boot/cabal/Cabal" "--global" "--ghcjs" "--one-shot" "--avoid-reinstalls" "--builddir" "dist" "--with-compiler" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs" "--with-gcc" "/nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc" "--with-hc-pkg" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg" "--prefix" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0" "--libdir" "$prefix/lib/$compiler" "--libsubdir" "$pkgid" "--enable-documentation" "--haddock-html" "--haddock-hoogle" "--haddock-hyperlink-source" "--enable-shared" "--enable-library-profiling" "--root-cmd" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/run.sh" "-v2" "--dry-run"
/nix/store/p469cjd3fd30yb3bkj9yfxmg4sjkd6w3-cabal-install-1.22.8.0/bin/cabal --config-file /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig --ignore-sandbox install ./boot/cabal/Cabal --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs --with-gcc /nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc --with-hc-pkg /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg --prefix /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-profiling --root-cmd /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/run.sh -v2 --dry-run
/nix/store/fczqc1dll2zkvf3j23p0xzhwdkf4ah4d-alex-3.1.7/bin/alex --version
looking for tool c2hs near compiler in
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin
/nix/store/l9fpv0qvbiikiqhjsgdvlcl4zvqw2rfq-cpphs-1.19.3/bin/cpphs --version
/nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc -dumpversion
/nix/store/4q4974dp1kapkgdvrd06x46f1k8rxcgf-ghc-7.10.2/bin/ghc --numeric-version
/nix/store/4q4974dp1kapkgdvrd06x46f1k8rxcgf-ghc-7.10.2/bin/ghc-pkg --version
looking for tool haddock near compiler in
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin
found haddock in
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/haddock-ghcjs
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/haddock-ghcjs --version
/nix/store/bdq70v6vxknywz9f5782dplnkg9z0rf4-happy-1.19.5/bin/happy --version
/nix/store/4q4974dp1kapkgdvrd06x46f1k8rxcgf-ghc-7.10.2/bin/hpc version
looking for tool hsc2hs near compiler in
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin
found hsc2hs in
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/hsc2hs-ghcjs
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/hsc2hs-ghcjs --version
/nix/store/b2g592v15jzsmx5w36fp2k007k19ghrn-hscolour-1.24/bin/HsColour -version
/nix/store/z0zai0b5p2iclywa92fz080f06lf15vl-gnutar-1.28/bin/tar --help
Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Choosing modular solver.
Resolving dependencies...
In order, the following would be installed:
Cabal-1.22.4.0 (new package)
/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghcjs-boot$ [cabal]: /nix/store/p469cjd3fd30yb3bkj9yfxmg4sjkd6w3-cabal-install-1.22.8.0/bin/cabal "--config-file" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig" "--ignore-sandbox" "install" "./boot/cabal/Cabal" "--global" "--ghcjs" "--one-shot" "--avoid-reinstalls" "--builddir" "dist" "--with-compiler" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs" "--with-gcc" "/nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc" "--with-hc-pkg" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg" "--prefix" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0" "--libdir" "$prefix/lib/$compiler" "--libsubdir" "$pkgid" "--enable-documentation" "--haddock-html" "--haddock-hoogle" "--haddock-hyperlink-source" "--enable-shared" "--enable-library-profiling" "--root-cmd" "/nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/run.sh"
/nix/store/p469cjd3fd30yb3bkj9yfxmg4sjkd6w3-cabal-install-1.22.8.0/bin/cabal --config-file /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig --ignore-sandbox install ./boot/cabal/Cabal --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs --with-gcc /nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc --with-hc-pkg /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg --prefix /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-profiling --root-cmd /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/run.sh
Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Resolving dependencies...
Failed to install Cabal-1.22.4.0
cabal: Error: some packages failed to install:
Cabal-1.22.4.0 failed during the configure step. The exception was:
user error (The package 'Cabal' requires Cabal library version -any && >=1.10
but no suitable version is installed.)
ghcjs-boot: error running: /nix/store/p469cjd3fd30yb3bkj9yfxmg4sjkd6w3-cabal-install-1.22.8.0/bin/cabal --config-file /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig --ignore-sandbox install ./boot/cabal/Cabal --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs --with-gcc /nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/bin/cc --with-hc-pkg /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/bin/ghcjs-pkg --prefix /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-profiling --root-cmd /nix/store/lp8mzbcbn0yj533x2yrkkzsgkr6505ik-ghcjs-0.2.0/lib/ghcjs-0.2.0/run.sh
exit status: 1
stderr: Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
cabal: Error: some packages failed to install:
Cabal-1.22.4.0 failed during the configure step. The exception was:
user error (The package 'Cabal' requires Cabal library version -any && >=1.10
but no suitable version is installed.)

builder for ‘/nix/store/1qka3xwc32lpcrls2gqsb2gcz31izsn0-ghcjs-0.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/1qka3xwc32lpcrls2gqsb2gcz31izsn0-ghcjs-0.2.0.drv’ failed on ‘bas.van.dijk@hydra.lumi.guide’
error: build of ‘/nix/store/1qka3xwc32lpcrls2gqsb2gcz31izsn0-ghcjs-0.2.0.drv’ failed
```

I haven't looked into it yet but it seems to be some kind of bootstrapping problem: Cabal needing Cabal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13364

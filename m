From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell cabal multiple versions of same package
Date: Fri, 06 Mar 2020 11:26:41 +0000
Message-ID: <81889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81889
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I think the duplicate package is the same package built with and without haddock. I think I could nuke my nixpkgs (via garbage collection) and rebuild but this seems sub-optimal.
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package mwc-random (mwc-random-0.14.0.0-AjriLjEQxPjF5aYCgaanEp) requires math-functions-0.3.1.0-2JiYKPlX9ZK2rewZbrPkf4
      package random-fu (random-fu-0.2.7.0) requires math-functions-0.3.1.0-3LahGuJ6d5AG4Ncn2BMwZz
      package math-functions (math-functions-0.3.1.0-2JiYKPlX9ZK2rewZbrPkf4) requires vector-th-unbox-0.2.1.6-Jd1qshRizfn8bmNjlX3izi
      package math-functions (math-functions-0.3.1.0-3LahGuJ6d5AG4Ncn2BMwZz) requires vector-th-unbox-0.2.1.6-LZLuOhl72IF7NW8IrRJm9b

...

*** abort because of serious configure-time warning from Cabal
```
**To Reproduce**
I don't know how to reproduce it but I have done so (by accident) both on macos and ubuntu with
```
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: rec {
        mkDerivation = args: hsuper.mkDerivation (args // {
          doCheck = false;
          doHaddock = false;
          jailbreak = true;
        });
      random =
          let newRandomSrc = builtins.fetchGit {
                url = "https://github.com/idontgetoutmuch/random.git";
                rev = "023e812545d2fac849ae64058d64590a63d2fe89";
                ref = "avoid-name-clash";
              };
          in
            super.haskell.lib.dontCheck ((import <nixpkgs> {}).haskellPackages.callCabal2nix "random" newRandomSrc { });
      splitmix = super.haskell.lib.dontCheck (
        super.haskell.lib.doJailbreak (
          hself.callCabal2nix "splitmix" (builtins.fetchGit {
            url = "https://github.com/idontgetoutmuch/splitmix-1.git";
            rev = "1822b43149cd11ef4e5a0c1b2099b454cb0e6790";
            ref = "master";
          }) { }));
      };
    };
  };

  nixpkgs = import <nixpkgs> { overlays = [ myHaskellPackageOverlay ]; };

in

  nixpkgs.buildEnv {
      name = "minimal";
      paths = [ nixpkgs.myHaskellPackages.random-fu ];
    }
```
and
```
nix-build --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz minimal.nix
```
**Expected behavior**
It should build.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
```
bash-3.2$ nix-store --query --tree $(nix-instantiate -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz minimal.nix) | grep math-functions
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
|   +---/nix/store/jnwixq4cv8pssh0hhcl09l90i6fw9jwm-math-functions-0.3.1.0.drv
|   |   +---/nix/store/7vxspwmya21w0x703waqa3n7znhslfzy-math-functions-0.3.1.0.tar.gz.drv
|   |   |   +---/nix/store/jnwixq4cv8pssh0hhcl09l90i6fw9jwm-math-functions-0.3.1.0.drv [...]
|   |   |   |   |   |   |   |   |   |   +---/nix/store/3068lsqmmk8k1iygy8ggmk4kykajyb27-math-functions-0.3.1.0.drv
|   |   |   |   |   |   |   |   |   |   |   +---/nix/store/7vxspwmya21w0x703waqa3n7znhslfzy-math-functions-0.3.1.0.tar.gz.drv [...]
```
```
bash-3.2$ nix-diff /nix/store/jnwixq4cv8pssh0hhcl09l90i6fw9jwm-math-functions-0.3.1.0.drv /nix/store/3068lsqmmk8k1iygy8ggmk4kykajyb27-math-functions-0.3.1.0.drv
- /nix/store/jnwixq4cv8pssh0hhcl09l90i6fw9jwm-math-functions-0.3.1.0.drv:{out}
+ /nix/store/3068lsqmmk8k1iygy8ggmk4kykajyb27-math-functions-0.3.1.0.drv:{out}
• The set of outputs do not match:
    + {doc}
• The set of input names do not match:
    - jailbreak-cabal-1.3.5
• The input named `data-default-class-0.1.2.0` differs
  - /nix/store/b2zscjc6bdj0wamh6byj892kbhc8cfla-data-default-class-0.1.2.0.drv:{out}
  + /nix/store/zd4qdpsqkyx0zpb1lvvsnbb4ilyfazp5-data-default-class-0.1.2.0.drv:{out}
  • The set of outputs do not match:
      + {doc}
  • The set of input names do not match:
      - jailbreak-cabal-1.3.5
  • The environments do not match:
      + doc=/nix/store/dhxic4rhfn6pvr4pjhb07viqrh15cq91-data-default-class-0.1.2.0-doc
      doCheck=1
      haddockPhase=''
          runHook preHaddock
          ./Setup haddock --html \
            --hoogle \
            --hyperlink-source \
            
          
          runHook postHaddock
          
      ''
      installPhase=''
          runHook preInstall
          
          ./Setup copy
          local packageConfDir="$out/lib/ghc-8.6.5/package.conf.d"
          local packageConfFile="$packageConfDir/data-default-class-0.1.2.0.conf"
          mkdir -p "$packageConfDir"
          ./Setup register --gen-pkg-config=$packageConfFile
          if [ -d "$packageConfFile" ]; then
            mv "$packageConfFile/"* "$packageConfDir"
            rmdir "$packageConfFile"
          fi
          for packageConfFile in "$packageConfDir/"*; do
            local pkgId=$( /nix/store/z61h8577csqgdx0zqrkzby8z8799ir95-gnused-4.7/bin/sed -n -e ':a' -e '/^id:$/N; s/id:\n[ ]*\([^\n]*\).*$/\1/p; s/id:[ ]*\([^\n]*\)$/\1/p; ta' $packageConfFile )
            mv $packageConfFile $packageConfDir/$pkgId.conf
          done
          
          # delete confdir if there are no libraries
          find $packageConfDir -maxdepth 0 -empty -delete;
          
          
          
          
          
          for x in $doc/share/doc/data-default-class-0.1.2.0"/html/src/"*.html; do
            remove-references-to -t $out $x
          done
          mkdir -p $doc
          
          
          
          runHook postInstall
          
      ''
      outputs=out doc
      postPatch=''
          echo "Run jailbreak-cabal to lift version restrictions on build inputs."
          /nix/store/yf2bki3dp2494lpjjfn8gxzavdfhbkv5-jailbreak-cabal-1.3.5/bin/jailbreak-cabal data-default-class.cabal
          
      ''
      setupCompilerEnvironmentPhase=''
          NIX_BUILD_CORES=$(( NIX_BUILD_CORES < 4 ? NIX_BUILD_CORES : 4 ))
          runHook preSetupCompilerEnvironment
          
          echo "Build with /nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5."
          export PATH=/nix/store/y2409q782xajbgyr46swpc5lwdxw9w5g-hscolour-1.24.4/bin:$PATH
          
          setupPackageConfDir="$TMPDIR/setup-package.conf.d"
          mkdir -p $setupPackageConfDir
          packageConfDir="$TMPDIR/package.conf.d"
          mkdir -p $packageConfDir
          
          setupCompileFlags="-package-db=$setupPackageConfDir -j$NIX_BUILD_CORES -threaded"
          configureFlags="--verbose --prefix=$out --libdir=\$prefix/lib/\$compiler --libsubdir=\$abi/\$libname  --docdir=$doc/share/doc/data-default-class-0.1.2.0 --with-gcc=$CC --package-db=$packageConfDir   --ghc-option=-j$NIX_BUILD_CORES  --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disenable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci $configureFlags"
          for p in "${pkgsBuildBuild[@]}" "${pkgsBuildHost[@]}" "${pkgsBuildTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d "$p/lib/ghc-8.6.5/package.conf.d" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ]; then
            cp -f "$p/lib/ghc-8.6.5/package.conf.d/"*.conf $setupPackageConfDir/
            continue
          fi
          
          done
          ghc-pkg --package-db="$setupPackageConfDir" recache
          for p in "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d "$p/lib/ghc-8.6.5/package.conf.d" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ]; then
            cp -f "$p/lib/ghc-8.6.5/package.conf.d/"*.conf $packageConfDir/
            continue
          fi
          
            if [ -d "$p/include" ]; then
              configureFlags+=" --extra-include-dirs=$p/include"
            fi
            if [ -d "$p/lib" ]; then
              configureFlags+=" --extra-lib-dirs=$p/lib"
            fi
          if [[ -d "$p/Library/Frameworks" ]]; then
            configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
          fi
          done
          # Work around a limit in the macOS Sierra linker on the number of paths
          # referenced by any one dynamic library:
          #
          # Create a local directory with symlinks of the *.dylib (macOS shared
          # libraries) from all the dependencies.
          local dynamicLinksDir="$out/lib/links"
          mkdir -p $dynamicLinksDir
          for d in $(grep dynamic-library-dirs "$packageConfDir/"*|awk '{print $2}'|sort -u); do
            ln -s "$d/"*.dylib $dynamicLinksDir
          done
          # Edit the local package DB to reference the links directory.
          for f in "$packageConfDir/"*.conf; do
            sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
          done
          ghc-pkg --package-db="$packageConfDir" recache
          
          runHook postSetupCompilerEnvironment
          
      ''
• The input named `primitive-0.6.4.0` differs
  - /nix/store/66lksrw83i122qyia1rrs28s125ggm7s-primitive-0.6.4.0.drv:{out}
  + /nix/store/7xr5piafpi1m5p2gq72dnr0d9cddyp6m-primitive-0.6.4.0.drv:{out}
  • The set of outputs do not match:
      + {doc}
  • The set of input names do not match:
      - jailbreak-cabal-1.3.5
  • The environments do not match:
      + doc=/nix/store/lnllpmyjfz4mr4a2kyn9i590whnh3q0l-primitive-0.6.4.0-doc
      doCheck=1
      haddockPhase=''
          runHook preHaddock
          ./Setup haddock --html \
            --hoogle \
            --hyperlink-source \
            
          
          runHook postHaddock
          
      ''
      installPhase=''
          runHook preInstall
          
          ./Setup copy
          local packageConfDir="$out/lib/ghc-8.6.5/package.conf.d"
          local packageConfFile="$packageConfDir/primitive-0.6.4.0.conf"
          mkdir -p "$packageConfDir"
          ./Setup register --gen-pkg-config=$packageConfFile
          if [ -d "$packageConfFile" ]; then
            mv "$packageConfFile/"* "$packageConfDir"
            rmdir "$packageConfFile"
          fi
          for packageConfFile in "$packageConfDir/"*; do
            local pkgId=$( /nix/store/z61h8577csqgdx0zqrkzby8z8799ir95-gnused-4.7/bin/sed -n -e ':a' -e '/^id:$/N; s/id:\n[ ]*\([^\n]*\).*$/\1/p; s/id:[ ]*\([^\n]*\)$/\1/p; ta' $packageConfFile )
            mv $packageConfFile $packageConfDir/$pkgId.conf
          done
          
          # delete confdir if there are no libraries
          find $packageConfDir -maxdepth 0 -empty -delete;
          
          
          
          
          
          for x in $doc/share/doc/primitive-0.6.4.0"/html/src/"*.html; do
            remove-references-to -t $out $x
          done
          mkdir -p $doc
          
          
          
          runHook postInstall
          
      ''
      outputs=out doc
      postPatch=''
          echo "Run jailbreak-cabal to lift version restrictions on build inputs."
          /nix/store/yf2bki3dp2494lpjjfn8gxzavdfhbkv5-jailbreak-cabal-1.3.5/bin/jailbreak-cabal primitive.cabal
          
      ''
      setupCompilerEnvironmentPhase=''
          NIX_BUILD_CORES=$(( NIX_BUILD_CORES < 4 ? NIX_BUILD_CORES : 4 ))
          runHook preSetupCompilerEnvironment
          
          echo "Build with /nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5."
          export PATH=/nix/store/y2409q782xajbgyr46swpc5lwdxw9w5g-hscolour-1.24.4/bin:$PATH
          
          setupPackageConfDir="$TMPDIR/setup-package.conf.d"
          mkdir -p $setupPackageConfDir
          packageConfDir="$TMPDIR/package.conf.d"
          mkdir -p $packageConfDir
          
          setupCompileFlags="-package-db=$setupPackageConfDir -j$NIX_BUILD_CORES -threaded"
          configureFlags="--verbose --prefix=$out --libdir=\$prefix/lib/\$compiler --libsubdir=\$abi/\$libname  --docdir=$doc/share/doc/primitive-0.6.4.0 --with-gcc=$CC --package-db=$packageConfDir   --ghc-option=-j$NIX_BUILD_CORES  --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disenable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci $configureFlags"
          for p in "${pkgsBuildBuild[@]}" "${pkgsBuildHost[@]}" "${pkgsBuildTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d "$p/lib/ghc-8.6.5/package.conf.d" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ]; then
            cp -f "$p/lib/ghc-8.6.5/package.conf.d/"*.conf $setupPackageConfDir/
            continue
          fi
          
          done
          ghc-pkg --package-db="$setupPackageConfDir" recache
          for p in "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d "$p/lib/ghc-8.6.5/package.conf.d" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ] && [ "$p" != "/nix/store/gv5hab81m0xjh9jhafym2spm50202y3m-ghc-8.6.5" ]; then
            cp -f "$p/lib/ghc-8.6.5/package.conf.d/"*.conf $packageConfDir/
            continue
          fi
          
            if [ -d "$p/include" ]; then
              configureFlags+=" --extra-include-dirs=$p/include"
            fi
            if [ -d "$p/lib" ]; then
              configureFlags+=" --extra-lib-dirs=$p/lib"
            fi
          if [[ -d "$p/Library/Frameworks" ]]; then
            configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
          fi
          done
          # Work around a limit in the macOS Sierra linker on the number of paths
          # referenced by any one dynamic library:
          #
          # Create a local directory with symlinks of the *.dylib (macOS shared
          # libraries) from all the dependencies.
          local dynamicLinksDir="$out/lib/links"
          mkdir -p $dynamicLinksDir
          for d in $(grep dynamic-library-dirs "$packageConfDir/"*|awk '{print $2}'|sort -u); do
            ln -s "$d/"*.dylib $dynamicLinksDir
          done
          # Edit the local package DB to reference the links directory.
          for f in "$packageConfDir/"*.conf; do
            sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
          done
          ghc-pkg --package-db="$packageConfDir" recache
          
          runHook postSetupCompilerEnvironment
          
      ''
• The input named `vector-0.12.0.3` differs
  - /nix/store/318bfkh6nh4hshi08bg2gbsrld8qibh5-vector-0.12.0.3.drv:{out}
  + /nix/store/p9yxss32r6fzsjjqhb9d82s1wznhz9d5-vector-0.12.0.3.drv:{out}
  • The set of outputs do not match:
      + {doc}
  • The set of input names do not match:
      - jailbreak-cabal-1.3.5
  • The input named `primitive-0.6.4.0` differs
    • These two derivations have already been compared
• The input named `vector-th-unbox-0.2.1.6` differs
  - /nix/store/z66md7s9wkicb81mm57yz93nkzrayi61-vector-th-unbox-0.2.1.6.drv:{out}
  + /nix/store/a6knicq1kgdcgz8vrghk1slnmxpyl7h4-vector-th-unbox-0.2.1.6.drv:{out}
  • The set of outputs do not match:
      + {doc}
  • The set of input names do not match:
      - jailbreak-cabal-1.3.5
      + data-default-0.7.1.1
  • The input named `vector-0.12.0.3` differs
    • These two derivations have already been compared
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
bash-3.2$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/0a5ain09jn5pryrfmh5569b0h9681h48-DarwinTools-1
  /nix/store/l55dyq0dy5skg44cwq1lwzvbdymss1g1-nix-info
copying path '/nix/store/0a5ain09jn5pryrfmh5569b0h9681h48-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/l55dyq0dy5skg44cwq1lwzvbdymss1g1-nix-info' from 'https://cache.nixos.org'...
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
 - system: `0`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixpkgs-19.03pre154023.89b618771ad"`
 - channels(dom): `"nixpkgs-19.09pre185562.00ef72610c8"`
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81889

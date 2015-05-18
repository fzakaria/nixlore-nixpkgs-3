From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs fails to build on master
Date: Mon, 18 May 2015 00:30:31 +0000
Message-ID: <7881.c102877154@nixpkgs.nixlore.dev>
In-Reply-To: <7881@nixpkgs.nixlore.dev>
References: <7881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7881#issuecomment-102877154
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular issue has been addressed in 13e48c8cc9ff9f8bd894cbebc015872071cc6c66, though that just sets it up to fail later because (as far as I can tell), the aeson embedded in ghcjs-boot doesn't like the updated attoparsec?

> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/ghcjs-boot$ [cabal]: /nix/store/w746zfi9rc2qbz7fdjs7xh5vqxshknd3-cabal-install-1.22.4.0/bin/cabal "--config-file" "/nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/cabalBootConfig" "install" "./boot/async" "./boot/aeson" "./boot/attoparsec" "./boot/case-insensitive" "./boot/dlist" "./boot/extensible-exceptions" "./boot/hashable" "./boot/mtl" "./boot/old-time" "./boot/parallel" "./boot/scientific" "./boot/stm" "./boot/syb" "./boot/text" "./boot/unordered-containers" "./boot/vector" "./ghcjs/ghcjs-base" "--global" "--ghcjs" "--one-shot" "--avoid-reinstalls" "--builddir" "dist" "--with-compiler" "/nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs" "--with-gcc" "/nix/store/aslzqiz055b7mcppiyiq548nihzvidy2-gcc-wrapper-4.8.4/bin/cc" "--with-hc-pkg" "/nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs-pkg" "--prefix" "/nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0" "--libdir" "$prefix/lib/$compiler" "--libsubdir" "$pkgid" "--enable-documentation" "--haddock-html" "--haddock-hyperlink-source" "--enable-library-profiling" "--root-cmd" "/nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/run.sh" "-v2" "--dry-run"
> /nix/store/w746zfi9rc2qbz7fdjs7xh5vqxshknd3-cabal-install-1.22.4.0/bin/cabal --config-file /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/cabalBootConfig install ./boot/async ./boot/aeson ./boot/attoparsec ./boot/case-insensitive ./boot/dlist ./boot/extensible-exceptions ./boot/hashable ./boot/mtl ./boot/old-time ./boot/parallel ./boot/scientific ./boot/stm ./boot/syb ./boot/text ./boot/unordered-containers ./boot/vector ./ghcjs/ghcjs-base --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs --with-gcc /nix/store/aslzqiz055b7mcppiyiq548nihzvidy2-gcc-wrapper-4.8.4/bin/cc --with-hc-pkg /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs-pkg --prefix /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hyperlink-source --enable-library-profiling --root-cmd /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/run.sh -v2 --dry-run
> /nix/store/gw2j0acvkyzv0di2zbyx1yigrb49mhj0-alex-3.1.4/bin/alex --version
> looking for tool c2hs near compiler in
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin
> /nix/store/jvfb0yznafw2s4fr9910jyx9fi821475-haskell-cpphs-1.19/bin/cpphs --version
> /nix/store/aslzqiz055b7mcppiyiq548nihzvidy2-gcc-wrapper-4.8.4/bin/cc -dumpversion
> /nix/store/cgddwzz9hkdgprvbymphv8yprc66zxk7-ghc-7.10.1/bin/ghc --numeric-version
> /nix/store/cgddwzz9hkdgprvbymphv8yprc66zxk7-ghc-7.10.1/bin/ghc-pkg --version
> looking for tool haddock near compiler in
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin
> found haddock in
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/haddock-ghcjs
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/haddock-ghcjs --version
> /nix/store/w9vf6ankhjjxarssawnirkpzc3xwygiy-happy-1.19.5/bin/happy --version
> /nix/store/cgddwzz9hkdgprvbymphv8yprc66zxk7-ghc-7.10.1/bin/hpc version
> looking for tool hsc2hs near compiler in
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin
> found hsc2hs in
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/hsc2hs-ghcjs
> /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/hsc2hs-ghcjs --version
> /nix/store/0yx22y4cl7z7ng0kcjlmghyaxm9wd4hq-hscolour-1.23/bin/HsColour -version
> /nix/store/fd99fvl3paah5cnf825izxpafm3c2xpr-gnutar-1.28/bin/tar --help
> Warning: No remote package servers have been specified. Usually you would have
> one specified in the config file.
> Choosing modular solver.
> Resolving dependencies...
> cabal: Could not resolve dependencies:
> trying: aeson-0.8.1.0 (user goal)
> next goal: attoparsec (user goal)
> rejecting: attoparsec-0.12.1.3 (conflict: aeson => attoparsec>=0.13.0.0)
> Dependency tree exhaustively searched.
> ghcjs-boot: error running: /nix/store/w746zfi9rc2qbz7fdjs7xh5vqxshknd3-cabal-install-1.22.4.0/bin/cabal --config-file /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/cabalBootConfig install ./boot/async ./boot/aeson ./boot/attoparsec ./boot/case-insensitive ./boot/dlist ./boot/extensible-exceptions ./boot/hashable ./boot/mtl ./boot/old-time ./boot/parallel ./boot/scientific ./boot/stm ./boot/syb ./boot/text ./boot/unordered-containers ./boot/vector ./ghcjs/ghcjs-base --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs --with-gcc /nix/store/aslzqiz055b7mcppiyiq548nihzvidy2-gcc-wrapper-4.8.4/bin/cc --with-hc-pkg /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/bin/ghcjs-pkg --prefix /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hyperlink-source --enable-library-profiling --root-cmd /nix/store/wpm9j9k9hi10nqhswwi32nsjxl512rh5-ghcjs-0.1.0/lib/ghcjs-0.1.0/run.sh -v2 --dry-run
> exit status: 1
> stderr: Warning: No remote package servers have been specified. Usually you would have
> one specified in the config file.
> cabal: Could not resolve dependencies:
> trying: aeson-0.8.1.0 (user goal)
> next goal: attoparsec (user goal)
> rejecting: attoparsec-0.12.1.3 (conflict: aeson => attoparsec>=0.13.0.0)
> Dependency tree exhaustively searched.
> 
> builder for ‘/nix/store/n2pg2ljjknv5s2cg8far9c5ijdgrrabk-ghcjs-0.1.0.drv’ failed with exit code 1
> error: build of ‘/nix/store/n2pg2ljjknv5s2cg8far9c5ijdgrrabk-ghcjs-0.1.0.drv’ failed

From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjsHEAD is broken since the Cabal 2.0 update
Date: Tue, 08 Aug 2017 09:53:13 +0000
Message-ID: <28037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28037
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build `ghcjsHEAD` from the master branch at commit a082215df55c1937fb5b0b7c91388702245f66a5, it fails since apparently the modular solver no longer exists. I suspect that the right solution here is to build `ghcjsHEAD` using `Cabal-1.24` but my nix-foo is not strong enough (yet) to fix this myself. 
Below is the interesting part of the build log, you can find the full log at https://gist.github.com/cocreature/fd33d6e61ec5bf72c7ed3d50aeef2be6
```
installing stage 0
/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-boot/boot/ghc-prim$ rm_rf dist
/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-boot$ [cabal]: /nix/store/b0wwp7yhb1p18wx8s6azypkjqhgx3jr3-cabal-install-2.0.0.0/bin/cabal "--config-file" "/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/cabalBootConfig" "--ignore-sandbox" "install" "./boot/ghc-prim" "--solver=topdown" "--configure-option=--with-gmp-includes=/nix/store/ycz8a56p4wiaww50glf02w4xrnql1g90-gmp-6.1.2-dev/include" "--configure-option=--with-gmp-libraries=  /nix/store/wbz49sy386y9d60hb8rawhgrjp0f93dm-gmp-6.1.2/lib" "--global" "--ghcjs" "--one-shot" "--avoid-reinstalls" "--builddir" "dist" "--with-compiler" "/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs" "--with-gcc" "/nix/store/7xgscl42nr1ysakbnn07xihsz0a8i4zl-gcc-wrapper-5.4.0/bin/cc" "--with-hc-pkg" "/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs-pkg" "--prefix" "/nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323" "--libdir" "$prefix/lib/$compiler" "--libsubdir" "$pkgid" "--enable-documentation" "--haddock-html" "--haddock-hoogle" "--haddock-hyperlink-source" "--enable-shared" "--enable-library-profiling" "-v2" "--dry-run"
/nix/store/b0wwp7yhb1p18wx8s6azypkjqhgx3jr3-cabal-install-2.0.0.0/bin/cabal --config-file /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/cabalBootConfig --ignore-sandbox install ./boot/ghc-prim --solver=topdown --configure-option=--with-gmp-includes=/nix/store/ycz8a56p4wiaww50glf02w4xrnql1g90-gmp-6.1.2-dev/include '--configure-option=--with-gmp-libraries=  /nix/store/wbz49sy386y9d60hb8rawhgrjp0f93dm-gmp-6.1.2/lib' --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs --with-gcc /nix/store/7xgscl42nr1ysakbnn07xihsz0a8i4zl-gcc-wrapper-5.4.0/bin/cc --with-hc-pkg /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs-pkg --prefix /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-profiling -v2 --dry-run
solver must be one of: modular
CallStack (from HasCallStack):
  error, called at ./Distribution/ReadE.hs:46:24 in Cabal-2.0.0.2-1HTE9d8rwAi7gJIdEHeKh7:Distribution.ReadE
ghcjs-boot: error running: /nix/store/b0wwp7yhb1p18wx8s6azypkjqhgx3jr3-cabal-install-2.0.0.0/bin/cabal --config-file /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/cabalBootConfig --ignore-sandbox install ./boot/ghc-prim --solver=topdown --configure-option=--with-gmp-includes=/nix/store/ycz8a56p4wiaww50glf02w4xrnql1g90-gmp-6.1.2-dev/include '--configure-option=--with-gmp-libraries=  /nix/store/wbz49sy386y9d60hb8rawhgrjp0f93dm-gmp-6.1.2/lib' --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --with-compiler /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs --with-gcc /nix/store/7xgscl42nr1ysakbnn07xihsz0a8i4zl-gcc-wrapper-5.4.0/bin/cc --with-hc-pkg /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323/bin/ghcjs-pkg --prefix /nix/store/y01ashv6442wlz4p9vgvrsggliyknqkz-ghcjs-0.2.020170323 --libdir $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-profiling -v2 --dry-run
exit status: 1
stderr: solver must be one of: modular
CallStack (from HasCallStack):
  error, called at ./Distribution/ReadE.hs:46:24 in Cabal-2.0.0.2-1HTE9d8rwAi7gJIdEHeKh7:Distribution.ReadE

builder for ‘/nix/store/3pizpwd9zrszk1wwh8abpbxn57li1rjd-ghcjs-0.2.020170323.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28037

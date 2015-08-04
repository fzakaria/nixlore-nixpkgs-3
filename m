From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 with packages (cabal-install, cabal2nix, ghc-mod) on osx
Date: Tue, 04 Aug 2015 10:20:50 +0000
Message-ID: <9004.c127557799@nixpkgs.nixlore.dev>
In-Reply-To: <9004@nixpkgs.nixlore.dev>
References: <9004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9004#issuecomment-127557799
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codedmart I have the same pb..
```
building path(s) ‘/nix/store/f5z5ihvgmbqd9z5hjy6pwdsd2cc0mm4d-haskell-JuicyPixels-3.2.5.2’
setupCompilerEnvironmentPhase
Build with /nix/store/lab259kib5a9hfimxy3284imyhiw5z50-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/8ibpzxg8583ilrxq9m8vfs91fb74l0g6-JuicyPixels-3.2.5.2.tar.gz
source root is JuicyPixels-3.2.5.2
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/g7/rkzqym9j0w1dpq97clqgmxpw0000gn/T/nix-build-haskell-JuicyPixels-3.2.5.2.drv-0/package.conf.d -j4
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/g7/rkzqym9j0w1dpq97clqgmxpw0000gn/T/nix-build-haskell-JuicyPixels-3.2.5.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/f5z5ihvgmbqd9z5hjy6pwdsd2cc0mm4d-haskell-JuicyPixels-3.2.5.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/g7/rkzqym9j0w1dpq97clqgmxpw0000gn/T/nix-build-haskell-JuicyPixels-3.2.5.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring JuicyPixels-3.2.5.2...
Flags chosen: mmap=False
Dependency base >=4.5 && <5: using base-4.7.0.2
Dependency binary >=0.5 && <0.8: using binary-0.7.1.0
Dependency bytestring >=0.9 && <0.11: using bytestring-0.10.4.0
Dependency containers >=0.4.2 && <0.6: using containers-0.5.5.1
Dependency deepseq >=1.1 && <1.5: using deepseq-1.3.0.2
Dependency mtl >=1.1 && <2.3: using mtl-2.1.3.1
Dependency primitive >=0.4 && <0.7: using primitive-0.6
Dependency transformers >=0.2: using transformers-0.3.0.0
Dependency vector >=0.9 && <0.11: using vector-0.10.12.3
Dependency zlib >=0.5.3.1 && <0.7: using zlib-0.6.1.1
Setup: The following installed packages are broken because other packages they
depend on are missing. These broken packages must be rebuilt before they can
be used.
package mtl-2.1.3.1 is broken due to missing package
base-4.7.0.2-99f2b20e2491b27225d4c673401d826f
builder for ‘/nix/store/2yx36f64an5hzl4pv6gj4bjfjz52jpmq-haskell-JuicyPixels-3.2.5.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/di5l6wzf2cpjadylgd942k9fjx0c193g-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/di5l6wzf2cpjadylgd942k9fjx0c193g-ghc-7.8.4.drv’ failed
```
which is odd as I have base installed
```
$ ghc-pkg list -v G base                                                                                                                                                                                                                                 not sandboxed
Timestamp 1970-01-01 00:00:01 UTC for /nix/store/p3kx0icpph7lh2zjz91sdwxqaknl1yx8-ghc-7.8.4/lib/ghc-7.8.4/package.conf.d/package.cache
Timestamp 1970-01-01 00:00:01 UTC for /nix/store/p3kx0icpph7lh2zjz91sdwxqaknl1yx8-ghc-7.8.4/lib/ghc-7.8.4/package.conf.d (same as cache)
    base-4.7.0.2 (base-4.7.0.2-99f2b20e2491b27225d4c673401d826f)
```

From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Switch the default Haskell package set to GHC 7.10.1.
Date: Fri, 17 Apr 2015 21:43:05 +0000
Message-ID: <7037.c94081174@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037#issuecomment-94081174
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: I've fixed/workarounded some things to prepare for this PR applied. There is also a strange issue -- I can't build `ghc784.transformers-compat` from your tree:

```
 nixpkgs git:(haskell-updates-ghc7101) ✗ nix-build -A haskell-ng.packages.ghc784.transformers-compat ~/nixpkgs
these derivations will be built:
  /nix/store/lcfvxq9q79g34slfd91jg0mywjhckkvy-haskell-transformers-compat-0.4.0.4.drv
building path(s) ‘/nix/store/1rfg2gadxvhwzwl8xsvdxsiwz2pn31ff-haskell-transformers-compat-0.4.0.4’
setupCompilerEnvironmentPhase
Build with /nix/store/rnxk1a1bz4rgy1rw4973blbfp9f0ic89-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/hxwh9akki7spiccyya7m5fsxv5bz416d-transformers-compat-0.4.0.4.tar.gz
source root is transformers-compat-0.4.0.4
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-transformers-compat-0.4.0.4.drv-0/package.conf.d -j4
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-haskell-transformers-compat-0.4.0.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/1rfg2gadxvhwzwl8xsvdxsiwz2pn31ff-haskell-transformers-compat-0.4.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-transformers-compat-0.4.0.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/1rfg2gadxvhwzwl8xsvdxsiwz2pn31ff-haskell-transformers-compat-0.4.0.4/lib/ghc-7.8.4/transformers-compat-0.4.0.4 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests -fthree
Configuring transformers-compat-0.4.0.4...
Setup: At least the following dependencies are missing:
mtl ==2.1.*
builder for ‘/nix/store/lcfvxq9q79g34slfd91jg0mywjhckkvy-haskell-transformers-compat-0.4.0.4.drv’ failed with exit code 1
error: build of ‘/nix/store/lcfvxq9q79g34slfd91jg0mywjhckkvy-haskell-transformers-compat-0.4.0.4.drv’ failed
```

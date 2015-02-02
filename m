From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod --help doesn't work
Date: Mon, 02 Feb 2015 21:55:42 +0000
Message-ID: <6104.c72546439@nixpkgs.nixlore.dev>
In-Reply-To: <6104@nixpkgs.nixlore.dev>
References: <6104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6104#issuecomment-72546439
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my nix (unstable channel) but I don't seem to be able to install ghc-mod:

```
miguel@miguel-MacBookPro:~$ nix-env -iA nixpkgs.haskellPackages.ghcMod
installing ‘haskell-ghc-mod-ghc7.8.4-5.2.1.2-shared’
these derivations will be built:
  /nix/store/5b7n2n7r22cqhj6sgkmhsy20hpxzif5q-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared.drv
  /nix/store/2a1ryjb1gyfxlpvczr9aagjffp5q9pn7-haskell-ghc-mod-ghc7.8.4-5.2.1.2-shared.drv
building path(s) ‘/nix/store/pzcdchqqapca72a5xqpcm6a8mgabnn0j-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared’
building /nix/store/pzcdchqqapca72a5xqpcm6a8mgabnn0j-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared
unpacking sources
unpacking source archive /nix/store/38ykadyl1plci53pydcd5ahw35h49p99-monad-journal-0.5.0.1.tar.gz
source root is monad-journal-0.5.0.1
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared.drv-0/Main.o )
Linking Setup ...
configure flags: --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests  --with-gcc=cc --ghc-option=-optl=-Wl,-rpath=/nix/store/pzcdchqqapca72a5xqpcm6a8mgabnn0j-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared/lib/ghc-7.8.4/monad-journal-0.5.0.1
Configuring monad-journal-0.5.0.1...
Setup: At least the following dependencies are missing:
monad-control ==0.3.*
builder for ‘/nix/store/5b7n2n7r22cqhj6sgkmhsy20hpxzif5q-haskell-monad-journal-ghc7.8.4-0.5.0.1-shared.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2a1ryjb1gyfxlpvczr9aagjffp5q9pn7-haskell-ghc-mod-ghc7.8.4-5.2.1.2-shared.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2a1ryjb1gyfxlpvczr9aagjffp5q9pn7-haskell-ghc-mod-ghc7.8.4-5.2.1.2-shared.drv’ failed
```

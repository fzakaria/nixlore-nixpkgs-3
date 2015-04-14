From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: Fails to link dynamic internal library for executable (nixos-unstable)
Date: Tue, 14 Apr 2015 15:17:04 +0000
Message-ID: <7379.c92901008@nixpkgs.nixlore.dev>
In-Reply-To: <7379@nixpkgs.nixlore.dev>
References: <7379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7379#issuecomment-92901008
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is configured with the following flags:

> configureFlags: --verbose --prefix=/nix/store/vk92dp2isj7fbkgm6wwjqd7mqh24mhqh-haskell-dynexecpoc-0.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-dynexecpoc-0.0.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/vk92dp2isj7fbkgm6wwjqd7mqh24mhqh-haskell-dynexecpoc-0.0.1/lib/ghc-7.8.4/dynexecpoc-0.0.1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests

The import bit here is `--ghc-option=-optl=-Wl,-rpath=/nix/store/vk92dp2isj7fbkgm6wwjqd7mqh24mhqh-haskell-dynexecpoc-0.0.1/lib/ghc-7.8.4/dynexecpoc-0.0.1`. Normally, this flag would ensure that the generated executable has a hard-coded rpath to its own library. In this particular build, however, the mechanism doesn't work because that directory does not exist. Note that the path contains the package's version number. Now, `default.nix` says it's building version 0.0.1, but the Cabal file says it's building version 0.1.0. As a result, ghc will put the library to an unexpected place, breaking the Nix build.

If you make sure the version numbers in `default.nix` and `src/dynexecpoc.cabal` match, then the build will succeed.

From: "kamilc" <kamilc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking problem when trying to install blas-hs Haskell package
Date: Tue, 03 Jul 2018 09:06:13 +0000
Message-ID: <42780.c402067008@nixpkgs.nixlore.dev>
In-Reply-To: <42780@nixpkgs.nixlore.dev>
References: <42780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42780#issuecomment-402067008
X-GitHub-Login: kamilc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I noticed that the `libblas.so` doesn't export the `cblas_*` symbols:

```bash
$ nm -g /nix/store/6j28cb5b114fxj7x7wpwv8mdbiqxq1fj-blas-3.8.0/lib/libblas.so | grep cblas

$
```

When I do `cabal install blas-hs -fopenblas` instead (in an environment with `openblas` pulled in and the `LD_LIBRARY_PATH` including the `${openblas}/lib`) - it compiles and installs just fine.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Fri, 09 Jan 2015 13:12:39 +0000
Message-ID: <5649.c69332295@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-69332295
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`transformers` is a core package of GHC, and other GHC core packages are linked to it. This means that you cannot compile any non-trivial binary with a version of transformers other than the one shipped with GHC, because if you do, you end up pulling in two distinct versions of transformers into the same binary. The `ghc` refers to practically every other core package, for example, and almost all test suites need that library these days to run `doctest` and the like.

Note that this is not a Nix-specific issue. You'll have the exact same problem if you're compiling with `cabal-install`. Everyone has that problem, and the people who publish packages that require mtl 2.2.x these days publish software that no released Haskell compiler can reliably compile (until 7.10.x)  comes out.

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix package sets based on integer-simple
Date: Wed, 11 Jul 2018 16:40:01 +0000
Message-ID: <43367.c404234911@nixpkgs.nixlore.dev>
In-Reply-To: <43367@nixpkgs.nixlore.dev>
References: <43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43367#issuecomment-404234911
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know-- FWIW the compilers build successfully, and `ghc-pkg list|grep integer` shows they have `integer-simple` (and not `integer-gmp`) but for whatever reason this is not the case when building the packages themselves (nix-shell'ing into such an environment and running same `ghc-pkg` command shows `integer-gmp` now instead of `integer-simple`).

As I'm writing that, I realize i didn't check where `ghc-pkg` came from in the shell env, will check...

Yep! The normal (`integer-gmp`) GHC is what's on PATH (and in `depsBuildBuild`) before this change, after it's the `integer-simple` GHC.

Not sure if that helps? :)

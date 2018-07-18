From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 18 Jul 2018 01:47:02 +0000
Message-ID: <41340.c405782328@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405782328
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so this issue has got me again now.

My cabal fix for https://github.com/haskell/cabal/pull/5356 isn't enough. With a larger project, I now see that

* the `ghc` invocation by cabal is deduped fine
* the `cc` invocation by ghc is deduped fine
* the `gcc` invocation by cc contains all `-L` flags duplicated 10x
  * this is the sum of `NIX_LDFLAGS` duplicates (4x) and `NIX_BUILD_LDFLAGS` (6x)
* the `collect` invocation by gcc also and that one crashes with `E2BIG`

This is on commit 2c07921cff84dfb0b9e0f6c2d10ee2bfee6a85ac and when I build with `musl` (but I think that is unrelated) for https://github.com/nh2/static-haskell-nix/ with nix on Ubuntu 16.04.

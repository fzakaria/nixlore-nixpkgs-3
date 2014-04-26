From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't include the haskell version in haskell packages that are libraries and executables
Date: Sat, 26 Apr 2014 05:00:21 +0000
Message-ID: <2400.c41460122@nixpkgs.nixlore.dev>
In-Reply-To: <2400@nixpkgs.nixlore.dev>
References: <2400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2400#issuecomment-41460122
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. This would be nice for things like Idris, Cryptol and XMonad, which are all Haskell programs but can't be easily installed by name without the `haskell-` prefix and version suffix, which is highly annoying for users IMO.

This is actually the reason for e146a02d14cf1f - it's easier to tell users `nix-env -iA nixpkgs.cryptol2` than `nix-env -i haskell-cryptol-ghc7.6.3` or whatnot, and much easier to remember without having to care about GHC versions, etc.

But `nix-env -i cryptol` would be the best and most preferable - and what I would expect to work, honestly - the fact these are Haskell programs is just a complete coincidence, not why I'm using them.

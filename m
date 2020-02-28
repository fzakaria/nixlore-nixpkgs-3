From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Fri, 28 Feb 2020 15:56:43 +0000
Message-ID: <81125.c592575874@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-592575874
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel too that it's weird to have cabal2nix-unwrapped living at the top-level, but I dont really know where else to put it (apart from inlining it both in cabal2nix and in haskellSrc2nix, which doesn't sound great)

Hmm, in `make-package-set.nix`, can you just get the normal unwrapped version from `buildHaskellPackages` instead of `buildPackages`?

_edit_: Ah, I see that would end up pulling a cabal2nix built with a version of ghc depending on the haskell package set.

Yeah, I agree that we don't have many good solutions here.

I think I am okay with having `cabal2nix-unwrapped` on the top-level like you have here currently.

I need to try running this once or twice, but I think it should be pretty good as-is.

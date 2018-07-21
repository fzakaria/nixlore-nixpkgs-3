From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Sat, 21 Jul 2018 15:03:45 +0000
Message-ID: <43849.c406802412@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-406802412
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> Cabal is free to choose which version of the library it's going to use

I'm a bit confused by this statement, as Cabal is not involved choosing versions. We compile `Setup.hs` directly with `ghc` so GHC is the only thing picking versions (directly from two competing package DBs).

> I trust your Cabal_patched build has a version that's higher than the default 2.2.0.1, right?

No, it has exactly the same version, it has a few patches cherry-picked.

> `old.setupHaskellDepends or []`

Ah thanks, that's great to know.

> but it's a perfectly legitimate outcome according to the rules

I'm not convinced of that; the feedback on https://ghc.haskell.org/trac/ghc/ticket/15425 suggests that GHC should really complain about it.

> I don't see how the generic builder could detect this case.

If there's no trick we can use to protect the user against such mistakes, we may have to wait until the linked GHC issue implements it to be an error.

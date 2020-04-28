From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 01:18:06 +0000
Message-ID: <85136.c620320068@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-620320068
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, as far as I know, we haven't done this in the past because `cabal` can be used with multiple GHCs at the same time.

That is to say, you can create an environment with multiple GHCs available and tell `cabal-install` at runtime which GHC to use.

As far as I know, you can also use the same `cabal-install` with other Haskell compilers, like ghcjs.

Although I do agree that wrapping `cabal-install` to point to `binutils` may be a good idea.

cc @peti on this one.

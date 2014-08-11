From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Mon, 11 Aug 2014 20:19:01 +0000
Message-ID: <3220.c51834688@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-51834688
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proger, I'm not sure I follow. Would you mind defining what you mean by "parallel builds" in more detail?

The disadvantage of depending on cabal-install is that it requires a significant amount of Haskell packages to be built before we can use it to build Haskell packages, i.e. to use cabal-install in the generic build we need to implement some kind of multi-staged bootstrapping logic, which isn't exactly fun, so I'd rather not do that unless there is some kind of payoff for doing so.

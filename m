From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sat, 16 May 2015 12:11:55 +0000
Message-ID: <7792.c102620913@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-102620913
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu, we've had inconsistent 7.8.x packages without parallel builds too. Parallel building greatly increased the chances of hitting the non-determinism bug, but even without it the chances of hitting that bug were greater than zero. In some cases, 7.8.x hits the non-determinism bug with a chance of almost 100%! For example, revert d42d6438b2d095aa2ac16297138f1a5d069cfa6b and try compiling `haskell.packages.ghc784.conduit-extra`. On my Linux/x86_64 machine, that build _always_ fails, saying:

> package conduit-1.2.4.2 is broken due to missing package
> void-0.7-b1f172356aa99e91a6e5f75a6e9c6280

No amount of tweaking helped; it seems flat out impossible to get a consistent build of `conduit-1.2.4.2` with GHC 7.8.4, whereas 7.10.1 compiles it without any problem (with parallel building enabled). I'm sure there were other cases, too, but I don't remember them right now.

From my point of view, GHC 7.10.x has been more stable than 7.8.x so far.

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable -O2 for haskell packages by default
Date: Tue, 28 Aug 2018 09:18:14 +0000
Message-ID: <45579.c416512207@nixpkgs.nixlore.dev>
In-Reply-To: <45579@nixpkgs.nixlore.dev>
References: <45579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45579#issuecomment-416512207
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently haskell packages are not built with any optimizations

Certainly not, I would have noticed that by now. It is the case that

> Cabal defaults to -O1.

The confusing bit is that `ghc` (like GCC) defaults to `-O0` but `Cabal` defaults to `-01`. Crops up all the time.

I think the best idea is to keep it as is, letting cabal files of packages decide the optimisation level.

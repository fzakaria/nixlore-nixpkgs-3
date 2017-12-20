From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop outdated Haskell package sets
Date: Wed, 20 Dec 2017 19:54:16 +0000
Message-ID: <32891.c353166015@nixpkgs.nixlore.dev>
In-Reply-To: <32891@nixpkgs.nixlore.dev>
References: <32891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32891#issuecomment-353166015
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In what sense were these package sets broken?

Well, any attempt to compile a non-trivial package in one of those package sets is going to fail. The old compilers cannot deal with the versions from LTS-10.x -- on which is main package set is based --, and the amount of effort it takes to configure manual overrides to fix all those issues is just  too big (i.e. I don't observe anyone doing it and I, personally, don't want to do it either). Hence, these package sets are very much unsupported and have been for years.

> It seems to me that they are still convenient to have around if you want to test a feature on an old compiler.

You can test builds with old compilers much more reliably by running

    nix-shell -p haskell.compiler.ghc784 --run "cabal new-build" 

or something similar to it. That command has a MUCH higher chance of actually succeeding than trying to install a non-trivial working environment for GHC 7.8.4 with Nix.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Thu, 10 Dec 2020 00:25:12 +0000
Message-ID: <86699.c742149430@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-742149430
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to everyone who has worked on improving the hackage tooling. I just had the following experience: I wanted to use pandoc-crossref from master. I noticed it was broken, so I wanted to see why it was broken and try to fix it. I noticed that I was able to build and use pandoc-crossref just fine with NIXPKGS_ALLOW_BROKEN=1, so I wanted to remove the broken flag.

@peti as the main person working on this, what do you think I should do in this case: Should I regenerate the package set with the versions mentioned in the last update commit? Or should I just commit the hackage2nix configuration and wait for it to be picked up on an automated update. What would I have to be careful about when committing changes to the package set?

> Scripts as documentation are a bad solution for a problem that is not solvable without understanding at least parts of it.
> So I think the real issue here is documentation, not ease of use.

I don't fully agree. I think I was able to get an idea about how all the tools and repositories work together quite quickly, however it's still more work to regenerate the package set _in practise_. For example, if I had found the `regenerate-nixpkgs.sh` script by @maralorn earlier that would have saved me a lot of time. I looked in these places (in this order):

- in `pkgs/development/haskell-modules/`: _nothing_, no regenerate script, no README
- in the Nixpkgs manual: There's a link to haskell4nix.readthedocs.io.
- haskell4nix.readthedocs.io: I thought I found something, the [haskell4nix Nixpkgs developers guide](https://haskell4nix.readthedocs.io/nixpkgs-developers-guide.html), but it's essentially an empty page other than a few links to videos, which is a nice addition but not a replacement for a helper script since it takes a lot more time to follow a video and reproduce the steps in comparison to running `pkgs/development/node-packages/generate.sh`.
- I saw a link to the NixOS/cabal2nix README somewhere, so I looked there, but it didn't mention the `regenerate-nixpkgs.sh` script either
- Even when I found the `regenerate-nixpkgs.sh`, I spent a few minutes trying to find out how to install `cabal`, because haskellPackages.cabal is broken. 

=> These things would have improved the experience by a lot:
- Somehow including or linking the `regenerate-nixpkgs.sh` script in `pkgs/development/haskell-modules/`
- Making it clone cabal2nix master in a temp dir
- A nix-shell shebang with cabal-install

From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: Add ghc-8.0 stage2 packages, update shims.
Date: Tue, 15 Nov 2016 19:34:38 +0000
Message-ID: <20442.c260742923@nixpkgs.nixlore.dev>
In-Reply-To: <20442@nixpkgs.nixlore.dev>
References: <20442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20442#issuecomment-260742923
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would propose that the `haskell.compiler.ghcjsHEAD` derivation also provide all of these stage 2 packages. Otherwise the resulting compiler isn't that useful; it can't be used with stack or cabal. At the very least it should provide `Cabal` and `ghcjs-base` (but those two will pull in all of stage 2).

Essentially, I'd like to have something like:

```
haskell.compiler.ghcjsHEAD = haskell.packages.ghcjsHEAD.ghcWithPackages (p: [p.Cabal p.ghcjs-base])
```

I'm not sure of the best way to achieve this, though. I'd imagine something in `pkgs/top-level/haskell-packages.nix` would have to be changed?

From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Sun, 25 Oct 2020 09:05:23 +0000
Message-ID: <85136.c716115635@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-716115635
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so [here](https://github.com/haskell/cabal/blob/489b5a75b8b6232f5b2b5d0e2f18e3df0567c3eb/Cabal/src/Distribution/Simple/Program.hs#L98) is the list of external runtime dependencies of `cabal-install`. Most of it is quite niche, but things linke `ghc` (defaulting to `haskellPackages.ghc`), `ar`,`ld` and `tar` should probably be added to `PATH` by default on nixos.

Since there seems to be somewhat of a clash here between the *NixOS* use-case and the *Nix on other linux* use-case, maybe the right thing to do is to add a `programs.cabal-install` module to nixos, which wraps `cabal-install`?

Will open a pr which does that when I find the time.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Tue, 24 Aug 2021 23:04:23 +0000
Message-ID: <83098.c905032719@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-905032719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is the same issue, but on this infinite recursion in a haskell overlay note, does anybody see anything wrong with this overlay code — specifically the `callHackage` lines — that would lead to infinite recursion?

`cabal2nix` depends on `optparse-applicative`, hence the infinite recursion.

> I think I have same issue with mono-traversable.

Checks out.

---

One solution to be tried could be using `cabal2nix` from `buildHaskellPackages` instead of `buildPackages.cabal2nix-unwrapped` -- this may not be affected by this overlay platform.

From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjsHEAD doesn't build anymore
Date: Wed, 27 Dec 2017 21:09:13 +0000
Message-ID: <33113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33113
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After about an hour of debugging I've been able to work out this "tree of failure":

* GHC 8.0:
  * cabal-install doesn't build, because it wants Cabal 2.0 which isn't bundled with GHC.
    * We don't have an older version of cabal-install in the Hackage package set anymore?? `haskell.packages.ghc802.cabal-install` doesn't build at all. WTF?
* GHC 8.2:
  * shelly doesn't build, but we can just skip the checkPhase for that.
  * haddock-api wants a haddock-library version that isn't in the Hackage package set.
    * If I override the version of haddock-library, the haddock-api build gives me this error: `cp: missing destination file operand after '/private/tmp/nix-build-haddock-api-2.18.1.drv-0/package.conf.d/'` because haddock-library doesn't have anything in its package.conf.d directory. Why not??

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33113

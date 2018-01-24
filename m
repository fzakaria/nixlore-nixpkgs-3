From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS versioning
Date: Wed, 24 Jan 2018 08:49:57 +0000
Message-ID: <34217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34217
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHCJS [has pushed a GHC 8.2 branch](https://github.com/ghcjs/ghcjs/tree/ghc-8.2). Given this, I'd be surprised if the 8.0 branch continues to get very much support, though it has been quite stable for a while now. So I'm proposing we follow suit with the package sets indexed by GHC version, and do the same with GHCJS. That is, move `haskell.packages.ghcjs` to `haskell.packages.ghcjs7103`, move the current `haskell.packages.ghcjsHEAD` to `haskell.packages.ghcjs80`, set `haskell.packages.ghcjs` to the `ghcjs80` set, and put the 8.2 branch on `haskell.packages.ghcjsHEAD` (and potentially `ghcjs82`, depending on how stable it is).

@peti what do you think of this? Having `ghcjs82` would probably make it easier to interact with the LTS-10 package set we're based on. Of course, this is predicated on having the GHCJS 8.2 branch building in Nix, which apparently has a bunch of changes in the build system. But I have a lousy prototype for that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34217

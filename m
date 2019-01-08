From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parallel Haskell build time regression with high core counts
Date: Tue, 08 Jan 2019 19:34:27 +0000
Message-ID: <53665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53665
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC almost never provides any build time advantage with greater than `-j4`, and usually begins to regress between 5 and 10 cores. [Source](https://ghc.haskell.org/trac/ghc/ticket/9221). This is a problem on high core count systems, where it's often desirable to have Nix's `cores` setting quite high for the benefit of derivations that do scale well with more cores, like most packages written in C. Setting the `cores` setting too high means that Haskell derivations suffer, and setting it too low means that C derivations suffer. Having to switch between the two manually is cumbersome, and doesn't work when a derivation has both Haskell and C dependencies.

So I propose we artificially limit `NIX_BUILD_CORES` in Haskell's `generic-builder` to a number like 4 or 6.

/cc @peti @ryantm @basvandijk @dtzWill @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53665

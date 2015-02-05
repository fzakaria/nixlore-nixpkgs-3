From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: nix-build using old cabal version
Date: Thu, 05 Feb 2015 18:32:29 +0000
Message-ID: <6181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6181
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generated a simple .nix file using `cabal2nix .`. Now when I try to build this using `nix-build -E 'with (import <nixpkgs> {} ); haskellngPackages.callPackage ./structured-haskell-mode.nix {}'` it tries to use Cabal 1.18 by default. This seems strange because otherwise 1.22 seems to be the default and also causes breakage because you don't seem to be able to compile something with Cabal 1.18 that links to libs built with 1.22. Adding an explicit Cabal_1_22_0_0 to the arguments and buildDepends fixes this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6181

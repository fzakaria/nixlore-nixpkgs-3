From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add corresponding llvm to ghc's PATH
Date: Sun, 08 Mar 2015 01:28:59 +0000
Message-ID: <6707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6707
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got bitten by having LLVM 3.5 in PATH and attempting to build with `-fllvm`. That led me to a thought -- why don't we add a wrapper to ghc which would prefix needed llvm version? IIRC there are even proposals to embed "recommended" version of llvm within GHC build (3.4, 3.5 and 3.6, again incompatible, in the future). This wrapper would also simplify things later when 7.10 is released for those who want to use latest possible LLVM for each compiler.

Upside is `-fllvm` working out of the box and different llvm version in PATH not messing with compilation.
One possible downside is that we gain another dependency on all the Haskell libraries (it can be avoided on GHC itself, however, by having wrapper in an another derivation).

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6707

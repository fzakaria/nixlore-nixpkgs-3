From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs-ng derivations are missing the haskellCompilerName attribute
Date: Wed, 13 Jun 2018 19:24:31 +0000
Message-ID: <41943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41943
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ghcjs-ng derivations (i.e. `haskell.packages.ghcjs82` and `haskell.packages.ghcjs84`) don’t have `haskellCompilerName` attributes. This means that `haskellSrc2nix` and thereby also `hackage2nix` and `callCabal2nix` will fail complaining about a missing attribute.

### Steps to reproduce
Use `haskell.packages.ghcjs84.hackage2nix` on any package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41943

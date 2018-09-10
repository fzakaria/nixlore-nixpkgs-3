From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.callCabal2nix has no way to specify cabal2nix flags
Date: Mon, 10 Sep 2018 11:16:54 +0000
Message-ID: <46477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46477
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Often when developing Haskell with nix, we want to specify cabal flags. There's currently `haskell.lib.(en/dis)ableCabalFlag`, but this can't change the build inputs, which causes frustrating breakages. The solution to this is to pass the flag to `cabal2nix`. `haskellSrc2nix` already has the `extraCabal2nixOptions` parameter, which does exactly this, but there's no way to prapogate this from `callCabal2nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46477

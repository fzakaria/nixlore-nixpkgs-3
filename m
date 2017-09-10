From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.ghc-proofs: Disable hydra builds for ghc<8.2
Date: Sun, 10 Sep 2017 09:14:49 +0000
Message-ID: <29182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29182
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`haskellPackages.ghc-proofs` requires ghc between `8.2` and `8.4`. Building them for any other version of ghc is senseless

###### Things done

Built several versions using `nix-build`. The ghc 8.2 version compiles. The others still don't, but at least they shouldn't cause failures in hydra.

https://github.com/NixOS/nixpkgs/issues/28643

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29182
base-commit: 0d206c0b6cb0c175c57c377aba4af8e92e660ff8

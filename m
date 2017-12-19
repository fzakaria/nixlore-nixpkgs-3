From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/38] hackage2nix: downgrade llvm-hs to avoid bug in cabal-install
Date: Tue, 19 Dec 2017 16:29:14 +0000
Message-ID: <32854.patch.f1736d1d423b@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/f1736d1d423b9487fddda1afdb87ecb6d6d0e72b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  $ cabal get llvm-hs
  Downloading llvm-hs-5.1.1...
  Invalid package llvm-hs-5.1.1
---
 .../haskell-modules/configuration-hackage2nix.yaml            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 21b2c95164d9..b49beaf4569e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1432,8 +1432,8 @@ default-package-overrides:
   - ListLike ==4.5.1
   - listsafe ==0.1.0.1
   - list-t ==1.0.0.1
-  - llvm-hs ==5.1.1
-  - llvm-hs-pure ==5.1.1
+  - llvm-hs ==5.1.0
+  - llvm-hs-pure ==5.1.0
   - lmdb ==0.2.5
   - load-env ==0.1.2
   - loch-th ==0.2.1

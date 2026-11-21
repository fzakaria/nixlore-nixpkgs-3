From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] haskellPackages.hooks-exe: fix build
Date: Sat, 21 Nov 2026 12:31:25 +0000
Message-ID: <591265.patch.07e4f35bb920@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/07e4f35bb920ba9a93577d29319d9005d3973937
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tightly coupled to cabal-install, so makes sense to use the same
overlay. It requires Cabal 3.18, which is solved that way.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 681a8e1ab6f7..2ce59ee87d34 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -152,6 +152,7 @@ with haskellLib;
         cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
         distribution-nixpkgs-unstable = super.distribution-nixpkgs-unstable.overrideScope cabalInstallOverlay;
         hackage-db-unstable = super.hackage-db-unstable.overrideScope cabalInstallOverlay;
+        hooks-exe = super.hooks-exe.overrideScope cabalInstallOverlay;
       }
     )
     cabal-install
@@ -159,6 +160,7 @@ with haskellLib;
     cabal2nix-unstable
     distribution-nixpkgs-unstable
     hackage-db-unstable
+    hooks-exe
     ;
 
   # 2026-09-01: tar < 0.7; also Cabal-syntax etc. for other GHC versions

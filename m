From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.hooks-exe: fix build
Date: Wed, 23 Dec 2026 19:05:34 +0000
Message-ID: <606578.patch.2c860b316ebe@nixpkgs.nixlore.dev>
In-Reply-To: <606578@nixpkgs.nixlore.dev>
References: <606578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606578/commits/2c860b316ebe30e44ea6970118a31528d6a5c7de
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tightly coupled to cabal-install, so makes sense to use the same
overlay. It requires Cabal 3.18, which is solved that way.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 85528f9623f0..85351d1b0556 100644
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

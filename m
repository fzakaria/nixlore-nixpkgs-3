From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.hie-bios: remove upstreamed patch
Date: Sat, 19 Dec 2026 18:12:36 +0000
Message-ID: <604748.patch.57785469da72@nixpkgs.nixlore.dev>
In-Reply-To: <604748@nixpkgs.nixlore.dev>
References: <604748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604748/commits/57785469da720e1865e6eaab206aca658bf8de5d
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 16db06446280..8472613dc614 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -304,15 +304,6 @@ with haskellLib;
     })
   ] super.cabal-add;
 
-  # https://github.com/haskell/hie-bios/pull/527
-  hie-bios = appendPatches [
-    (pkgs.fetchpatch {
-      name = "support-9.14.2.patch";
-      url = "https://github.com/haskell/hie-bios/commit/9cc36d18045e967b661634e41e3b1e0ed809968d.patch";
-      hash = "sha256-WOhdMHPJqzsthPPmPAxXNQ7xP5xi4XjCrqkByY2rUBU";
-    })
-  ] super.hie-bios;
-
   ###########################################
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################

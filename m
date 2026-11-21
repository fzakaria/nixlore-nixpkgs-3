From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] haskellPackages.fclabels: fix build on GHC 9.8+
Date: Sat, 21 Nov 2026 12:31:33 +0000
Message-ID: <591265.patch.eac0748f7116@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/eac0748f7116088e7d734c095a83d4ef0249aff6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 681a8e1ab6f7..294030fcd933 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -912,15 +912,28 @@ with haskellLib;
   # https://github.com/byteverse/disjoint-containers/pull/15
   disjoint-containers = doJailbreak super.disjoint-containers;
 
-  # Test suite doesn't compile with 9.6
-  # https://github.com/sebastiaanvisser/fclabels/issues/45
-  # Doesn't compile with 9.8 at all
-  # https://github.com/sebastiaanvisser/fclabels/issues/46
+  # Fixes build for GHC > 9.6; on master but unreleased
   fclabels =
-    if lib.versionOlder self.ghc.version "9.8" then
-      dontCheck super.fclabels
-    else
-      dontDistribute (markBroken super.fclabels);
+    appendPatches
+      [
+        (fetchpatch {
+          name = "ghc-9.2-support";
+          url = "https://github.com/sebastiaanvisser/fclabels/commit/734d7def94470a02ffa19bf9a256d023ae9631c2.patch";
+          hash = "sha256-YM7y9L6p628UPlaQmXUHult897eBnbfSrYKkY/Rp1MY=";
+        })
+        (fetchpatch {
+          name = "support-for-ghc9.6-and-9.8";
+          url = "https://github.com/sebastiaanvisser/fclabels/commit/80285e78f5305599dccad58baa7f74622f249753.patch";
+          excludes = [ ".gitignore" ];
+          hash = "sha256-m9flBtadcNzIpPy5d6pBFSAjtZjHXVeujrkHqH9waDs=/";
+        })
+      ]
+      (
+        overrideCabal {
+          editedCabalFile = null;
+          revision = null;
+        } super.fclabels
+      );
 
   # Bounds on base are too strict. Upstream is no longer maintained:
   # https://github.com/phadej/regex-applicative-text/issues/13 krank:ignore-line

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.{alex,doctemplates}: disable optimization with quick flavour
Date: Fri, 18 Dec 2026 18:19:05 +0000
Message-ID: <604336.patch.1feb0b15cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <604336@nixpkgs.nixlore.dev>
References: <604336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604336/commits/1feb0b15cbb71419e0c9714aa3bed7955bf47e00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4249ee668be809a6b9bd6ea629bdb4817cb42da9)
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 448bc7325527..85528f9623f0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1360,8 +1360,17 @@ with haskellLib;
   alex = overrideCabal (drv: {
     testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.which ];
     preCheck = ''export PATH="$PWD/dist/build/alex:$PATH"'';
+    configureFlags =
+      (drv.configureFlags or [ ])
+      ++ lib.optional ((super.ghc.baseFlavour or null) == "quick") "--disable-optimization";
   }) super.alex;
 
+  doctemplates = overrideCabal (drv: {
+    configureFlags =
+      (drv.configureFlags or [ ])
+      ++ lib.optional ((super.ghc.baseFlavour or null) == "quick") "--disable-optimization";
+  }) super.doctemplates;
+
   # 2025-01-27: allow aeson >= 2.2, 9.8 versions of text and bytestring
   dhall-json = doJailbreak super.dhall-json;
   # 2025-02-10: jailbreak due to aeson < 2.2, hnix < 0.17, transformers < 0.6, turtle < 1.6

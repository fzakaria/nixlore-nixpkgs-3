From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/77] aws-lc: migrate to fetchGoModules
Date: Mon, 07 Dec 2026 12:51:08 +0000
Message-ID: <598753.patch.4b13ca76a4a5@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/4b13ca76a4a520c528513824333f963337d04493
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/aw/aws-lc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 68308ab2af9b..009fa155896a 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  fetchGoModules,
   cmake,
   ninja,
   go,
@@ -85,11 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     rust-bindgen
   ];
 
-  goDeps =
-    (buildGoModule {
-      inherit (finalAttrs) pname version src;
-      vendorHash = "sha256-495bUr3Cuo7kuhuNLMVhrVg9NXTAXyFmnXRmBrCHovA=";
-    }).goModules;
+  goDeps = fetchGoModules {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-495bUr3Cuo7kuhuNLMVhrVg9NXTAXyFmnXRmBrCHovA=";
+  };
 
   # it seems that ENABLE_DIST_PKG rejects apple because of symbol versioning,
   # but we disable symbol versioning ourselves.

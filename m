From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] rssguard: migrate to fetchGoModules
Date: Mon, 07 Dec 2026 12:51:08 +0000
Message-ID: <598753.patch.92f6e520efa4@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/92f6e520efa4e8fc495f2a1705de0ef9508dcc74
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/rs/rssguard/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 23fe023a86b1..0115b3bc7c9b 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  fetchGoModules,
   cmake,
   go,
   icu,
@@ -103,13 +103,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    goModules =
-      (buildGoModule {
-        pname = "rssguard-article-extractor";
-        inherit (finalAttrs) version src;
-        modRoot = "resources/scripts/standalone/article-extractor";
-        vendorHash = "sha256-ZIiz6iOQ8twqMCLGTXB02mnraJ9ub1bn3otg5h6yQQM=";
-      }).goModules;
+    goModules = fetchGoModules {
+      pname = "rssguard-article-extractor";
+      inherit (finalAttrs) version src;
+      modRoot = "resources/scripts/standalone/article-extractor";
+      hash = "sha256-ZIiz6iOQ8twqMCLGTXB02mnraJ9ub1bn3otg5h6yQQM=";
+    };
     updateScript = nix-update-script { };
   };
 

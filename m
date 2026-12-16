From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/80] rssguard: migrate to fetchGoModules
Date: Wed, 16 Dec 2026 21:29:49 +0000
Message-ID: <603416.patch.5f34bae8c083@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/5f34bae8c083dd4a1f6d356da10f2846e1b7c369
X-GitHub-Login: Steinhagen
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
 

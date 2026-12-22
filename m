From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Tue, 22 Dec 2026 23:11:54 +0000
Message-ID: <606195.patch.461822a40b5f@nixpkgs.nixlore.dev>
In-Reply-To: <606195@nixpkgs.nixlore.dev>
References: <606195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606195/commits/461822a40b5f7bb1d3f1af8f74ebb2c6398cd4ef
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 644a0f68b146..6d2669da58c1 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -18,19 +18,19 @@
 
 buildGo127Module (finalAttrs: {
   pname = "navidrome";
-  version = "0.65.0";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yJtIVKwZ9aqxjwWmSCtMQbbNggYgzHoS0xHY12PsR1M=";
+    hash = "sha256-dw7nFZeT6OXWJbQhZ2hAJzwdwHH84dXhrqXQHRN5XKE=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  vendorHash = "sha256-VtInoZcG4ehWW4/AcM7+4SDNxFCRPrQ8qrTfQOOFNEg=";
+  vendorHash = "sha256-3o7Lr3RBvEMZg7YwHobma0UhuZZ272s1taFwvxkTNGc=";
 
   npmRoot = "ui";
 
@@ -59,6 +59,7 @@ buildGo127Module (finalAttrs: {
   excludedPackages = [
     "plugins"
     "tools/ctxvariant"
+    "tools/sqltext"
   ];
 
   ldflags = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alist: 3.66.0 -> 3.69.0
Date: Mon, 14 Dec 2026 16:46:48 +0000
Message-ID: <602391.patch.36c369227bdb@nixpkgs.nixlore.dev>
In-Reply-To: <602391@nixpkgs.nixlore.dev>
References: <602391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602391/commits/36c369227bdb51b3d216729257604861486eefb9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 293da36f0a22b087925ed67dea3b43b5f47309dc)
---
 pkgs/by-name/al/alist/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 1e58f9911e50..30e73a55e7b9 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alist";
-  version = "3.66.0";
+  version = "3.69.0";
 
   src = fetchFromGitHub {
     owner = "AlistGo";
     repo = "alist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uvK9UTqutExpD7QI4Ey0OxhbIkRtN1hVhfqDO7MWnOg=";
+    hash = "sha256-CC5HNsbjdBtLYsj8Evg6zhYuI806+fXBmdFeHJASyNE=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   '';
 
   proxyVendor = true;
-  vendorHash = "sha256-czFr9FPlE/m0KS8AiqVlj9uNIzxk1KHnKXbMiQxXMJI=";
+  vendorHash = "sha256-ZkQ5Pv0EKDGCXLl1mkbCTlItmr/x7Ls6O0OU543rw1Y=";
 
   tags = [ "jsoniter" ];
 
@@ -95,10 +95,10 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
-    webVersion = "3.66.0";
+    webVersion = "3.67.0";
     web = fetchzip {
       url = "https://github.com/AlistGo/alist-web/releases/download/${finalAttrs.passthru.webVersion}/dist.tar.gz";
-      hash = "sha256-SO5jjzzulDg7hGc1agGzUl+XnqAQ+U10Bfvzk8E4m0E=";
+      hash = "sha256-vkVFo85B9RdyDqfcIEWnlqnRpU9Q0/8yx+rzFMExPoM=";
     };
   };
 

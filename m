From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.88.0 -> 2.102.1
Date: Fri, 25 Dec 2026 15:35:14 +0000
Message-ID: <607259.patch.f389fa2f1808@nixpkgs.nixlore.dev>
In-Reply-To: <607259@nixpkgs.nixlore.dev>
References: <607259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607259/commits/f389fa2f1808d6d5d1b3b001a50698c46a59bd2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f758abf4c835c9cc035557dd721ba9c645276f9e)
---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index a737572e3d25..67be9f34a0b4 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.88.0";
-  npmDepsHash = "sha256-98IuhOR+F2FLGvtjF0JAJolv/VzX1HmyEE4N+unvsBo=";
+  version = "2.102.1";
+  npmDepsHash = "sha256-HeIxZVePBguYtUlsTep7Lqzv0XBtDKdFlzygfc9KLao=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Ztn3cfL+9qjt9j5JZHwGBjAaC3Qj4G9ZXb2qB/UcD0=";
+    hash = "sha256-hN8yE6IWsnVClVRmsRKITJFf/SgQglOStqjOd5MYtIc=";
   };
 
   npmWorkspace = "apps/desktop";
@@ -77,7 +77,7 @@ buildNpmPackage (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "zennotes-desktop";
+      name = "zennotes";
       desktopName = "ZenNotes";
       exec = "zennotes-desktop %U";
       icon = "zennotes-desktop";

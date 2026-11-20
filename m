From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.88.0 -> 2.101.0
Date: Fri, 20 Nov 2026 16:37:32 +0000
Message-ID: <590905.patch.1f8030dd0693@nixpkgs.nixlore.dev>
In-Reply-To: <590905@nixpkgs.nixlore.dev>
References: <590905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590905/commits/1f8030dd069379281c53d0118808a541402a2c52
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index a737572e3d25..82a4dc85c341 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.88.0";
-  npmDepsHash = "sha256-98IuhOR+F2FLGvtjF0JAJolv/VzX1HmyEE4N+unvsBo=";
+  version = "2.101.0";
+  npmDepsHash = "sha256-q92Myx8fHvc1WqZG9ybqPeqUwMUjALAt6kiMvnsECnU=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Ztn3cfL+9qjt9j5JZHwGBjAaC3Qj4G9ZXb2qB/UcD0=";
+    hash = "sha256-+tosK6BwJG9NWs3Ak/HYqvuapBmoDqceip22+dcVYCM=";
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

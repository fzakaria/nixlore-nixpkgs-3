From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.88.0 -> 2.100.0
Date: Fri, 20 Nov 2026 16:37:32 +0000
Message-ID: <590905.patch.2a5b89370a42@nixpkgs.nixlore.dev>
In-Reply-To: <590905@nixpkgs.nixlore.dev>
References: <590905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590905/commits/2a5b89370a4214f5b2e0c2e49a5427ebd6dc75c0
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index a737572e3d25..3674ba3469b9 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.88.0";
-  npmDepsHash = "sha256-98IuhOR+F2FLGvtjF0JAJolv/VzX1HmyEE4N+unvsBo=";
+  version = "2.100.0";
+  npmDepsHash = "sha256-2OBeDlldx0aJYgpgG9ZRQSrBIdXGEZPkOec5hXZcSC0=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Ztn3cfL+9qjt9j5JZHwGBjAaC3Qj4G9ZXb2qB/UcD0=";
+    hash = "sha256-OlcMLksY4ehWRcBjUNqbjIXrQOdxJ5Hh2IUOGbHkI/c=";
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

From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] cryptomator: drop autoPatchelfHook
Date: Sat, 19 Dec 2026 17:10:43 +0000
Message-ID: <604730.patch.a5ac827fac7b@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/a5ac827fac7b224799fb805c80499b40f87c63d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a54bb00d0a62e9e21a8f4877951ec169dce8211d)
---
 pkgs/by-name/cr/cryptomator/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 640ef1af104f..b788aa1f008e 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -1,5 +1,4 @@
 {
-  autoPatchelfHook,
   fetchFromGitHub,
   fuse3,
   glib,
@@ -32,7 +31,6 @@ maven.buildMavenPackage (finalAttrs: {
   mvnHash = "sha256-wDkGKkTgodH+jKO07M3C2bpuRsCUAB6p3ci1mRxbeVU=";
 
   nativeBuildInputs = [
-    autoPatchelfHook
     jdk
     makeShellWrapper
     wrapGAppsHook3

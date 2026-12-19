From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] cryptomator: drop autoPatchelfHook
Date: Sat, 19 Dec 2026 15:15:22 +0000
Message-ID: <604701.patch.a54bb00d0a62@nixpkgs.nixlore.dev>
In-Reply-To: <604701@nixpkgs.nixlore.dev>
References: <604701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604701/commits/a54bb00d0a62e9e21a8f4877951ec169dce8211d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

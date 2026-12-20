From: "Reylak" <elreylak@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hlsdk-portable: fix build
Date: Sun, 20 Dec 2026 15:56:30 +0000
Message-ID: <605102.patch.15c581a52395@nixpkgs.nixlore.dev>
In-Reply-To: <605102@nixpkgs.nixlore.dev>
References: <605102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605102/commits/15c581a5239577f75ccd2e82329141728ba9c7fd
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hlsdk-portable/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hl/hlsdk-portable/package.nix b/pkgs/by-name/hl/hlsdk-portable/package.nix
index 01ebf0d48921..55ca46b93b69 100644
--- a/pkgs/by-name/hl/hlsdk-portable/package.nix
+++ b/pkgs/by-name/hl/hlsdk-portable/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation {
     owner = "FWGS";
     repo = "hlsdk-portable";
     fetchSubmodules = true;
-    rev = "afe7d33e15c75fa61fc5a8e287bc484146e7c377";
-    hash = "sha256-lR5otfTur9yRcyAt/NkcCIYcqsMg2QQ+EdkA8o18vA0=";
+    rev = "b562490665c48d273f352d62228577cd003c4d92";
+    hash = "sha256-2kheJGuR4fdqdRPFdITSIybzOz8W4V+vQmtWIg2j1g4=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +36,9 @@ stdenv.mkDerivation {
     description = "Portable crossplatform Half-Life SDK for GoldSource and Xash3D engines";
     license = lib.licenses.unfree;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ r4v3n6101 ];
+    maintainers = with lib.maintainers; [
+      r4v3n6101
+      reylak
+    ];
   };
 }

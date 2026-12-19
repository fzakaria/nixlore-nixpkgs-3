From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] cryptomator: clean up build inputs
Date: Sat, 19 Dec 2026 15:15:24 +0000
Message-ID: <604701.patch.7ba1749d3aa1@nixpkgs.nixlore.dev>
In-Reply-To: <604701@nixpkgs.nixlore.dev>
References: <604701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604701/commits/7ba1749d3aa165d5a8eb1952480458dd9a900e58
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies are fed to cryptomator via PATH and LD_LIBRARY_PATH
environment variables.
---
 pkgs/by-name/cr/cryptomator/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 03dad9c50440..cc33510abe82 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -31,18 +31,11 @@ maven.buildMavenPackage (finalAttrs: {
   mvnHash = "sha256-wDkGKkTgodH+jKO07M3C2bpuRsCUAB6p3ci1mRxbeVU=";
 
   nativeBuildInputs = [
-    jdk
     makeShellWrapper
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    fuse3
-    glib
-    jdk
-    libayatana-appindicator
-    freetype
-  ];
+  buildInputs = [ glib ];
 
   # This is based on the instructions in https://github.com/cryptomator/cryptomator/blob/develop/dist/linux/appimage/build.sh
   installPhase = ''

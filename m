From: "dezige131" <103154870+dezige131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: install upstream desktop entry
Date: Tue, 29 Dec 2026 06:27:43 +0000
Message-ID: <608824.patch.c893d88d8570@nixpkgs.nixlore.dev>
In-Reply-To: <608824@nixpkgs.nixlore.dev>
References: <608824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608824/commits/c893d88d8570155df5980b4e3d0d3483f0007c0b
X-GitHub-Login: dezige131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229062743.6xNNIYFO-24EJhcIFgQ3ej3Jl5N2VXD8bqn4eLDavqY@z>

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/pi/piliplus/package.nix | 23 ++++-------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 698ce537ac14..fe37427e78d3 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -2,8 +2,6 @@
   lib,
   fetchFromGitHub,
   flutter347,
-  makeDesktopItem,
-  copyDesktopItems,
   buildPackages,
   gitMinimal,
   powershell,
@@ -18,7 +16,6 @@
 let
   flutter = flutter347;
   srcInfo = lib.importJSON ./src-info.json;
-  description = "Third-party Bilibili client developed in Flutter";
   version = "2.2.1";
 in
 flutter.buildFlutterApplication {
@@ -46,7 +43,6 @@ flutter.buildFlutterApplication {
   nativeBuildInputs = [
     gitMinimal # used extensively in lib/scripts/patch.ps1
     powershell
-    copyDesktopItems
   ];
 
   buildInputs = [
@@ -127,6 +123,9 @@ flutter.buildFlutterApplication {
   ];
 
   postInstall = ''
+    install -Dm644 assets/linux/com.example.piliplus.desktop \
+      -t "$out/share/applications"
+
     declare -A sizes=(
       [mdpi]=128
       [hdpi]=192
@@ -141,24 +140,10 @@ flutter.buildFlutterApplication {
     done
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "piliplus";
-      exec = "piliplus";
-      icon = "piliplus";
-      desktopName = "PiliPlus";
-      categories = [
-        "Video"
-        "AudioVideo"
-      ];
-      comment = description;
-    })
-  ];
-
   passthru.updateScript = ./update.rb;
 
   meta = {
-    inherit description;
+    description = "Third-party Bilibili client developed in Flutter";
     homepage = "https://github.com/bggRGjQaUbCoE/PiliPlus";
     changelog = "https://github.com/bggRGjQaUbCoE/PiliPlus/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;

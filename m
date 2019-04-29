From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Cleanup, add insiders back
Date: Mon, 29 Apr 2019 13:44:29 +0000
Message-ID: <60423.patch.6d688f0c4c2d@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/6d688f0c4c2d2c0008a38051b7d05fcbf5a8c706
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  |  1 -
 pkgs/applications/editors/vscode/vscode.nix   | 14 ++++----------
 pkgs/applications/editors/vscode/vscodium.nix |  2 --
 3 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 79de852dae41..70a6bc1fa24d 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -2,7 +2,6 @@
 , unzip, libsecret, libXScrnSaver, wrapGAppsHook
 , gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
 , systemd, fontconfig
-, isInsiders ? false
 
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 059ace922b6d..4c28a1f06b41 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, callPackage, fetchurl, fetchpatch, ... } @ args:
+{ stdenv, lib, callPackage, fetchurl, fetchpatch, isInsiders ? false, ... } @ args:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -22,14 +22,9 @@ in
     version = "1.33.1";
     pname = "vscode";
 
-    # Same here, I have trouble getting isInsiders, and I don't understand its purpose since it is not used anywhere else in the repo
-    #executableName = "code" + lib.optionalString isInsiders "-insiders";
-    #longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
-    #shortName = "Code" + lib.optionalString isInsiders " - Insiders";
-
-    executableName = "code";
-    longName = "Visual Studio Code";
-    shortName = "Code";
+    executableName = "code" + lib.optionalString isInsiders "-insiders";
+    longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
+    shortName = "Code" + lib.optionalString isInsiders " - Insiders";
 
     src = fetchurl {
       name = "VSCode_${version}_${plat}.${archive_fmt}";
@@ -39,7 +34,6 @@ in
 
   sourceRoot = "";
 
-    # I don't know how to split meta between the files. "platforms" should be shared
     meta = with stdenv.lib; {
       description = ''
         Open source source code editor developed by Microsoft for Windows,
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index e9d2b2330ba6..ea8f9c816e21 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -27,14 +27,12 @@ in
     shortName = "Codium";
 
     src = fetchurl {
-      # name = "VSCodium_${version}_${plat}.${archive_fmt}";
       url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
       inherit sha256;
     };
 
     sourceRoot = ".";
 
-    # I don't know how to split meta between the files. "platforms" should be shared
     meta = with stdenv.lib; {
       description = ''
         Open source source code editor developed by Microsoft for Windows,

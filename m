From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Wed, 19 Jun 2019 13:25:43 +0000
Message-ID: <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
In-Reply-To: <63522@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522/commits/693480a64d8cf14a145f91c8d27dbd6218e39436
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  | 7 ++++++-
 pkgs/applications/editors/vscode/vscodium.nix | 5 +++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index e42ca8a0bbf8..2273ea1d8503 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -6,6 +6,7 @@
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot
 , executableName, longName, shortName, pname
+, postInstall ? "", preInstall ? ""
 }:
 
 let
@@ -13,7 +14,7 @@ let
 in
   stdenv.mkDerivation rec {
 
-    inherit pname version src sourceRoot;
+    inherit pname version src sourceRoot postInstall preInstall;
 
     passthru = {
       inherit executableName;
@@ -69,6 +70,8 @@ in
 
     installPhase =
       if system == "x86_64-darwin" then ''
+        runHook preInstall
+
         mkdir -p $out/lib/vscode $out/bin
         cp -r ./* $out/lib/vscode
         ln -s $out/lib/vscode/Contents/Resources/app/bin/${executableName} $out/bin
@@ -92,6 +95,8 @@ in
         # Override the previously determined VSCODE_PATH with the one we know to be correct
         sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" $out/bin/${executableName}
         grep -q "VSCODE_PATH='$out/lib/vscode'" $out/bin/${executableName} # check if sed succeeded
+
+        runHook postInstall
       '';
 
     preFixup = lib.optionalString (system == "i686-linux" || system == "x86_64-linux") ''
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 0d13318efeb3..3f5610086681 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -33,6 +33,11 @@ in
 
     sourceRoot = ".";
 
+    postInstall = ''
+      # Install legacy support:
+      ln -s $out/bin/${executableName} $out/bin/vscodium
+    '';
+
     meta = with stdenv.lib; {
       description = ''
         Open source source code editor developed by Microsoft for Windows,

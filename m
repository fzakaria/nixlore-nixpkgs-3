From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Fix expressions
Date: Mon, 29 Apr 2019 13:44:28 +0000
Message-ID: <60423.patch.9c54cffe4a36@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/9c54cffe4a36849718b980d7606ae8618732ab90
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix  | 14 +---
 pkgs/applications/editors/vscode/vscode.nix   |  6 +-
 pkgs/applications/editors/vscode/vscodium.nix | 83 +++++++++----------
 3 files changed, 47 insertions(+), 56 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 792cb453de53..79de852dae41 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -5,25 +5,17 @@
 , isInsiders ? false
 
 # Attributes inherit from specific versions
-, version, src, sha256, meta, sourceRoot
-, executableName, longName, shortName, name
+, version, src, meta, sourceRoot
+, executableName, longName, shortName, pname
 , ...
 }:
 
 let
   inherit (stdenv.hostPlatform) system;
-
-  # plat = {
-  #   "i686-linux" = "linux-ia32";
-  #   "x86_64-linux" = "linux-x64";
-  #   "x86_64-darwin" = "darwin";
-  # }.${system};
-
-  # archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 in
   stdenv.mkDerivation rec {
 
-    inherit name src sourceRoot;
+    inherit pname version src sourceRoot;
 
     passthru = {
       inherit executableName;
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 130e13a6beb5..059ace922b6d 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, callPackage, fetchurl, fetchpatch, ... } @ args:
+
 let
   inherit (stdenv.hostPlatform) system;
 
@@ -19,6 +20,7 @@ in
   callPackage ./generic.nix (args // rec {
 
     version = "1.33.1";
+    pname = "vscode";
 
     # Same here, I have trouble getting isInsiders, and I don't understand its purpose since it is not used anywhere else in the repo
     #executableName = "code" + lib.optionalString isInsiders "-insiders";
@@ -29,14 +31,14 @@ in
     longName = "Visual Studio Code";
     shortName = "Code";
 
-    name = "vscode-${version}";
-
     src = fetchurl {
       name = "VSCode_${version}_${plat}.${archive_fmt}";
       url = "https://vscode-update.azurewebsites.net/${version}/${plat}/stable";
       inherit sha256;
     };
 
+  sourceRoot = "";
+
     # I don't know how to split meta between the files. "platforms" should be shared
     meta = with stdenv.lib; {
       description = ''
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 5ebfccc79bb3..e9d2b2330ba6 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -1,9 +1,7 @@
 { stdenv, lib, callPackage, fetchurl, fetchpatch, ... } @ args:
 
-callPackage ./generic.nix (args // rec {
-
-  # How can I get plat and archive_fmt from generic.nix?
-  #inherit plat archive_fmt;
+let
+  inherit (stdenv.hostPlatform) system;
 
   plat = {
     "i686-linux" = "linux-ia32";
@@ -13,47 +11,46 @@ callPackage ./generic.nix (args // rec {
 
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
-  inherit (stdenv.hostPlatform) system;
-
-  version = "1.33.1";
-
-  executableName = "vscodium";
-  longName = "VSCodium";
-  shortName = "Codium";
-
-  name = "vscodium-${version}";
-
   sha256 = {
     "i686-linux" = "c45be9ff32a5acef91befc85d545402daac5cef627fe8f17fea40ae387b35b22";
     "x86_64-linux" = "7a87f19bc48cbe017321c72da244d879a7da364b92b3a89b742d437ffcd585d3";
     "x86_64-darwin" = "e393be5dd82ea1900e3a0597b6cb2e4c924b6acda4297d9d3eff5abcc857f32c";
   }.${system};
-
-  src = fetchurl {
-    # name = "VSCodium_${version}_${plat}.${archive_fmt}";
-    url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
-    inherit sha256;
-  };
-
-  sourceRoot = ".";
-
-  # I don't know how to split meta between the files. "platforms" should be shared
-  meta = with stdenv.lib; {
-    description = ''
-      Open source source code editor developed by Microsoft for Windows,
-      Linux and macOS (VS Code without MS branding/telemetry/licensing)
-    '';
-    longDescription = ''
-      Open source source code editor developed by Microsoft for Windows,
-      Linux and macOS. It includes support for debugging, embedded Git
-      control, syntax highlighting, intelligent code completion, snippets,
-      and code refactoring. It is also customizable, so users can change the
-      editor's theme, keyboard shortcuts, and preferences
-    '';
-    homepage = https://github.com/VSCodium/vscodium;
-    downloadPage = https://github.com/VSCodium/vscodium/releases;
-    license = licenses.mit;
-    maintainers = with maintainers; [];
-    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
-  };
-})
+in
+  callPackage ./generic.nix (args // rec {
+
+    version = "1.33.1";
+    pname = "vscodium";
+
+    executableName = "vscodium";
+    longName = "VSCodium";
+    shortName = "Codium";
+
+    src = fetchurl {
+      # name = "VSCodium_${version}_${plat}.${archive_fmt}";
+      url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
+      inherit sha256;
+    };
+
+    sourceRoot = ".";
+
+    # I don't know how to split meta between the files. "platforms" should be shared
+    meta = with stdenv.lib; {
+      description = ''
+        Open source source code editor developed by Microsoft for Windows,
+        Linux and macOS (VS Code without MS branding/telemetry/licensing)
+      '';
+      longDescription = ''
+        Open source source code editor developed by Microsoft for Windows,
+        Linux and macOS. It includes support for debugging, embedded Git
+        control, syntax highlighting, intelligent code completion, snippets,
+        and code refactoring. It is also customizable, so users can change the
+        editor's theme, keyboard shortcuts, and preferences
+      '';
+      homepage = https://github.com/VSCodium/vscodium;
+      downloadPage = https://github.com/VSCodium/vscodium/releases;
+      license = licenses.mit;
+      maintainers = with maintainers; [];
+      platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
+    };
+  })

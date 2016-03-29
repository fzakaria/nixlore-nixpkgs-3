From: "Demin Dmitriy" <demindf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] pinta: Add installation of manpages and .desktop, locale and icon files
Date: Tue, 29 Mar 2016 14:52:45 +0000
Message-ID: <14301.patch.0c787c0fc1ef@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/0c787c0fc1ef058081a79cf9949be810f0f5013e
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d12bbe5743c62e0865c4a79e7ce2a0f1972621e)
---
 pkgs/applications/graphics/pinta/default.nix | 26 +++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index 0084ddffb1d7..2fd98b5033e9 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, buildDotnetPackage, dotnetPackages, gtksharp }:
+{ stdenv, fetchFromGitHub, buildDotnetPackage, dotnetPackages, gtksharp,
+  gettext }:
 
 let
   mono-addins = dotnetPackages.MonoAddins;
@@ -9,7 +10,7 @@ buildDotnetPackage rec {
   baseName = "Pinta";
   version = "1.6";
   outputFiles = [ "bin/*" ];
-  buildInputs = [ gtksharp mono-addins ];
+  buildInputs = [ gtksharp mono-addins gettext ];
   xBuildFiles = [ "Pinta.sln" ];
 
   src = fetchFromGitHub {
@@ -45,7 +46,14 @@ buildDotnetPackage rec {
     map2 = f: listA: listB: concatMap (a: map (f a) listB) listA;
     concatMap2Strings = f: listA: listB: concatStrings (map2 f listA listB);
   in
-    concatMap2Strings stripVersion versionedNames csprojFiles;
+    concatMap2Strings stripVersion versionedNames csprojFiles
+    + ''
+      # For some reason there is no Microsoft.Common.tasks file
+      # in ''${mono}/lib/mono/3.5 .
+      substituteInPlace Pinta.Install.proj \
+        --replace 'ToolsVersion="3.5"' 'ToolsVersion="4.0"' \
+        --replace "/usr/local" "$out"
+    '';
 
   makeWrapperArgs = [
     ''--prefix MONO_GAC_PREFIX ':' "${gtksharp}"''
@@ -53,6 +61,18 @@ buildDotnetPackage rec {
     ''--prefix LD_LIBRARY_PATH ':' "${gtksharp.gtk}/lib"''
   ];
 
+  postInstall = ''
+    # Do automake's job manually
+    substitute xdg/pinta.desktop.in xdg/pinta.desktop \
+      --replace _Name Name \
+      --replace _Comment Comment \
+      --replace _GenericName GenericName \
+      --replace _X-GNOME-FullName X-GNOME-FullName
+
+    xbuild /target:CompileTranslations Pinta.Install.proj
+    xbuild /target:Install Pinta.Install.proj
+  '';
+
   meta = {
     homepage = http://www.pinta-project.com/;
     description = "Drawing/editing program modeled after Paint.NET";

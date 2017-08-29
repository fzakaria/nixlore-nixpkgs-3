From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kupfer: wrap with wrapGAppsHook
Date: Tue, 29 Aug 2017 22:58:46 +0000
Message-ID: <28719.patch.c9b56dd03696@nixpkgs.nixlore.dev>
In-Reply-To: <28719@nixpkgs.nixlore.dev>
References: <28719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719/commits/c9b56dd03696913f9655beb77f3aea049c05ba6d
X-GitHub-Login: cobbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kupfer/default.nix | 49 ++++++++++++++---------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index 3f0affe41094..5313713eacff 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -1,5 +1,4 @@
-{ lib
-, stdenv
+{ stdenv
 , makeWrapper
 , fetchurl
 , intltool
@@ -9,44 +8,58 @@
 , libwnck3
 , keybinder3
 , hicolor_icon_theme
+, wrapGAppsHook
 }:
 
-let inherit (python3Packages) mkPythonDerivation pygobject3 pyxdg dbus-python docutils;
-in  mkPythonDerivation rec {
+with python3Packages;
+
+buildPythonApplication rec {
   name = "kupfer-${version}";
   version = "319";
-  # Since this is an application, don't prefix it with python3.x-
-  namePrefix = "";
 
   src = fetchurl {
     url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";
     sha256 = "0c9xjx13r8ckfr4az116bhxsd3pk78v04c3lz6lqhraak0rp4d92";
   };
 
-  buildInputs = [ intltool hicolor_icon_theme docutils ];
-  propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus dbus-python libwnck3 keybinder3 ];
+  nativeBuildInputs = [ wrapGAppsHook intltool ];
+  buildInputs = [ hicolor_icon_theme docutils libwnck3 keybinder3 ];
+  propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus-python ];
 
   configurePhase = ''
-    ./waf configure --prefix=$prefix
+    runHook preConfigure
+    python ./waf configure --prefix=$prefix
+    runHook postConfigure
   '';
 
   buildPhase = ''
-    ./waf
+    runHook preBuild
+    python ./waf
+    runHook postBuild
   '';
 
-  installPhase = ''
-    ./waf install
+  installPhase = let
+    pythonPath = (stdenv.lib.concatMapStringsSep ":"
+      (m: "${m}/lib/${python.libPrefix}/site-packages")
+      propagatedBuildInputs);
+  in ''
+    runHook preInstall
+    python ./waf install
+
+    gappsWrapperArgs+=(
+      "--prefix" "PYTHONPATH" : pythonPath
+      "--set" "PYTHONNOUSERSITE" "1"
+    )
 
-    # TODO: we're capturing unneeded build inputs here...
-    wrapProgram $out/bin/kupfer \
-        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-        --prefix PYTHONPATH : "$PYTHONPATH" \
-        --set PYTHONNOUSERSITE 1
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  doCheck = false; # no tests
+
+  meta = with stdenv.lib; {
     description = "A smart, quick launcher";
     homepage    = "https://kupferlauncher.github.io/";
     license     = licenses.gpl3;
+    platforms   = platforms.linux;
   };
 }

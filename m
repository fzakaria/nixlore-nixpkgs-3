From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spyder: create desktop menu item
Date: Mon, 06 May 2013 19:02:32 +0000
Message-ID: <507.patch.36c6a05fd974@nixpkgs.nixlore.dev>
In-Reply-To: <507@nixpkgs.nixlore.dev>
References: <507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507/commits/36c6a05fd974194139656f80a3c47f6613418fea
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/spyder/default.nix | 21 +++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/spyder/default.nix b/pkgs/applications/science/spyder/default.nix
index 30ef9f0efbc9..6c0125e4b850 100644
--- a/pkgs/applications/science/spyder/default.nix
+++ b/pkgs/applications/science/spyder/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, buildPythonPackage
+{ stdenv, fetchurl, unzip, buildPythonPackage, makeDesktopItem
 # mandatory
 , pyside
 # recommended
@@ -23,6 +23,25 @@ buildPythonPackage rec {
   # There is no test for spyder
   doCheck = false;
 
+  desktopItem = makeDesktopItem {
+    name = "Spyder";
+    exec = "spyder";
+    icon = "spyder";
+    comment = "Scientific Python Development Environment";
+    desktopName = "Spyder";
+    genericName = "Python IDE";
+    categories = "Application;Development;Editor;IDE;";
+  };
+
+  # Create desktop item
+  postInstall = ''
+    mkdir -p $out/share/applications
+    cp $desktopItem/share/applications/* $out/share/applications/
+
+    mkdir -p $out/share/icons
+    cp spyderlib/images/spyder.svg $out/share/icons/
+  '';
+
   meta = {
     description = "Scientific PYthon Development EnviRonment (SPYDER)";
     longDescription = ''

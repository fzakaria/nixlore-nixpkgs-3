From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] some fixes
Date: Wed, 21 Nov 2018 22:58:22 +0000
Message-ID: <50898.patch.36d851408130@nixpkgs.nixlore.dev>
In-Reply-To: <50898@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898/commits/36d85140813076f35b28e6554022057287a84319
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mididings/default.nix      | 52 ++++++++-----------
 1 file changed, 22 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
index f6e7414c90d8..22f0c5aec780 100644
--- a/pkgs/development/python-modules/mididings/default.nix
+++ b/pkgs/development/python-modules/mididings/default.nix
@@ -16,43 +16,36 @@ buildPythonPackage rec {
   pname = "mididings";
   version = "unstable-2015-11-17";
 
-
   patches = [ ./0001-add-boost-suffix.patch ];
 
   LIBRARY_PATH="${(pkgs.boost.override {enablePython = true; inherit python; })}/lib";
   
   nativeBuildInputs = [ 
-	pkgconfig 
-	];
+    pkgconfig 
+  ];
 
   buildInputs = with pkgs; [
-      (boost.override {
-        enablePython = true;
-        inherit python;
-      })
-  	 glib
-         libjack2
-	 alsaLib
-    	pkgconfig 
-    ];
+    (boost.override {
+      enablePython = true;
+      inherit python;
+    })
+    glib
+    libjack2
+    alsaLib
+  ];
 
-  runtimeDeps = [
-    python36Packages.decorator
+  propagatedBuildInputs = [
+    python36Packages.decorator 
+    python36Packages.pyliblo 
+    python36Packages.dbus-python
+    python36Packages.pyinotify 
+    python36Packages.tkinter  
   ];
-   propagatedBuildInputs = [ python36Packages.pytest 
- 		   python36Packages.decorator 
-		   python36Packages.pyliblo 
-                   python36Packages.dbus-python
-                   python36Packages.pyinotify 
-                   python36Packages.tkinter  ];
 
 
-   checkInputs = [ python36Packages.pytest 
- 		   python36Packages.decorator 
-		   python36Packages.pyliblo 
-                   python36Packages.dbus-python
-                   python36Packages.pyinotify 
-                   python36Packages.tkinter  ];
+  checkInputs = [ 
+    python36Packages.pytest 
+  ];
 
   src = fetchFromGitHub {
     owner = "dsacre";
@@ -60,14 +53,13 @@ buildPythonPackage rec {
     rev = "bbec99a8c878a2a7029e78e84fc736e4a68ed5a0";
     sha256 = "1pdf5mib87zy7yjh9vpasja419h28wvgq6x5hw2hkm7bg9ds4p2m";
   };
-  #doCheck = false;
-  #checkPhase = ''
-  #  echo check
-  #'';
 
   meta = {
     description = "midi router";
     homepage = https://github.com/dsacre/mididings;
     license = lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ hark ];
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+
   };
 }

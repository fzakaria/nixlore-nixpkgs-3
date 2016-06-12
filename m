From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] wxPython: refactor to use "wxWidgets"
Date: Sun, 12 Jun 2016 19:59:14 +0000
Message-ID: <16192.patch.4f6b5f572e8a@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/4f6b5f572e8af5a0de82960fafb36e3ebd54d70b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wxPython/3.0.nix           | 30 ++++++++++---------
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
index 5f224428fce4..73b071d2e625 100644
--- a/pkgs/development/python-modules/wxPython/3.0.nix
+++ b/pkgs/development/python-modules/wxPython/3.0.nix
@@ -1,17 +1,17 @@
-{ fetchurl
+{ stdenv, fetchurl
 , lib
 , pythonPackages
 , openglSupport ? true
-, libX11
-, wxGTK
+, wxWidgets
 , pkgconfig
+, setfile ? null , AGL ? null
 }:
 
-assert wxGTK.unicode;
+assert wxWidgets.unicode;
 
 with pythonPackages;
 
-buildPythonPackage rec {
+stdenv.mkDerivation rec {
   name = "wxPython-${version}";
   version = "3.0.2.0";
 
@@ -25,17 +25,19 @@ buildPythonPackage rec {
 
   hardeningDisable = [ "format" ];
 
-  propagatedBuildInputs = [ pkgconfig wxGTK (wxGTK.gtk) libX11 ]  ++ lib.optional openglSupport pyopengl;
-  preConfigure = "cd wxPython";
+  buildInputs = [ pkgconfig wxWidgets ]
+    ++ lib.optional openglSupport pyopengl
+    ++ lib.optionals stdenv.isDarwin [ AGL ];
 
-  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
+  configureFlags = [
+    "--disable-precomp-headers"
+    "--with-macosx-version-min=10.7"
+  ];
 
-  buildPhase = "";
-
-  installPhase = ''
-    ${python.interpreter} setup.py install WXPORT=gtk2 NO_HEADERS=1 BUILD_GLCANVAS=${if openglSupport then "1" else "0"} UNICODE=1 --prefix=$out
-    wrapPythonPrograms
+  patchPhase = ''
+    substituteInPlace configure --replace "-framework System" -lSystem
+    substituteInPlace configure --replace /Developer/Tools/SetFile ${setfile}/bin/SetFile
   '';
 
-  passthru = { inherit wxGTK openglSupport; };
+  passthru = { inherit wxWidgets openglSupport; };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4ac1b8afa96..f3545e893a6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25149,7 +25149,9 @@ in modules // {
   wxPython = self.wxPython30;
 
   wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
-    wxGTK = pkgs.wxGTK30;
+    wxWidgets = pkgs.wxWidgets30;
+    inherit (pkgs.darwin.apple_sdk.frameworks) AGL;
+    inherit (pkgs.darwin.stubs) setfile;
   };
 
   xcaplib = buildPythonPackage rec {

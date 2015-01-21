From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meld: bump to 3.12.3 (latest) version
Date: Wed, 21 Jan 2015 21:03:14 +0000
Message-ID: <5893.patch.b8c2f466bac8@nixpkgs.nixlore.dev>
In-Reply-To: <5893@nixpkgs.nixlore.dev>
References: <5893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5893/commits/b8c2f466bac8f2ec44cdddee1e7e2214f1e519d2
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/meld/default.nix       | 39 +++++++++++++------
 .../python-modules/pygobject/3.nix            |  3 +-
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/version-management/meld/default.nix b/pkgs/applications/version-management/meld/default.nix
index 145496cb49cb..d48c50f9daf8 100644
--- a/pkgs/applications/version-management/meld/default.nix
+++ b/pkgs/applications/version-management/meld/default.nix
@@ -1,33 +1,48 @@
-{stdenv, fetchurl, pygtk, python, intltool, scrollkeeper, makeWrapper }:
+{stdenv, fetchurl, itstool, buildPythonPackage, python27, intltool, scrollkeeper, makeWrapper, libxml2, pygobject3, gobjectIntrospection, gtk3, gnome3, pycairo, cairo}:
+
 
 let
-  minor = "1.8";
-  version = "${minor}.6";
+  minor = "3.12";
+  version = "${minor}.3";
 in
 
-stdenv.mkDerivation {
+buildPythonPackage rec {
   name = "meld-${version}";
+  namePrefix = "";
 
   src = fetchurl {
     url = "mirror://gnome/sources/meld/${minor}/meld-${version}.tar.xz";
-    sha256 = "19g86rksrs77hd58zhs3zwbjmmhqc98v2ly8451avwsbiwmni5mg";
+    sha256 = "1zg6qhm53j0vxmjj3pcj2hwi8c12dxzmlh98zks0jnwhqv2p4dfv";
   };
 
-  buildInputs = [ pygtk python intltool scrollkeeper makeWrapper ];
+  buildInputs = [ python27 intltool scrollkeeper makeWrapper itstool libxml2 gnome3.gtksourceview gnome3.gsettings_desktop_schemas pycairo cairo];
+  propagatedBuildInputs = [ gobjectIntrospection pygobject3 gtk3 ];
 
-  patchPhase = ''
-    sed -e s,/usr/local,$out, -i INSTALL
-    sed -e 's,#!.*,#!${python}/bin/python,' -i bin/meld
+  installPhase = ''
+    mkdir -p "$out/lib/${python27.libPrefix}/site-packages"
+
+    export PYTHONPATH="$out/lib/${python27.libPrefix}/site-packages:$PYTHONPATH"
+
+    ${python27}/bin/${python27.executable} setup.py install \
+      --install-lib=$out/lib/${python27.libPrefix}/site-packages \
+      --prefix="$out"
+
+    wrapProgram $out/bin/meld \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+      --prefix LD_LIBRARY_PATH : "${gnome3.gtk3}/lib" \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share"
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/meld --prefix PYTHONPATH : $PYTHONPATH:${pygtk}/lib/${python.libPrefix}/site-packages/gtk-2.0
+  patchPhase = ''
+    sed -e 's,#!.*,#!${python27}/bin/python27,' -i bin/meld
   '';
 
+  pythonPath = [ gtk3 ];
+
   meta = with stdenv.lib; {
     description = "Visual diff and merge tool";
     homepage = http://meld.sourceforge.net;
-    license = stdenv.lib.licenses.gpl2Plus;
+    license = stdenv.lib.licenses.gpl2;
     platforms = platforms.linux ++ stdenv.lib.platforms.darwin;
   };
 }
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 94de33f0d509..14b7bd34eae0 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0dfsjsa95ix8bx3h8w4bhnz7rymgl2paclvbn93x6qp8b53y0pys";
   };
 
-  buildInputs = [ python pkgconfig glib gobjectIntrospection pycairo cairo ];
+  buildInputs = [ python pkgconfig glib gobjectIntrospection ];
+  propagatedBuildInputs = [ pycairo cairo ];
 
   meta = {
     homepage = http://live.gnome.org/PyGObject;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b83ad8130d5..082f598f6598 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10440,7 +10440,6 @@ let
 
   meld = callPackage ../applications/version-management/meld {
     inherit (gnome) scrollkeeper;
-    pygtk = pyGtkGlade;
   };
 
   mcomix = callPackage ../applications/graphics/mcomix { };

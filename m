From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mypaint 3 versions
Date: Fri, 20 Sep 2013 20:04:50 +0000
Message-ID: <996.patch.4c84f50852aa@nixpkgs.nixlore.dev>
In-Reply-To: <996@nixpkgs.nixlore.dev>
References: <996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/996/commits/4c84f50852aac38c2af990cbfe7b23e576e2c4a4
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/mypaint/default.nix | 68 +++++++++++++++----
 .../python-modules/pygobject/3.nix            | 42 +++++++++---
 pkgs/top-level/all-packages.nix               |  4 ++
 pkgs/top-level/python-packages.nix            |  5 +-
 4 files changed, 94 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/graphics/mypaint/default.nix b/pkgs/applications/graphics/mypaint/default.nix
index a59498b8f141..4414f6402904 100644
--- a/pkgs/applications/graphics/mypaint/default.nix
+++ b/pkgs/applications/graphics/mypaint/default.nix
@@ -1,28 +1,70 @@
-{ stdenv, fetchurl, gettext, glib, gtk, json_c, lcms2, libpng
-, makeWrapper, pkgconfig, pygtk, python, pythonPackages, scons, swig
+{ stdenv, fetchurl, fetchgit, gettext, glib, gtk, gtk3, json_c, lcms2, libpng
+, makeWrapper, pkgconfig, pygtk, python, scons, swig
+
+, pythonPackages, protobuf, gobjectIntrospection, cairo
+, version ? "1.1.0"
 }:
 
-stdenv.mkDerivation rec {
-  name = "mypaint-${version}";
-  version = "1.1.0";
+let
+  gtk_libs_old = [ glib gtk pygtk ];
+  gtk_libs_new = [ glib gtk3 pythonPackages.pygobject3 gobjectIntrospection ];
+in
+
+stdenv.mkDerivation (stdenv.lib.mergeAttrsByVersion "mypaint" version
+{
+  "1.1.0" = rec {
+    name = "mypaint-${version}";
+    version = "1.1.0";
+
+    src = fetchurl {
+      url = "http://download.gna.org/mypaint/${name}.tar.bz2";
+      sha256 = "0f7848hr65h909c0jkcx616flc0r4qh53g3kd1cgs2nr1pjmf3bq";
+    };
+    buildInputs = gtk_libs_old;
+  };
+
+  "git" = {
+    # REGION AUTO UPDATE: { name="my-paint-git"; type="git"; url="git://gitorious.org/mypaint/mypaint.git"; groups = "mypaint"; }
+    src = (fetchurl { url = "http://mawercer.de/~nix/repos/my-paint-git-git-6993d.tar.bz2"; sha256 = "958eb83efbf2b18d5b26b850f416657d081d76008c80ef811352c94c991ca05d"; });
+    name = "my-paint-git-git-6993d";
+    # END
+
+    buildInputs = gtk_libs_new ++ [ pythonPackages.pycairo ];
 
-  src = fetchurl {
-    url = "http://download.gna.org/mypaint/${name}.tar.bz2";
-    sha256 = "0f7848hr65h909c0jkcx616flc0r4qh53g3kd1cgs2nr1pjmf3bq";
+    postInstall = ''
+    '';
   };
+  "git-animation" = {
+    # while it works its based on a very old mypaint version ..
 
-  buildInputs = [ 
-    gettext glib gtk json_c lcms2 libpng makeWrapper pkgconfig pygtk
+    # REGION AUTO UPDATE: { name="my-paint-git-animation"; type="git"; url="git://gitorious.org/~charbelinho/mypaint/charbelinho-mypaint.git"; branch = "animation"; groups = "mypaint"; }
+    src = (fetchurl { url = "http://mawercer.de/~nix/repos/my-paint-git-animation-git-29a88.tar.bz2"; sha256 = "e36a5f843b7391a3a5f149a89b6f516f3c678d69eb855f59ad8fb612fc0efd01"; });
+    name = "my-paint-git-animation-git-29a88";
+    # END
+
+    buildInputs = gtk_libs_old ++ [ protobuf pythonPackages.pygobject pythonPackages.protobuf pythonPackages.setuptools ];
+
+    preConfigure = "sed -e 's/-WAll//' -e 's/-Wstrict-prototypes//' -i SConstruct";
+  };
+
+} {
+
+  buildInputs = [
+    gettext json_c lcms2 libpng makeWrapper pkgconfig
     python scons swig
   ];
- 
+
   propagatedBuildInputs = [ pythonPackages.numpy ];
 
   buildPhase = "scons prefix=$out";
 
+  # 1.1.0 does not require XDG_DATA_DIRS, does not hurt either
   installPhase = ''
     scons prefix=$out install
-    wrapProgram $out/bin/mypaint --prefix PYTHONPATH : $PYTHONPATH
+    wrapProgram $out/bin/mypaint \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix XDG_DATA_DIRS : "$XDG_DATA_DIRS" \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
   '';
 
   meta = with stdenv.lib; {
@@ -32,4 +74,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [ maintainers.goibhniu ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index ffbe906a9007..d24ba44587bb 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -1,14 +1,38 @@
-{ stdenv, fetchurl, python, pkgconfig, glib, gobjectIntrospection, pycairo, cairo }:
- 
-stdenv.mkDerivation rec {
-  name = "pygobject-3.0.4";
-   
-  src = fetchurl {
-    url = "mirror://gnome/sources/pygobject/3.0/${name}.tar.xz";
-    sha256 = "f457b1d7f6b8bfa727593c3696d2b405da66b4a8d34cd7d3362ebda1221f0661";
+{ pkgs, pycairo
+, version ? "stable"
+, ...
+}:
+
+let inherit (pkgs) stdenv fetchurl pkgconfig glib gobjectIntrospection cairo versionedDerivation lcov autoconf automake111x libtool python;
+in
+
+versionedDerivation "pygobject" version {
+  "stable" = rec {
+    name = "pygobject-3.0.4";
+    src = fetchurl {
+      url = "http://ftp.gnome.org/pub/GNOME/sources/pygobject/3.0/${name}.tar.xz";
+      sha256 = "f457b1d7f6b8bfa727593c3696d2b405da66b4a8d34cd7d3362ebda1221f0661";
+    };
+    configureFlags = "--disable-introspection";
   };
 
-  configureFlags = "--disable-introspection";
+  # only used by mypaint-git
+  "git" = {
+    # REGION AUTO UPDATE: { name="pygobject"; type="git"; url="git://git.gnome.org/pygobject"; }
+    src = (fetchurl { url = "http://mawercer.de/~nix/repos/pygobject-git-94167.tar.bz2"; sha256 = "b50f9ef3021597dd00f28ec094761e1ac1283026d141c2747079d6eda4e62fd4"; });
+    name = "pygobject-git-94167";
+    # END
+
+    buildInputs = [pkgs.gnome.gnome_common lcov autoconf automake111x libtool];
+
+    # this is what autogen.sh would run:
+    preConfigure = ''
+      sh gnome-autogen.sh --enable-code-coverage
+    '';
+  };
+
+}
+{
 
   buildInputs = [ python pkgconfig glib gobjectIntrospection pycairo cairo ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac54067cc22e..c3eb60cacbd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8245,6 +8245,10 @@ let
   mupdf = callPackage ../applications/misc/mupdf { };
 
   mypaint = callPackage ../applications/graphics/mypaint { };
+  mypaintGit = (mypaint.override { version = "git"; }).deepOverride {
+    pythonPackages = pythonPackages // { pygobject3 = pythonPackages.pygobject3.override { version = "git"; }; };
+    gtk = gtk3;
+  };
 
   mythtv = callPackage ../applications/video/mythtv { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6e9f5b7fa5b..97a071ea1af6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -106,9 +106,8 @@ pythonPackages = modules // import ./python-packages-generated.nix {
     inherit python;
   };
 
-  pygobject3 = import ../development/python-modules/pygobject/3.nix {
-    inherit (pkgs) stdenv fetchurl pkgconfig glib gobjectIntrospection cairo;
-    inherit python pycairo;
+  pygobject3 = callPackage ../development/python-modules/pygobject/3.nix {
+    inherit pkgs pycairo;
   };
 
   pygtk = import ../development/python-modules/pygtk {

From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] adding dispcalgui, and mypaint git version
Date: Fri, 10 May 2013 17:29:55 +0000
Message-ID: <517.patch.0a4ee33832cf@nixpkgs.nixlore.dev>
In-Reply-To: <517@nixpkgs.nixlore.dev>
References: <517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517/commits/0a4ee33832cf9c319ade3d74d3785cdd51ee4ec8
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/mypaint/default.nix | 68 +++++++++++++++----
 .../libraries/wxGTK-2.8/default.nix           |  1 +
 pkgs/tools/graphics/dispcalgui/default.nix    | 53 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 112 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/tools/graphics/dispcalgui/default.nix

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
diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
index e11de87415d0..62d2de0238f1 100644
--- a/pkgs/development/libraries/wxGTK-2.8/default.nix
+++ b/pkgs/development/libraries/wxGTK-2.8/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     "--disable-precomp-headers"
     (if unicode then "--enable-unicode" else "")
     "--enable-mediactrl"
+    "--enable-graphics_ctx"
   ] ++ optional withMesa "--with-opengl";
 
   # These variables are used by configure to find some dependencies.
diff --git a/pkgs/tools/graphics/dispcalgui/default.nix b/pkgs/tools/graphics/dispcalgui/default.nix
new file mode 100644
index 000000000000..2771e5f4068d
--- /dev/null
+++ b/pkgs/tools/graphics/dispcalgui/default.nix
@@ -0,0 +1,53 @@
+{stdenv, fetchsvn, pythonPackages, xorg, pkgconfig, makeWrapper, argyllcms}:
+
+/* is known to segfault when calibrating on ati proprietary hardware */
+
+pythonPackages.buildPythonPackage {
+
+  name = "dispcal-gui";
+
+  src = fetchsvn {
+    url = "svn://svn.code.sf.net/p/dispcalgui/code/trunk";
+    rev = "HEAD";
+    sha256 = "1ky6iq2mddlz5bav9py45fcjmmh1d52sgk8974b2pngjm5ryamrp";
+  };
+
+  doCheck = false;
+
+  preConfigure = ''
+    mkdir home
+    export HOME=`pwd`/home
+    sed -i 's@X11/extensions/dpms.h@xcb/dpms.h@' dispcalGUI/RealDisplaySizeMM.c
+    sed -i "s@/etc/udev/rules.d@$out/etc/udev/rules.d@" setup.py dispcalGUI/setup.py
+
+    # make it always look for argyllcms binaries in the argyllcms/bin store path
+    sed -i 's@""" Find a single Argyll utility. Return the full path. """@return "'${argyllcms}'/bin/%s" % name@' dispcalGUI/worker.py
+  '';
+
+  buildInputs = [
+    pkgconfig
+    xorg.libX11
+    xorg.libXxf86vm
+    xorg.libxcb
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+
+    makeWrapper
+    pythonPackages.numpy
+    pythonPackages.wxPython
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/dispcalGUI \
+      --prefix PYTHONPATH ":" $PYTHONPATH
+  '';
+
+  # meta = {
+  #   description = "<++>";
+  #   homepage = <++>;
+  #   license = stdenv.lib.licenses.;
+  #   maintainers = [stdenv.lib.maintainers.marcweber];
+  #   platforms = stdenv.lib.platforms.linux;
+  # };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b62abe42b69..99623f85edc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3182,6 +3182,8 @@ let
 
   ddd = callPackage ../development/tools/misc/ddd { };
 
+  dispcalgui = callPackage ../tools/graphics/dispcalgui { };
+
   distcc = callPackage ../development/tools/misc/distcc { };
 
   # distccWrapper: wrapper that works as gcc or g++
@@ -7629,6 +7631,7 @@ let
   mupdf = callPackage ../applications/misc/mupdf { };
 
   mypaint = callPackage ../applications/graphics/mypaint { };
+  mypaintGit = (mypaint.override { version = "git"; }).deepOverride { gtk = gtk3; };
 
   mythtv = callPackage ../applications/video/mythtv { };
 

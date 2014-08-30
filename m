From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backintime: a simple backup tool
Date: Sat, 30 Aug 2014 15:35:08 +0000
Message-ID: <3877.patch.8159d56066bf@nixpkgs.nixlore.dev>
In-Reply-To: <3877@nixpkgs.nixlore.dev>
References: <3877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3877/commits/8159d56066bffbbe6698502242d8989d6e8a965a
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/backintime/default.nix    | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/networking/sync/backintime/default.nix

diff --git a/pkgs/applications/networking/sync/backintime/default.nix b/pkgs/applications/networking/sync/backintime/default.nix
new file mode 100644
index 000000000000..9b9e355f8281
--- /dev/null
+++ b/pkgs/applications/networking/sync/backintime/default.nix
@@ -0,0 +1,78 @@
+{stdenv, fetchurl, makeWrapper, gettext, python2, python2Packages, gnome2, pkgconfig, pygobject, glib, libtool }:
+
+let
+  version = "1.0.36";
+
+  src = fetchurl {
+    url = "https://launchpad.net/backintime/1.0/${version}/+download/backintime-${version}.tar.gz";
+    md5 = "28630bc7bd5f663ba8fcfb9ca6a742d8";
+  };
+
+  # because upstream tarball has no top-level directory.
+  # https://bugs.launchpad.net/backintime/+bug/1359076
+  sourceRoot = ".";
+
+  genericBuildInputs = [ makeWrapper gettext python2 python2Packages.dbus ];
+
+  installFlagsArray = [ "DEST=$(out)" ];
+
+  meta = {
+    homepage = https://launchpad.net/backintime;
+    description = "Simple backup tool for Linux";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.DamienCassou ];
+    platforms = stdenv.lib.platforms.linux;
+    longDescription = ''
+      Back In Time is a simple backup tool (on top of rsync) for Linux
+      inspired from “flyback project” and “TimeVault”. The backup is
+      done by taking snapshots of a specified set of directories.
+    '';
+  };
+
+  common = stdenv.mkDerivation rec {
+    inherit version src sourceRoot installFlagsArray meta;
+
+    name = "backintime-common-${version}";
+
+    buildInputs = genericBuildInputs;
+
+    preConfigure = "cd common";
+
+    dontAddPrefix = true;
+
+    preFixup =
+      ''
+      substituteInPlace "$out/bin/backintime" \
+        --replace "=\"/usr/share" "=\"$prefix/share"
+      wrapProgram "$out/bin/backintime" \
+        --prefix PYTHONPATH : "$PYTHONPATH"
+    '';
+  };
+
+in
+stdenv.mkDerivation rec {
+  inherit version src sourceRoot installFlagsArray meta;
+
+  name = "backintime-gnome-${version}";
+
+  buildInputs = genericBuildInputs ++ [ common python2Packages.pygtk python2Packages.notify gnome2.gnome_python ];
+
+  preConfigure = "cd gnome";
+  configureFlagsArray = [ "--no-check" ];
+
+  preFixup =
+      ''
+      substituteInPlace "$out/share/backintime/gnome/app.py" \
+         --replace "glade_file = os.path.join(self.config.get_app_path()," \
+                   "glade_file = os.path.join('$prefix/share/backintime',"
+      substituteInPlace "$out/share/backintime/gnome/settingsdialog.py" \
+        --replace "glade_file = os.path.join(self.config.get_app_path()," \
+                  "glade_file = os.path.join('$prefix/share/backintime',"
+      substituteInPlace "$out/bin/backintime-gnome" \
+        --replace "=\"/usr/share" "=\"$prefix/share"
+      wrapProgram "$out/bin/backintime-gnome" \
+        --prefix PYTHONPATH : "${gnome2.gnome_python}/lib/python2.7/site-packages/gtk-2.0:${common}/share/backintime/common:$PYTHONPATH" \
+        --prefix PATH : "$PATH"
+    '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9c1b56c309d..b0d57ed3b524 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8258,6 +8258,8 @@ let
 
   inherit (gnome3) baobab;
 
+  backintime = callPackage ../applications/networking/sync/backintime { };
+
   bar = callPackage ../applications/window-managers/bar { };
 
   baresip = callPackage ../applications/networking/instant-messengers/baresip {

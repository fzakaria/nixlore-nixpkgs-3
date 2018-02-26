From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpsd 3.17
Date: Mon, 26 Feb 2018 02:53:35 +0000
Message-ID: <35604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I started on this but `xgps` segfaults for me:
```patch
--- a/pkgs/servers/gpsd/0001-Import-LD_LIBRARY_PATH-to-allow-running-scons-check-.patch
+++ b/pkgs/servers/gpsd/0001-Import-LD_LIBRARY_PATH-to-allow-running-scons-check-.patch
@@ -12,14 +12,14 @@
 index fe444a2..f73c87e 100644
 --- a/SConstruct
 +++ b/SConstruct
-@@ -220,6 +220,7 @@ import_env = (
+@@ -263,6 +263,7 @@
      'STAGING_DIR',     # Required by the OpenWRT and CeroWrt builds.
      'STAGING_PREFIX',  # Required by the OpenWRT and CeroWrt builds.
      'WRITE_PAD',       # So we can test WRITE_PAD values on the fly.
 +    'LD_LIBRARY_PATH', # Allows running 'scons check' without 'chrpath'
-     )
+ )
+ 
  envs = {}
- for var in import_env:
 -- 
 2.9.0
 
--- a/pkgs/servers/gpsd/0001-Use-pkgconfig-for-dbus-library.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From b4ed6e9e89e3b7d57e5de9f2c1987a489bb5628c Mon Sep 17 00:00:00 2001
-From: Alexey Shmalko <rasen.dubi@gmail.com>
-Date: Sat, 9 Jul 2016 20:54:05 +0300
-Subject: [PATCH] Use pkgconfig for dbus library
-
-Without this, gcc can't find library path for the dbus.
-
-This is already fixed upstream, so the patch shouldn't be necessary with
-the next version of gpsd.
----
- SConstruct | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/SConstruct b/SConstruct
-index 0d4b29d..d8624b0 100644
---- a/SConstruct
-+++ b/SConstruct
-@@ -586,8 +586,8 @@ else:
- 
-     if env['dbus_export'] and config.CheckPKG('dbus-1'):
-         confdefs.append("#define HAVE_DBUS 1\n")
--        dbusflags = ["-ldbus-1"]
--        env.MergeFlags(pkg_config("dbus-1"))
-+        dbusflags = pkg_config("dbus-1")
-+        env.MergeFlags(dbusflags)
-     else:
-         confdefs.append("/* #undef HAVE_DBUS */\n")
-         dbusflags = []
--- 
-2.9.0
-
--- a/pkgs/servers/gpsd/0002-Import-XML_CATALOG_FILES-to-be-able-to-validate-the-.patch
+++ b/pkgs/servers/gpsd/0002-Import-XML_CATALOG_FILES-to-be-able-to-validate-the-.patch
@@ -15,14 +15,15 @@
 index f73c87e..0d4b29d 100644
 --- a/SConstruct
 +++ b/SConstruct
-@@ -221,6 +221,7 @@ import_env = (
+@@ -263,7 +263,8 @@
+     'STAGING_DIR',     # Required by the OpenWRT and CeroWrt builds.
      'STAGING_PREFIX',  # Required by the OpenWRT and CeroWrt builds.
      'WRITE_PAD',       # So we can test WRITE_PAD values on the fly.
      'LD_LIBRARY_PATH', # Allows running 'scons check' without 'chrpath'
 +    'XML_CATALOG_FILES', # Enables validating the manual with 'xmlto' using nix build system
-     )
+ )
+ 
  envs = {}
- for var in import_env:
 -- 
 2.9.0
 
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -8,11 +8,21 @@
 # TODO: put the X11 deps behind a guiSupport parameter for headless support
 
 stdenv.mkDerivation rec {
-  name = "gpsd-3.16";
+  name = "gpsd-3.17";
+
+  # outputs = [ "out" "lib" "python" "dev" "man" ];
+
+  # temporarily redirect everything to $out for easier debugging
+  preConfigure = ''
+    export lib=$out
+    export python=$out
+    export dev=$out
+    export man=$out
+  '';
 
   src = fetchurl {
     url = "http://download-mirror.savannah.gnu.org/releases/gpsd/${name}.tar.gz";
-    sha256 = "0a90ph4qrlz5kkcz2mwkfk3cmwy9fmglp94znz2y0gsd7bqrlmq3";
+    sha256 = "0yp7hm6wxyb8mch98260v1jv8bl1xn5a8srxidzrjcaqzgndpq38";
   };
 
   nativeBuildInputs = [
@@ -26,27 +36,24 @@
     libxslt libusb1
   ];
 
-  pythonPath = [
-    python2Packages.pygobject2
-    python2Packages.pygtk
+  pythonPath = with python2Packages; [
+    pygobject3 pycairo
   ];
 
   patches = [
     ./0001-Import-LD_LIBRARY_PATH-to-allow-running-scons-check-.patch
     ./0002-Import-XML_CATALOG_FILES-to-be-able-to-validate-the-.patch
-
-    # TODO: remove the patch with the next release
-    ./0001-Use-pkgconfig-for-dbus-library.patch
   ];
 
   # - leapfetch=no disables going online at build time to fetch leap-seconds
   #   info. See <gpsd-src>/build.txt for more info.
   buildPhase = ''
     patchShebangs .
-    sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConstruct
+    sed -e "s|systemd_dir = .*|systemd_dir = '$lib/lib/systemd/system'|" -i SConstruct
     scons prefix="$out" leapfetch=no gpsd_user=${gpsdUser} gpsd_group=${gpsdGroup} \
-        systemd=yes udevdir="$out/lib/udev" \
-        python_libdir="$out/lib/${python2Packages.python.libPrefix}/site-packages"
+        systemd=yes udevdir="$lib/lib/udev" libdir="$lib/lib" mandir="$man/share/man" \
+        pkgconfig="$dev/lib/pkgconfig" \
+        python_libdir="$python/lib/${python2Packages.python.libPrefix}/site-packages"
   '';
 
   checkPhase = ''
@@ -54,14 +61,13 @@
     scons check
   '';
 
-  # TODO: the udev rules file and the hotplug script need fixes to work on NixOS
+  # # TODO: the udev rules file and the hotplug script need fixes to work on NixOS
   installPhase = ''
-    mkdir -p "$out/lib/udev/rules.d"
-    scons install udev-install
+    scons install
   '';
 
   postFixup = ''
-    wrapPythonProgramsIn $out/bin "$out $pythonPath"
+    wrapPythonProgramsIn $out/bin "$python $pythonPath"
   '';
 
   meta = with stdenv.lib; {
```
Perhaps we need to use something like `wrapGAppsHook`?

I also changed it to use multiple outputs which works pretty nicely.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35604

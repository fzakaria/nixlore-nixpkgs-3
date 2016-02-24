From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment: rename to enlightenment16
Date: Wed, 24 Feb 2016 19:12:20 +0000
Message-ID: <13428.patch.6ef2d2ac2c69@nixpkgs.nixlore.dev>
In-Reply-To: <13428@nixpkgs.nixlore.dev>
References: <13428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13428/commits/6ef2d2ac2c69cfa3aeac96db099502828125527f
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix   | 29 -----------------------
 pkgs/desktops/enlightenment16/default.nix | 29 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/desktops/enlightenment/default.nix
 create mode 100644 pkgs/desktops/enlightenment16/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
deleted file mode 100644
index 5aa3d781e4b3..000000000000
--- a/pkgs/desktops/enlightenment/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, xlibsWrapper, xorg, dbus, imlib2, freetype }:
-
-let version = "0.16.8.15"; in
-  stdenv.mkDerivation {
-    name = "enlightenment-${version}";
-
-    src = fetchurl {
-      url = "mirror://sourceforge/enlightenment/e16-${version}.tar.gz";
-      sha256 = "0f8hg79mrk6b3fsvynvsrnqh1zgmvnnza0lf7qn4pq2mqyigbhgk";
-    };
-
-    buildInputs = [pkgconfig imlib2 freetype 
-      xorg.libX11 xorg.libXt xorg.libXext xorg.libXrender xorg.libXft ];
-
-    meta = {
-      description = "Desktop shell built on the Enlightenment Foundation Libraries";
-
-      longDescription = ''
-        Enlightenment is a window manager.  Enlightenment is a desktop
-        shell.  Enlightenment is the building blocks to create
-        beautiful applications.  Enlightenment, or simply e, is a
-        group of people trying to make a new generation of software.
-      '';
-
-      homepage = http://enlightenment.org/;
-
-      license = "BSD-style";
-    };
-  }
diff --git a/pkgs/desktops/enlightenment16/default.nix b/pkgs/desktops/enlightenment16/default.nix
new file mode 100644
index 000000000000..fdc8586d7d26
--- /dev/null
+++ b/pkgs/desktops/enlightenment16/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, pkgconfig, xlibsWrapper, xorg, dbus, imlib2, freetype }:
+
+let version = "0.16.8.15"; in
+  stdenv.mkDerivation {
+    name = "enlightenment16-${version}";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/enlightenment/e16-${version}.tar.gz";
+      sha256 = "0f8hg79mrk6b3fsvynvsrnqh1zgmvnnza0lf7qn4pq2mqyigbhgk";
+    };
+
+    buildInputs = [pkgconfig imlib2 freetype
+      xorg.libX11 xorg.libXt xorg.libXext xorg.libXrender xorg.libXft ];
+
+    meta = {
+      description = "Desktop shell built on the Enlightenment Foundation Libraries";
+
+      longDescription = ''
+        Enlightenment is a window manager.  Enlightenment is a desktop
+        shell.  Enlightenment is the building blocks to create
+        beautiful applications.  Enlightenment, or simply e, is a
+        group of people trying to make a new generation of software.
+      '';
+
+      homepage = http://enlightenment.org/;
+
+      license = "BSD-style";
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ed02f71e5c7..f156d8ac74c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14805,7 +14805,7 @@ let
 
   clearlooks-phenix = callPackage ../misc/themes/gtk3/clearlooks-phenix { };
 
-  enlightenment = callPackage ../desktops/enlightenment { };
+  enlightenment16 = callPackage ../desktops/enlightenment16 { };
 
   e19 = recurseIntoAttrs (callPackage ../desktops/e19 {
     callPackage = newScope pkgs.e19;

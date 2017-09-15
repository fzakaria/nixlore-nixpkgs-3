From: "Servilio Afre Puentes" <afrepues@sharcnet.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gmime: init at 3.0.1, leave 2.6.23 as is
Date: Fri, 15 Sep 2017 21:39:43 +0000
Message-ID: <29439.patch.9785fc73a07d@nixpkgs.nixlore.dev>
In-Reply-To: <29439@nixpkgs.nixlore.dev>
References: <29439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29439/commits/9785fc73a07ddb11628c25949cf7b2eb51b183c6
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be added as a separate package because API changed in 3.0, see:

https://mail.gnome.org/archives/gmime-devel-list/2017-April/msg00002.html
https://developer.gnome.org/gmime/3.0/gmime-changes-3-0.html
https://github.com/jstedfast/gmime/blob/3fd646c95503acb0d11bf67afde1c7bdd4fcc341/PORTING
---
 pkgs/development/libraries/gmime/2.nix       | 26 ++++++++++++++++++++
 pkgs/development/libraries/gmime/3.nix       | 26 ++++++++++++++++++++
 pkgs/development/libraries/gmime/default.nix | 25 -------------------
 pkgs/top-level/all-packages.nix              |  4 ++-
 4 files changed, 55 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/libraries/gmime/2.nix
 create mode 100644 pkgs/development/libraries/gmime/3.nix
 delete mode 100644 pkgs/development/libraries/gmime/default.nix

diff --git a/pkgs/development/libraries/gmime/2.nix b/pkgs/development/libraries/gmime/2.nix
new file mode 100644
index 000000000000..5477a20d2031
--- /dev/null
+++ b/pkgs/development/libraries/gmime/2.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pkgconfig, glib, zlib, libgpgerror, gobjectIntrospection }:
+
+stdenv.mkDerivation rec {
+  name = "gmime-2.6.23";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gmime/2.6/${name}.tar.xz";
+    sha256 = "0slzlzcr3h8jikpz5a5amqd0csqh2m40gdk910ws2hnaf5m6hjbi";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
+  propagatedBuildInputs = [ glib zlib libgpgerror ];
+  configureFlags = [ "--enable-introspection=yes" ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jstedfast/gmime/;
+    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chaoflow ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
new file mode 100644
index 000000000000..319db5b3092c
--- /dev/null
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pkgconfig, glib, zlib, gpgme, libidn, gobjectIntrospection }:
+
+stdenv.mkDerivation rec {
+  name = "gmime-3.0.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gmime/3.0/${name}.tar.xz";
+    sha256 = "001y93b8mq9alzkvli6vfh3pzdcn5c5iy206ml23lzhhhvm5k162";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
+  propagatedBuildInputs = [ glib zlib gpgme libidn ];
+  configureFlags = [ "--enable-introspection=yes" ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jstedfast/gmime/;
+    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chaoflow ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gmime/default.nix b/pkgs/development/libraries/gmime/default.nix
deleted file mode 100644
index a01f3890453c..000000000000
--- a/pkgs/development/libraries/gmime/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, glib, zlib, libgpgerror, gobjectIntrospection }:
-
-stdenv.mkDerivation rec {
-  name = "gmime-2.6.23";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gmime/2.6/${name}.tar.xz";
-    sha256 = "0slzlzcr3h8jikpz5a5amqd0csqh2m40gdk910ws2hnaf5m6hjbi";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
-  propagatedBuildInputs = [ glib zlib libgpgerror ];
-  configureFlags = [ "--enable-introspection=yes" ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = https://github.com/jstedfast/gmime/;
-    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
-    maintainers = [ stdenv.lib.maintainers.chaoflow ];
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 162fb993290e..5b3ea1e16255 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8187,7 +8187,9 @@ with pkgs;
 
   glui = callPackage ../development/libraries/glui {};
 
-  gmime = callPackage ../development/libraries/gmime { };
+  gmime2 = callPackage ../development/libraries/gmime/2.nix { };
+  gmime3 = callPackage ../development/libraries/gmime/3.nix { };
+  gmime = gmime2;
 
   gmm = callPackage ../development/libraries/gmm { };
 

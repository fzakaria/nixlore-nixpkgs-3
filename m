From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Vala 14, 15, 16, 17. Default is 17 now
Date: Mon, 25 Jun 2012 13:48:35 +0000
Message-ID: <25.patch.e6e6301c5f80@nixpkgs.nixlore.dev>
In-Reply-To: <25@nixpkgs.nixlore.dev>
References: <25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25/commits/e6e6301c5f80a845282fba673d003f57d8466f58
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/14.2.nix    | 22 +++++++++++++++++++++
 pkgs/development/compilers/vala/15.2.nix    | 22 +++++++++++++++++++++
 pkgs/development/compilers/vala/16.1.nix    | 22 +++++++++++++++++++++
 pkgs/development/compilers/vala/default.nix |  9 ++++++---
 pkgs/top-level/all-packages.nix             |  8 +++++++-
 5 files changed, 79 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/compilers/vala/14.2.nix
 create mode 100644 pkgs/development/compilers/vala/15.2.nix
 create mode 100644 pkgs/development/compilers/vala/16.1.nix

diff --git a/pkgs/development/compilers/vala/14.2.nix b/pkgs/development/compilers/vala/14.2.nix
new file mode 100644
index 000000000000..ffdf7b1aeb8e
--- /dev/null
+++ b/pkgs/development/compilers/vala/14.2.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl, yacc, flex, pkgconfig, glib, xz}:
+
+stdenv.mkDerivation rec {
+  name = "vala-0.14.2";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/vala/0.14/vala-0.14.2.tar.xz;
+    sha256 = "1l5kllw9vpwv24lzv9fp64l3sad46wpxgvsgryrwlrjg91w6jzl0";
+  };
+
+  buildNativeInputs = [ yacc flex pkgconfig xz ];
+
+  buildInputs = [ glib ];
+
+  meta = {
+    description = "Compiler for the GObject type system";
+    homepage = "http://live.gnome.org/Vala";
+    license = "free-copyleft";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.antono ];
+  };
+}
diff --git a/pkgs/development/compilers/vala/15.2.nix b/pkgs/development/compilers/vala/15.2.nix
new file mode 100644
index 000000000000..55c61c3b3210
--- /dev/null
+++ b/pkgs/development/compilers/vala/15.2.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl, yacc, flex, pkgconfig, glib, xz}:
+
+stdenv.mkDerivation rec {
+  name = "vala-0.15.2";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/vala/0.15/vala-0.15.2.tar.xz;
+    sha256 = "0g71zq6dpqrw2f40wfzdf18fdw41ymr17laqniy2kr622hkxdi8w";
+  };
+
+  buildNativeInputs = [ yacc flex pkgconfig xz ];
+
+  buildInputs = [ glib ];
+
+  meta = {
+    description = "Compiler for the GObject type system";
+    homepage = "http://live.gnome.org/Vala";
+    license = "free-copyleft";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.antono ];
+  };
+}
diff --git a/pkgs/development/compilers/vala/16.1.nix b/pkgs/development/compilers/vala/16.1.nix
new file mode 100644
index 000000000000..70422798075e
--- /dev/null
+++ b/pkgs/development/compilers/vala/16.1.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl, yacc, flex, pkgconfig, glib, xz}:
+
+stdenv.mkDerivation rec {
+  name = "vala-0.16.1";
+
+  src = fetchurl {
+    url = mirror://gnome/sources/vala/0.16/vala-0.16.1.tar.xz;
+    sha256 = "1n708n9ixyy9qrzyv1wf4ybvcclx43ib9ki028wwpvkz6kv8zqlb";
+  };
+
+  buildNativeInputs = [ yacc flex pkgconfig xz ];
+
+  buildInputs = [ glib ];
+
+  meta = {
+    description = "Compiler for the GObject type system";
+    homepage = "http://live.gnome.org/Vala";
+    license = "free-copyleft";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.antono ];
+  };
+}
diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 0aaab91cd81e..12b01baf53d1 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, yacc, flex, pkgconfig, glib, xz}:
 
 stdenv.mkDerivation rec {
-  name = "vala-0.14.2";
+  name = "vala-0.17.2";
 
   src = fetchurl {
-    url = mirror://gnome/sources/vala/0.14/vala-0.14.2.tar.xz;
-    sha256 = "1l5kllw9vpwv24lzv9fp64l3sad46wpxgvsgryrwlrjg91w6jzl0";
+    url = mirror://gnome/sources/vala/0.17/vala-0.17.2.tar.xz;
+    sha256 = "09i2s0dwmrk147ind2dx7nq845g12fp6fsjqrphhrr0dbi0zzgh3";
   };
 
   buildNativeInputs = [ yacc flex pkgconfig xz ];
@@ -15,5 +15,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Compiler for the GObject type system";
     homepage = "http://live.gnome.org/Vala";
+    license = "free-copyleft";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ stdenv.lib.maintainers.antono ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64829164584d..c22a40953eda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2500,7 +2500,13 @@ let
 
   urweb = callPackage ../development/compilers/urweb { };
 
-  vala = callPackage ../development/compilers/vala { };
+  vala14 = callPackage ../development/compilers/vala/14.2.nix { };
+
+  vala15 = callPackage ../development/compilers/vala/15.2.nix { };
+
+  vala16 = callPackage ../development/compilers/vala/16.1.nix { };
+
+  vala   = callPackage ../development/compilers/vala/default.nix { };
 
   visualcpp = callPackage ../development/compilers/visual-c++ { };
 

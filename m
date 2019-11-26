From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/73] fix: xapps can't find g-codegen
Date: Tue, 26 Nov 2019 03:10:31 +0000
Message-ID: <74242.patch.34e67e14665a@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/34e67e14665af5cddfbcf44ca2e50d126249cdca
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-desktop/default.nix        |  2 +-
 .../desktops/cinnamon/cinnamon-menus/default.nix |  2 +-
 .../cinnamon/cinnamon-session/default.nix        |  2 +-
 .../cinnamon-settings-daemon/default.nix         |  2 +-
 .../cinnamon/cinnamon-translations/default.nix   |  4 ++--
 pkgs/desktops/cinnamon/cinnamon/default.nix      |  2 +-
 pkgs/desktops/cinnamon/cjs/default.nix           |  2 +-
 pkgs/desktops/cinnamon/muffin/default.nix        |  2 +-
 pkgs/desktops/cinnamon/xapps/default.nix         | 16 +++++++++++-----
 9 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index 23b29f98ff6a..6ad2433aba79 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cinnamon-desktop";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "0bjqv3n417azjs2m1hlml6kw0rkax2fr22ym12n4l55fx3kl60p9";
   };
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
index dfbdc3dedbd0..c03e97ca4db9 100644
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cinnamon-menus";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "0x7zwymyk72wv1g142iyva0bnz6fgyn32zzlxkcnxwbsr71q7fi7";
   };
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index 3723d481f010..39455d279b0b 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cinnamon-session";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "1jrwjnrcmp5m9vlp42ql79bxic5nrs37kkgcvgyhvvvskvdwpyfw";
   };
diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
index d2c3d226445a..98e5299c58b9 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cinnamon-settings-daemon";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "1jfhjizifm2pkf66jggvdvxlsmq1jhzphpa5m8q1kybva57nxnms";
   };
diff --git a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
index 5aabe528c465..de9a7f298bb6 100644
--- a/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-translations/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchFromGitHub, gettext }:
 stdenv.mkDerivation rec {
-  name = "cinnamon-translations";
+  pname = "cinnamon-translations";
   version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "${name}";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "0hh6shfj7vc1mw814l38cakfmh135ba8j604h1rmx4zwspwgvgzh";
   };
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index c6d6d075d3d9..78e7f83a8282 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cinnamon";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "1lhqvj2jy4zq3kpv4m8nvxj6w5h61i3gb934fdi04scqwwyxsny7";
   };
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 97f8f88e0a75..c36132d7a50c 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "cjs";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "1yvzvfm1z0d8ca9vk9s0gbsir0ln7mcmlbczf0hh8vzpsg7m1zk5";
   };
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index 16f654765639..8d34ebc79053 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "muffin";
+    repo = "${pname}";
     rev = "${version}";
     sha256 = "1aijl08pmjc79g76y0f36b04ia45bszw1r4lsnpjbbi72nabj2v1";
   };
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 2ef094723bea..5ca857583bf1 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xapps";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "xapps";
+    repo = "${pname}";
     rev = "${version}";
-    sha256 = "08fkypbx1j1kp3hp0y88idbj0la17hjwmw2w6f6jijwdipgwax7b";
+    sha256 = "1lxjdr4g9j4y9ssjzgnim611vbq09w9bm3rkk4f28hm12da26jzq";
   };
 
   patches = [
@@ -18,9 +18,15 @@ stdenv.mkDerivation rec {
   buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
   nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
-   mesonFlags = [
+  mesonFlags = [
     "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
-   ];
+  ];
+
+  preBuild = ''
+    chmod +x /build/source/libxapp/g-codegen.py
+    patchShebangs /build/source/libxapp/g-codegen.py
+    pwd
+    '';
 
   postPatch = ''
     chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file

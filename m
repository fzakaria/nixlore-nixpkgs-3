From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] velox: 2015-11-03 -> 2017-07-04
Date: Sun, 03 Dec 2017 20:37:55 +0000
Message-ID: <32285.patch.5868b256eafe@nixpkgs.nixlore.dev>
In-Reply-To: <32285@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285/commits/5868b256eafef3ed66ba382c6375e14a1d06dce5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmenu/wayland.nix      | 23 ++++++------
 pkgs/applications/misc/st/wayland.nix         | 19 +++++-----
 .../window-managers/velox/default.nix         | 35 ++++++++++++++-----
 pkgs/development/libraries/swc/default.nix    | 22 ++++++------
 pkgs/development/libraries/wld/default.nix    | 18 +++++-----
 5 files changed, 72 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/misc/dmenu/wayland.nix b/pkgs/applications/misc/dmenu/wayland.nix
index 340e8f161647..2a2f8d25068d 100644
--- a/pkgs/applications/misc/dmenu/wayland.nix
+++ b/pkgs/applications/misc/dmenu/wayland.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl #, libX11, libXinerama, enableXft, libXft, zlib
+{stdenv, fetchFromGitHub #, libX11, libXinerama, enableXft, libXft, zlib
 , swc, wld, wayland, libxkbcommon, pixman, fontconfig
 }:
 
@@ -7,11 +7,12 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "dmenu-wayland-${version}";
   version = "git-2017-04-07";
-  rev = "f385d9d18813071b4b4257bf8d4d572daeda0e70";
 
-  src = fetchurl {
-    url = "https://github.com/michaelforney/dmenu/archive/${rev}.tar.gz";
-    sha256 = "0y1jvh2815c005ns0bsjxsmz82smw22n6jsfg2g03a1pacakp6ys";
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "dmenu";
+    rev = "f385d9d18813071b4b4257bf8d4d572daeda0e70";
+    sha256 = "14j8jv0nlybinhzkgd6dplvng9zy8p292prlx39w0k4fm6x5nv6y";
   };
 
   buildInputs = [ swc wld wayland libxkbcommon pixman fontconfig ];
@@ -24,11 +25,13 @@ stdenv.mkDerivation rec {
     ''sed -i "s@PREFIX = /usr/local@PREFIX = $out@g; s@/usr/share/swc@${swc}/share/swc@g" config.mk''
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
-      description = "A generic, highly customizable, and efficient menu for the X Window System";
-      homepage = http://tools.suckless.org/dmenu;
-      license = stdenv.lib.licenses.mit;
-      maintainers = with stdenv.lib.maintainers; [ ];
-      platforms = with stdenv.lib.platforms; all;
+    description = "A generic, highly customizable, and efficient menu for the X Window System";
+    homepage = http://tools.suckless.org/dmenu;
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ ];
+    platforms = with stdenv.lib.platforms; all;
   };
 }
diff --git a/pkgs/applications/misc/st/wayland.nix b/pkgs/applications/misc/st/wayland.nix
index 69794b1cffbd..215607d8276b 100644
--- a/pkgs/applications/misc/st/wayland.nix
+++ b/pkgs/applications/misc/st/wayland.nix
@@ -1,17 +1,18 @@
-{ stdenv, fetchurl, pkgconfig, writeText
-, ncurses, wayland, wld, libxkbcommon, fontconfig, pixman
+{ stdenv, fetchFromGitHub, pkgconfig, writeText
+, ncurses, wayland, wayland-protocols, wld, libxkbcommon, fontconfig, pixman
 , conf ? null, patches ? [] }:
 
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "st-wayland-${version}";
-  version = "git-2015-08-29";
-  rev = "61b47b76a09599c8093214e28c48938f5b424daa";
+  version = "git-2016-12-22";
 
-  src = fetchurl {
-    url = "https://github.com/michaelforney/st/archive/${rev}.tar.gz";
-    sha256 = "7164da135f02405dba5ae3131dfd896e072df29ac6c0928f3b887beffb8a7d97";
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "st";
+    rev = "b27f17da65f74b0a923952601873524e03b4d047";
+    sha256 = "17aa4bz5g14jvqghk2c8mw77hb8786s07pv814rmlk7nnsavmp3i";
   };
 
   inherit patches;
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
   preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ ncurses wayland wld libxkbcommon fontconfig pixman ];
+  buildInputs = [ ncurses wayland wayland-protocols wld libxkbcommon fontconfig pixman ];
 
   NIX_LDFLAGS = "-lfontconfig";
 
@@ -28,6 +29,8 @@ stdenv.mkDerivation rec {
     TERMINFO=$out/share/terminfo make install PREFIX=$out
   '';
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = http://st.suckless.org/;
     license = licenses.mit;
diff --git a/pkgs/applications/window-managers/velox/default.nix b/pkgs/applications/window-managers/velox/default.nix
index 789f074aecdf..c701051bf185 100644
--- a/pkgs/applications/window-managers/velox/default.nix
+++ b/pkgs/applications/window-managers/velox/default.nix
@@ -1,25 +1,42 @@
-{ lib, stdenv, fetchurl, fetchFromGitHub, pkgconfig
+{ lib, stdenv, fetchFromGitHub, pkgconfig, makeWrapper
 , swc, libxkbcommon
 , wld, wayland, pixman, fontconfig
+, dmenu-wayland, st-wayland
 }:
 
 stdenv.mkDerivation rec {
   name = "velox-${version}";
-  version = "git-2015-11-03";
-  repo = "https://github.com/michaelforney/velox";
-  rev = "53b41348df7e37886cab012609923255e4397419";
+  version = "git-2017-07-04";
 
-  src = fetchurl {
-    url = "${repo}/archive/${rev}.tar.gz";
-    sha256 = "e49583efbbe62ea30f0084491ff757dff683f35eef6e9b68aa413e0b50c4bf20";
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "velox";
+    rev = "0b1d3d62861653d92d0a1056855a84fcef661bc0";
+    sha256 = "0p5ra5p5w21wl696rmv0vdnl7jnri5iwnxfs6nl6miwydhq2dmci";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig makeWrapper ];
 
   buildInputs = [ swc libxkbcommon wld wayland pixman fontconfig ];
 
+  propagatedUserEnvPkgs = [ swc ];
+
   makeFlags = "PREFIX=$(out)";
-  installPhase = "PREFIX=$out make install";
+  preBuild = ''
+    substituteInPlace config.c \
+      --replace /etc/velox.conf $out/etc/velox.conf
+  '';
+  installPhase = ''
+    PREFIX=$out make install
+    mkdir -p $out/etc
+    cp velox.conf.sample $out/etc/velox.conf
+  '';
+  postFixup = ''
+    wrapProgram $out/bin/velox \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ dmenu-wayland st-wayland ]}"
+  '';
+
+  enableParallelBuilding = true;
 
   meta = {
     description = "velox window manager";
diff --git a/pkgs/development/libraries/swc/default.nix b/pkgs/development/libraries/swc/default.nix
index bbc3aa20dd60..a2f98b8b65e7 100644
--- a/pkgs/development/libraries/swc/default.nix
+++ b/pkgs/development/libraries/swc/default.nix
@@ -1,21 +1,21 @@
-{ lib, stdenv, fetchurl, pkgconfig
-, wld, wayland, xwayland, fontconfig, pixman, libdrm, libinput, libevdev, libxkbcommon, libxcb, xcbutilwm
+{ lib, stdenv, fetchFromGitHub, pkgconfig
+, wld, wayland, wayland-protocols, fontconfig, pixman, libdrm, libinput, libevdev, libxkbcommon, libxcb, xcbutilwm
 }:
 
 stdenv.mkDerivation rec {
   name = "swc-${version}";
-  version = "git-2016-02-09";
-  repo = "https://github.com/michaelforney/swc";
-  rev = "1da0ef13fddc572accea12439a4471b4d2f64ddd";
+  version = "git-2017-06-28";
 
-  src = fetchurl {
-    url = "${repo}/archive/${rev}.tar.gz";
-    sha256 = "d1894612d8aa1ce828efb78f1570290f84bba6563e21eb777e08c3c3859b7bbe";
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "swc";
+    rev = "5b20050872f8ad29cfc97729f8af47b6b3df5393";
+    sha256 = "1lxpm17v5d8png6ixc0zn0w00xgrhz2n5b8by9vx6800b18246z8";
   };
 
   nativeBuildInputs = [ pkgconfig ];
 
-  buildInputs = [ wld wayland xwayland fontconfig pixman libdrm libinput libevdev libxkbcommon libxcb xcbutilwm ];
+  buildInputs = [ wld wayland wayland-protocols fontconfig pixman libdrm libinput libevdev libxkbcommon libxcb xcbutilwm ];
 
   prePatch = ''
     substituteInPlace launch/local.mk --replace 4755 755
@@ -24,9 +24,11 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out)";
   installPhase = "PREFIX=$out make install";
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "A library for making a simple Wayland compositor";
-    homepage    = repo;
+    homepage    = src.meta.homepage;
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];
diff --git a/pkgs/development/libraries/wld/default.nix b/pkgs/development/libraries/wld/default.nix
index 1dd5858ec720..d85f8212ec47 100644
--- a/pkgs/development/libraries/wld/default.nix
+++ b/pkgs/development/libraries/wld/default.nix
@@ -1,16 +1,16 @@
-{ lib, stdenv, fetchurl, pkgconfig
+{ lib, stdenv, fetchFromGitHub, pkgconfig
 , wayland, fontconfig, pixman, freetype, libdrm
 }:
 
 stdenv.mkDerivation rec {
   name = "wld-${version}";
-  version = "git-2015-09-01";
-  repo = "https://github.com/michaelforney/wld";
-  rev = "efe0a1ed1856a2e4a1893ed0f2d7dde43b5627f0";
+  version = "git-2017-10-31";
 
-  src = fetchurl {
-    url = "${repo}/archive/${rev}.tar.gz";
-    sha256 = "09388f7828e18c75e7b8d41454903886a725d7a868f60e66c128bd7d2e953ee1";
+  src = fetchFromGitHub {
+    owner = "michaelforney";
+    repo = "wld";
+    rev = "b4e902bbecb678c45485b52c3aa183cbc932c595";
+    sha256 = "0j2n776flnzyw3vhxl0r8h1c48wrihi4g6bs2z8j4hbw5pnwq1k6";
   };
 
   nativeBuildInputs = [ pkgconfig ];
@@ -20,9 +20,11 @@ stdenv.mkDerivation rec {
   makeFlags = "PREFIX=$(out)";
   installPhase = "PREFIX=$out make install";
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "A primitive drawing library targeted at Wayland";
-    homepage    = repo;
+    homepage    = src.meta.homepage;
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];

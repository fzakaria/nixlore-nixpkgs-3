From: "Matt Miemiec" <meister@krutt.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/51] modified: pkgs/applications/window-managers/bar/default.nix modified: pkgs/applications/window-managers/bspwm/default.nix modified: pkgs/applications/window-managers/sxhkd/default.nix modified: pkgs/tools/misc/sutils/default.nix modified: pkgs/tools/misc/xdo/default.nix modified: pkgs/tools/misc/xtitle/default.nix
Date: Sun, 10 Aug 2014 01:44:06 +0000
Message-ID: <3511.patch.92da585a1079@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/92da585a10794eaf8cafc031a95e3867f40fc276
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/bar/default.nix   | 6 +++---
 pkgs/applications/window-managers/bspwm/default.nix | 6 +++---
 pkgs/applications/window-managers/sxhkd/default.nix | 5 +++--
 pkgs/tools/misc/sutils/default.nix                  | 7 ++++---
 pkgs/tools/misc/xdo/default.nix                     | 5 +++--
 pkgs/tools/misc/xtitle/default.nix                  | 5 +++--
 6 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/window-managers/bar/default.nix b/pkgs/applications/window-managers/bar/default.nix
index a4b90a04133b..3c440b80f8c5 100644
--- a/pkgs/applications/window-managers/bar/default.nix
+++ b/pkgs/applications/window-managers/bar/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, git, perl, libxcb, libXinerama, xcbutil, xcbutilwm, xcbutilkeysyms }:
 
 stdenv.mkDerivation rec {
-  name = "bar-1.0";
-
+  name = "bar";
+  version = "1.0";
   
   src = fetchurl {
-    url = "https://github.com/LemonBoy/bar/archive/v1.0.tar.gz";
+    url = "https://github.com/LemonBoy/${name}/archive/v${version}.tar.gz";
     sha256 = "1n2vak2acs37sslxl250cnz9c3irif5z4s54wi9qjyxbfzr2h2nc";
   };
 
diff --git a/pkgs/applications/window-managers/bspwm/default.nix b/pkgs/applications/window-managers/bspwm/default.nix
index 24789f37ba7e..98ee45ad26b4 100644
--- a/pkgs/applications/window-managers/bspwm/default.nix
+++ b/pkgs/applications/window-managers/bspwm/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, libxcb, libXinerama, sxhkd, xcbutil, xcbutilkeysyms, xcbutilwm }:
 
 stdenv.mkDerivation rec {
-  name = "bspwm-0.8.9";
-  
+  name = "bspwm";
+  version = "0.8.9";
 
   src = fetchurl {
-    url = "https://github.com/baskerville/bspwm/archive/0.8.9.tar.gz";
+    url = "https://github.com/baskerville/${name}/archive/${version}.tar.gz";
     sha256 = "750c76132914661d8d5edf7809e9b601977215d31e747dd780c60fd562913d55";
   };
 
diff --git a/pkgs/applications/window-managers/sxhkd/default.nix b/pkgs/applications/window-managers/sxhkd/default.nix
index 03563a4f8121..478047389ba5 100644
--- a/pkgs/applications/window-managers/sxhkd/default.nix
+++ b/pkgs/applications/window-managers/sxhkd/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, asciidoc, libxcb, xcbutil, xcbutilkeysyms, xcbutilwm }:
 
 stdenv.mkDerivation rec {
-  name = "sxhkd-0.5.4";
+  name = "sxhkd";
+  version = "0.5.4";
  
   src = fetchurl {
-    url = "https://github.com/baskerville/sxhkd/archive/0.5.4.tar.gz";
+    url = "https://github.com/baskerville/${name}/archive/${version}.tar.gz";
     sha256 = "de95f97155319ded41ece9403ac9e9f18bfdd914a09f553ab09b331bbfe5d332";
   };
   
diff --git a/pkgs/tools/misc/sutils/default.nix b/pkgs/tools/misc/sutils/default.nix
index 6d2bee238130..5219772f7b40 100644
--- a/pkgs/tools/misc/sutils/default.nix
+++ b/pkgs/tools/misc/sutils/default.nix
@@ -1,17 +1,18 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-   name = "sutils-0.1";
+   name = "sutils";
+   version = "0.1";
 
    src = fetchurl {
-     url = "https://github.com/baskerville/sutils/archive/0.1.tar.gz";
+     url = "https://github.com/baskerville/${name}/archive/${version}.tar.gz";
      sha256 = "0xqk42vl82chy458d64fj68a4md4bxaip8n3xw9skxz0a1sgvks8";
    };
 
    prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
 
    meta = {
-     description = "Small command-line utilities.";
+     description = "Small command-line utilities";
      homepage = "https://github.com/baskerville/sutils";
      maintainers = stdenv.lib.maintainers.meisternu;
      license = "Custom";
diff --git a/pkgs/tools/misc/xdo/default.nix b/pkgs/tools/misc/xdo/default.nix
index 9a059c9dbb5a..0f8c82837248 100644
--- a/pkgs/tools/misc/xdo/default.nix
+++ b/pkgs/tools/misc/xdo/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, libxcb, xcbutilwm }:
 
 stdenv.mkDerivation rec {
-   name = "xdo-0.3";
+   name = "xdo";
+   version = "0.3";
 
    src = fetchurl {
-     url = "https://github.com/baskerville/xdo/archive/0.3.tar.gz";
+     url = "https://github.com/baskerville/${name}/archive/${version}.tar.gz";
      sha256 = "128flaydag9ixsai87p85r84arg2pn1j9h3zgdjwlmbcpb8d4ia8";
    };
 
diff --git a/pkgs/tools/misc/xtitle/default.nix b/pkgs/tools/misc/xtitle/default.nix
index ca8be4c08eac..003cf1b8bc7d 100644
--- a/pkgs/tools/misc/xtitle/default.nix
+++ b/pkgs/tools/misc/xtitle/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, libxcb, xcbutil, xcbutilwm, git }:
 
 stdenv.mkDerivation rec {
-   name = "xtitle-0.2";
+   name = "xtitle";
+   version = "0.2";
 
    src = fetchurl {
-     url = "https://github.com/baskerville/xtitle/archive/0.2.tar.gz";
+     url = "https://github.com/baskerville/${name}/archive/${version}.tar.gz";
      sha256 = "1wyhfwbwqnq4rn6i789gydxlg25ylc37xjrkq758bp55sdgb8fk2";
    };
 

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] treewide: unpin nettle_4
Date: Sat, 12 Dec 2026 15:20:06 +0000
Message-ID: <601400.patch.41903e4511bf@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/41903e4511bf82931b3fbe463d248a0b0b6c5d04
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152006.yM1RvoUWu03N9-VMlbFEuM5ekO30kPL20efEbN5UY7E@z>

---
 pkgs/by-name/dc/dcpomatic/package.nix                | 4 ++--
 pkgs/by-name/dn/dnsmasq/package.nix                  | 4 ++--
 pkgs/by-name/ep/epiphany/package.nix                 | 4 ++--
 pkgs/by-name/fi/filezilla/package.nix                | 4 ++--
 pkgs/by-name/fp/fpm2/package.nix                     | 4 ++--
 pkgs/by-name/fz/fzssh/package.nix                    | 4 ++--
 pkgs/by-name/ga/gavl/package.nix                     | 4 ++--
 pkgs/by-name/gn/gnutls/package.nix                   | 4 ++--
 pkgs/by-name/li/libfilezilla/package.nix             | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix     | 4 ++--
 pkgs/by-name/ne/neatvnc/package.nix                  | 4 ++--
 pkgs/by-name/pi/pihole-ftl/package.nix               | 4 ++--
 pkgs/by-name/ra/radsecproxy/package.nix              | 4 ++--
 pkgs/by-name/rd/rdfind/package.nix                   | 4 ++--
 pkgs/by-name/ti/tigervnc/package.nix                 | 6 +++---
 pkgs/by-name/un/unbound/package.nix                  | 6 +++---
 pkgs/by-name/un/unvanquished/package.nix             | 4 ++--
 pkgs/development/octave-modules/general/default.nix  | 4 ++--
 pkgs/development/python-modules/asyncssh/default.nix | 4 ++--
 pkgs/tools/security/stoken/default.nix               | 4 ++--
 pkgs/top-level/octave-packages.nix                   | 2 +-
 21 files changed, 43 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index db54f97f9737..06f9bfe249c6 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -26,7 +26,7 @@
   xercesc,
   ffmpeg-headless,
   fmt,
-  nettle_4,
+  nettle,
   libjpeg,
   sqlite,
   wxwidgets_3_2,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-headless
     fmt
     libsub
-    nettle_4
+    nettle
     libjpeg
     sqlite
     wxwidgets_3_2
diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index 60905a9809a2..e757543b412a 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  nettle_4,
+  nettle,
   libidn2,
   libnetfilter_conntrack,
   nftables,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    nettle_4
+    nettle
     libidn2
   ]
   ++ lib.optionals dbusSupport [ dbus ]
diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 963dc9ed0d23..4961bce40968 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -27,7 +27,7 @@
   isocodes,
   desktop-file-utils,
   docutils,
-  nettle_4,
+  nettle,
   gdk-pixbuf,
   gst_all_1,
   json-glib,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libsoup_3
     libxml2
-    nettle_4
+    nettle
     p11-kit
     sqlite
     webkitgtk_6_0
diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 445cb8af9ab5..f3d9d3db1502 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -12,7 +12,7 @@
   libfilezilla,
   libidn,
   makeBinaryWrapper,
-  nettle_4,
+  nettle,
   pkg-config,
   pugixml,
   sqlite,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     libfilezilla
     libidn
-    nettle_4
+    nettle
     pugixml
     sqlite
     tinyxml
diff --git a/pkgs/by-name/fp/fpm2/package.nix b/pkgs/by-name/fp/fpm2/package.nix
index d98e1b639fbd..9020e18c4e82 100644
--- a/pkgs/by-name/fp/fpm2/package.nix
+++ b/pkgs/by-name/fp/fpm2/package.nix
@@ -7,7 +7,7 @@
   gnupg,
   gtk3,
   libxml2,
-  nettle_4,
+  nettle,
   meson,
   ninja,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnupg
     gtk3
     libxml2
-    nettle_4
+    nettle
   ];
 
   meta = {
diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index 57fe499c49fe..fa0b1ac2cc6a 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -5,7 +5,7 @@
   libargon2,
   libfilezilla,
   meson,
-  nettle_4,
+  nettle,
   ninja,
   pkg-config,
   stdenv,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libargon2
     libfilezilla
-    nettle_4
+    nettle
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
index 2565d711d3ca..1e219b10d5ee 100644
--- a/pkgs/by-name/ga/gavl/package.nix
+++ b/pkgs/by-name/ga/gavl/package.nix
@@ -9,7 +9,7 @@
   libGL,
   libGLU,
   libpng,
-  nettle_4,
+  nettle,
   pkg-config,
   stdenv,
   zlib,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libpng
-    nettle_4
+    nettle
     zlib
   ];
 
diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 263751d022f6..df21d5943035 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   zlib,
   libtasn1,
-  nettle_4,
+  nettle,
   pkg-config,
   perl,
   gmp,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
-  propagatedBuildInputs = [ nettle_4 ];
+  propagatedBuildInputs = [ nettle ];
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index d3f279994a37..6bc3a438abef 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -7,7 +7,7 @@
   directoryListingUpdater,
   gettext,
   gnutls,
-  nettle_4,
+  nettle,
   pkg-config,
   libiconv,
   libxcrypt,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gettext
     gnutls
-    nettle_4
+    nettle
     libxcrypt
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 3c15769c09b6..c6f13d5992b0 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -7,7 +7,7 @@
   cmake,
   freefont_ttf,
   spice-protocol,
-  nettle_4,
+  nettle,
   libbfd,
   fontconfig,
   libffi,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     spice-protocol
     expat
     libbfd
-    nettle_4
+    nettle
     fontconfig
     libffi
     nanosvg
diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index d7d7264268a1..0c13047ca9d9 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -12,7 +12,7 @@
   libdrm,
   libjpeg_turbo,
   libgbm,
-  nettle_4,
+  nettle,
   pixman,
   zlib,
   python3,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libjpeg_turbo
     libgbm
-    nettle_4
+    nettle
     pixman
     zlib
   ];
diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 6f5dea48ef36..d3b0fc79db1c 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -7,7 +7,7 @@
   libunistring,
   mbedtls_4,
   ncurses,
-  nettle_4,
+  nettle,
   nix-update-script,
   nixosTests,
   readline,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunistring
     mbedtls_4
     ncurses
-    nettle_4
+    nettle
     readline
   ];
 
diff --git a/pkgs/by-name/ra/radsecproxy/package.nix b/pkgs/by-name/ra/radsecproxy/package.nix
index 4642fde1b90f..e1d29c798c47 100644
--- a/pkgs/by-name/ra/radsecproxy/package.nix
+++ b/pkgs/by-name/ra/radsecproxy/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   openssl,
   autoreconfHook,
-  nettle_4,
+  nettle,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    nettle_4
+    nettle
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/rd/rdfind/package.nix b/pkgs/by-name/rd/rdfind/package.nix
index 8d7fe1810b4a..a1e3e3fd9f52 100644
--- a/pkgs/by-name/rd/rdfind/package.nix
+++ b/pkgs/by-name/rd/rdfind/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
-  nettle_4,
+  nettle,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   # autoconf 2.73 fixes this, so we autoreconf to avoid this issue.
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ nettle_4 ];
+  buildInputs = [ nettle ];
 
   meta = {
     homepage = "https://rdfind.pauldreik.se/";
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 7c0581d1898f..a897eaa998fb 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -35,7 +35,7 @@
   gnutls,
   gawk,
   pam,
-  nettle_4,
+  nettle,
   xterm,
   openssh,
   perl,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (fetchpatch {
       # https://github.com/TigerVNC/tigervnc/pull/2093
-      # nettle_4 compatibility
+      # nettle compatibility
       # github patch does not cleanly apply, but we can use the rebased version from fedora instead
       url = "https://src.fedoraproject.org/rpms/tigervnc/raw/10d2f56c809d1392cd0ea92c3e9118c89b2b2dab/f/tigervnc-nettle4.patch";
       hash = "sha256-D0vJkV+2sisx6m5/uaQ3+V+co+Yxre1baQrDnjPzzrI=";
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
     [
-      nettle_4
+      nettle
       pam
       perl
       xorgproto
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 60bbc5038169..aec956653308 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   openssl,
-  nettle_4,
+  nettle,
   expat,
   flex,
   libevent,
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    nettle_4
+    nettle
     expat
     libevent
     bashNonInteractive
@@ -216,7 +216,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Build libunbound again, but only against nettle instead of openssl.
       # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
       ''
-        appendToVar configureFlags "--with-nettle=${nettle_4.dev}"
+        appendToVar configureFlags "--with-nettle=${nettle.dev}"
         appendToVar configureFlags "--with-libunbound-only"
         configurePhase
         buildPhase
diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index 36ac8a87e652..7c2f748625d3 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -25,7 +25,7 @@
   lua5_2_compat,
   makeDesktopItem,
   ncurses,
-  nettle_4,
+  nettle,
   openal,
   opusfile,
   zlib,
@@ -171,7 +171,7 @@ stdenv.mkDerivation rec {
     ncurses
     geoip
     lua5_2_compat
-    nettle_4
+    nettle
     curl
     sdl3
     freetype
diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
index 86bf51f4d498..b0f8ece425b1 100644
--- a/pkgs/development/octave-modules/general/default.nix
+++ b/pkgs/development/octave-modules/general/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   autoreconfHook,
-  nettle_4,
+  nettle,
 }:
 
 buildOctavePackage rec {
@@ -22,7 +22,7 @@ buildOctavePackage rec {
   ];
 
   buildInputs = [
-    nettle_4
+    nettle
   ];
 
   # autoreconfHook provides an autoreconfPhase that is run as a
diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 5b3652ce2ae4..b2f52026e404 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -9,7 +9,7 @@
   ifaddr,
   libnacl,
   libsodium,
-  nettle_4,
+  nettle,
   openssh,
   openssl,
   pyopenssl,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
-    nettle_4
+    nettle
     typing-extensions
   ];
 
diff --git a/pkgs/tools/security/stoken/default.nix b/pkgs/tools/security/stoken/default.nix
index f3c3b83f40ea..1b75a50c6f19 100644
--- a/pkgs/tools/security/stoken/default.nix
+++ b/pkgs/tools/security/stoken/default.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libxml2,
-  nettle_4,
+  nettle,
   withGTK3 ? !stdenv.hostPlatform.isStatic,
   gtk3,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxml2
-    nettle_4
+    nettle
   ]
   ++ lib.optionals withGTK3 [
     gtk3
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 3c123a56c5f9..4d1a19bdf688 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -107,7 +107,7 @@ makeScope newScope (
     ga = callPackage ../development/octave-modules/ga { };
 
     general = callPackage ../development/octave-modules/general {
-      nettle_4 = pkgs.nettle_4;
+      nettle = pkgs.nettle;
     };
 
     generate_html = callPackage ../development/octave-modules/generate_html { };

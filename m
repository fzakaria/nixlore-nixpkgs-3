From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhttpseverywhere: use gnome mirrors
Date: Thu, 27 Oct 2016 21:02:33 +0000
Message-ID: <19938.patch.21fe0814ead3@nixpkgs.nixlore.dev>
In-Reply-To: <19938@nixpkgs.nixlore.dev>
References: <19938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19938/commits/21fe0814ead38527abe89429e6bab69a3aa4f155
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libhttpseverywhere is a GNOME project now, so it is available via GNOME
mirrors.
---
 .../libraries/libhttpseverywhere/default.nix    | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
index ea30f3e2de64..cf38f117bb8c 100644
--- a/pkgs/development/libraries/libhttpseverywhere/default.nix
+++ b/pkgs/development/libraries/libhttpseverywhere/default.nix
@@ -1,14 +1,15 @@
-{stdenv, fetchFromGitHub, gnome3, glib, json_glib, libxml2, libarchive, libsoup, gobjectIntrospection, meson, ninja, pkgconfig,  valadoc}:
+{stdenv, fetchurl, gnome3, glib, json_glib, libxml2, libarchive, libsoup, gobjectIntrospection, meson, ninja, pkgconfig,  valadoc}:
 
 stdenv.mkDerivation rec {
+  major = "0.2";
+  minor = "3";
+  version = "${major}.${minor}";
+
   name = "libhttpseverywhere-${version}";
-  version = "0.2.3";
 
-  src = fetchFromGitHub {
-    owner = "grindhold";
-    repo  = "libhttpseverywhere";
-    rev = "${version}";
-    sha256 = "0ggg1kw5yjakqqpnmjcbcpnq5m4lhc76javh8waqv2klr5mxd2a7";
+  src = fetchurl {
+    url = "mirror://gnome/sources/libhttpseverywhere/${major}/libhttpseverywhere-${version}.tar.xz";
+    sha256 = "0ndk6yyfcd7iwwkv4rkivhd08k0x8v03gnp9dk1ms4bxb1l2i8l1";
   };
 
   nativeBuildInputs = [ gnome3.vala valadoc  gobjectIntrospection meson ninja pkgconfig ];
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "library to use HTTPSEverywhere in desktop applications";
-    homepage    = https://github.com/grindhold/libhttpseverywhere;
+    homepage    = https://git.gnome.org/browse/libhttpseverywhere;
     license     = stdenv.lib.licenses.lgpl3;
     platforms   = stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ sternenseemann ];

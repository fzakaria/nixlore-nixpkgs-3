From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnmixer: 2014-07-24 -> 2016-04-23
Date: Fri, 29 Apr 2016 23:13:15 +0000
Message-ID: <15090.patch.d3c29a4140ba@nixpkgs.nixlore.dev>
In-Reply-To: <15090@nixpkgs.nixlore.dev>
References: <15090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15090/commits/d3c29a4140baa67af0d54af479ae3d28c660141d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/pnmixer/default.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/audio/pnmixer/default.nix b/pkgs/tools/audio/pnmixer/default.nix
index f65a151905cd..b9c602dd7670 100644
--- a/pkgs/tools/audio/pnmixer/default.nix
+++ b/pkgs/tools/audio/pnmixer/default.nix
@@ -1,16 +1,22 @@
-{ stdenv, fetchgit, alsaLib, pkgconfig, gtk3, glibc, autoconf, automake, libnotify, libX11, gettext }:
+{ stdenv, fetchFromGitHub, alsaLib, pkgconfig, gtk3, glibc, autoconf, automake, libnotify, libX11, intltool }:
 
 stdenv.mkDerivation rec {
-  name = "pnmixer-2014-07-24";
+  name = "pnmixer-${version}";
+  version = "2016-04-23";
 
-  src = fetchgit {
-    url = "git://github.com/nicklan/pnmixer.git";
-    rev = "1e09a075c0c63d8b161b13ea92528a798bdb464a";
-    sha256 = "15k689xycpc6pvq9vgg9ak92b9sg09dh4yrh83kjcaws63alrzl5";
+  src = fetchFromGitHub {
+    owner = "nicklan";
+    repo = "pnmixer";
+    rev = "cb20096716dbb5440b6560d81108d9c8f7188c48";
+    sha256 = "17gl5fb3hpdgxyys8h5k3nraw7qdyqv9k9kz8ykr5h7gg29nxy66";
   };
 
+  nativeBuildInputs = [
+    pkgconfig autoconf automake intltool
+  ];
+
   buildInputs = [
-    alsaLib pkgconfig gtk3 glibc autoconf automake libnotify libX11 gettext
+    alsaLib gtk3 glibc libnotify libX11
   ];
 
   preConfigure = ''
@@ -21,6 +27,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
   meta = with stdenv.lib; {
+    homepage = https://github.com/nicklan/pnmixer;
     description = "ALSA mixer for the system tray";
     license = licenses.gpl3;
     maintainers = with maintainers; [ campadrenalin ];

From: "Sven Keidel" <svenkeidel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtmidi: 2.1.1 -> 3.0.0
Date: Sun, 04 Mar 2018 13:06:25 +0000
Message-ID: <36291.patch.35566b90724d@nixpkgs.nixlore.dev>
In-Reply-To: <36291@nixpkgs.nixlore.dev>
References: <36291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36291/commits/35566b90724d8aa50e6bec10ff4ad58bc93e3c1a
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/rtmidi/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
index 022c55045967..b8e795cd4496 100644
--- a/pkgs/development/libraries/audio/rtmidi/default.nix
+++ b/pkgs/development/libraries/audio/rtmidi/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, autoconf, automake, libtool, libjack2, alsaLib, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  version = "2.1.1";
+  version = "3.0.0";
   name = "rtmidi-${version}";
 
   src = fetchFromGitHub {
     owner = "thestk";
     repo = "rtmidi";
-    rev = "${version}";
+    rev = "v${version}";
     sha256 = "11pl45lp8sq5xkpipwk622w508nw0qcxr03ibicqn1lsws0hva96";
   };
 
@@ -16,9 +16,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     ./autogen.sh --no-configure
-    ./configure
   '';
 
+  configureFlags = [ "--with-alsa" "--with-jack" ];
+
   meta = {
     description = "A set of C++ classes that provide a cross platform API for realtime MIDI input/output";
     homepage =  http://www.music.mcgill.ca/~gary/rtmidi/;

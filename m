From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] darcsurl
Date: Thu, 18 Oct 2018 20:43:31 +0000
Message-ID: <48684.patch.7b74bec72bf9@nixpkgs.nixlore.dev>
In-Reply-To: <48684@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684/commits/7b74bec72bf95542e361ece124dd10bacf4d9186
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/jack-tools/default.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
index 41fd148c36fd..70457557b107 100644
--- a/pkgs/tools/audio/jack-tools/default.nix
+++ b/pkgs/tools/audio/jack-tools/default.nix
@@ -1,16 +1,29 @@
-{ stdenv, fetchgit, pkgconfig, libjack2, alsaLib, libGL, libGLU
+{ stdenv, fetchgit, fetchdarcs, pkgconfig, libjack2, alsaLib, libGL, libGLU
 ,freeglut, libsndfile, libsamplerate, liblo, ncurses, libtool, xorg, asciidoc, libxslt, libxml2 }:
 
 stdenv.mkDerivation rec {
   name = "jack-tools-${version}";
   version = "20131226";
 
+  src = fetchdarcs {
+    url = http://rohandrape.net/sw/rju/;
+   sha256 = "1h40hgmw51w2145xfng2dy0r5m5pl6mnl4hhwrajzfxc5g35hs31";
+
+  };
+
+  c-common = fetchdarcs {
+    url = http://rohandrape.net/sw/c-common/;
+sha256 = "1h40hgmw51w2145xfng2dy0r5m5pl6mnl4hhwrajzfxc5g35hs31";
+
+
+  };
+/*
   src = fetchgit {
     url    = https://salsa.debian.org/multimedia-team/jack-tools.git;
     rev    = "6f2a666d6859e7ef764145a73bdd5985ff850173";
     sha256 = "003pnyqbhncal5azf8qznz34mja4ywbgbmfkdfyizz12j4awscw4";
   };
-
+*/
 
 #  nativeBuildInputs = [ pkgconfig ];
  
@@ -39,6 +52,7 @@ stdenv.mkDerivation rec {
 #    "--with-lame-prefix=${lame.lib}"
 #  ];
 
+/*
   buildPhase = ''
     make mk-local-c-common
     make
@@ -60,7 +74,7 @@ stdenv.mkDerivation rec {
   '';
 
  patches = [ ./jack-tools-curses.patch ];
-
+*/
 #  enableParallelBuilding = true;
 
   meta = {

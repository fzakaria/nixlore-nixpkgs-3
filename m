From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opendune: 0.9 version and comments
Date: Sun, 03 Jun 2018 14:35:58 +0000
Message-ID: <41415.patch.7cf5a17ee912@nixpkgs.nixlore.dev>
In-Reply-To: <41415@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415/commits/7cf5a17ee91242d8a369dd6d6ca25c5fa1539aea
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- tested on nixos
---
 pkgs/games/opendune/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/opendune/default.nix b/pkgs/games/opendune/default.nix
index 0c99d6e3a048..7b848086794b 100644
--- a/pkgs/games/opendune/default.nix
+++ b/pkgs/games/opendune/default.nix
@@ -1,5 +1,10 @@
 { stdenv, fetchFromGitHub, SDL, SDL_image, SDL_mixer, binutils }:
 
+# - set the opendune configuration at ~/.config/opendune/opendune.ini:
+#     [opendune]
+#     datadir=/path/to/opendune-data
+# - download dune2 into [datadir] http://www.bestoldgames.net/eng/old-games/dune-2.php
+
 stdenv.mkDerivation rec {
   name = "opendune-${version}";
   version = "0.9";
@@ -7,7 +12,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "OpenDUNE";
     repo = "OpenDUNE";
-    rev = "af3f3239eca1073ac9d621286014fba282c1dc5a";
+    rev = version;
     sha256 = "15rvrnszdy3db8s0dmb696l4isb3x2cpj7wcl4j09pdi59pc8p37";
   };
 
@@ -15,10 +20,6 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -m 555 -D bin/opendune $out/bin/opendune
-    echo 'set the opendune configuration at ~/.config/opendune/opendune.ini:'
-    echo '[opendune]'
-    echo 'datadir=/path/to/opendune-data'
-    echo 'download dune2 into [datadir] http://www.bestoldgames.net/eng/old-games/dune-2.php'
   '';
 
   meta = with stdenv.lib; {

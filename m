From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <deroiste@syslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mednafen: fix src url (sourceforge -> mednafen.fobby.net)
Date: Thu, 03 Sep 2015 12:27:00 +0000
Message-ID: <9635.patch.9ca277d6e601@nixpkgs.nixlore.dev>
In-Reply-To: <9635@nixpkgs.nixlore.dev>
References: <9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9635/commits/9ca277d6e6018d0e7197bbbd3be26c832ea902b7
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also bump the minor version 0.9.38.5 -> 0.9.38.6

(cherry picked from commit 75f880b1d18667e99b3453385460b0d2bf8fe0e7)
---
 pkgs/misc/emulators/mednafen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/mednafen/default.nix b/pkgs/misc/emulators/mednafen/default.nix
index 825968c61631..ba26c44305bd 100644
--- a/pkgs/misc/emulators/mednafen/default.nix
+++ b/pkgs/misc/emulators/mednafen/default.nix
@@ -7,11 +7,11 @@
 stdenv.mkDerivation rec {
 
   name = "mednafen-${version}";
-  version = "0.9.38.5";
+  version = "0.9.38.6";
 
   src = fetchurl {
-    url = "http://downloads.sourceforge.net/project/mednafen/Mednafen/${version}/${name}.tar.bz2";
-    sha256 = "1s1qwwlhkxr0vhzvlc1m0ib9lj7cws3cldm2mbjz4b421nxfdi8h";
+    url = "http://mednafen.fobby.net/releases/files/${name}.tar.bz2";
+    sha256 = "0ivy0vqy1cjd5namn4bdm9ambay6rdccjl9x5418mjyqdhydlq4l";
   };
 
   buildInputs = with stdenv.lib;

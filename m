From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <deroiste@syslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] mednafen: fix src url (sourceforge -> mednafen.fobby.net)
Date: Thu, 28 May 2015 18:01:11 +0000
Message-ID: <8043.patch.0575243db26c@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/0575243db26c7843f69987235aef77e8bceca190
X-GitHub-Login: rushmorem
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

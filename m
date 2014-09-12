From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed quazip default.nix
Date: Fri, 12 Sep 2014 13:09:31 +0000
Message-ID: <4051.patch.8818e63dcdfb@nixpkgs.nixlore.dev>
In-Reply-To: <4051@nixpkgs.nixlore.dev>
References: <4051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4051/commits/8818e63dcdfb1006f1b3bd375b5a4bbe7f63bf8d
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quazip/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index 398e942723be..8899980affa9 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -10,14 +10,14 @@ stdenv.mkDerivation rec {
 
   configurePhase = "cd quazip && qmake quazip.pro";
 
-  installPhase = "INSTALL_ROOT=$out make install";
+  installFlags = "INSTALL_ROOT=$out";
 
   buildInputs = [ zlib qt5 ];
 
   meta = {
-    description = "A Qt/C++ wrapper for Gilles Vollant's ZIP/UNZIP C package (minizip). Provides access to ZIP archives from Qt programs using QIODevice API.";
-    license = [ "GPLv2+" ];
+    description = "Provides access to ZIP archives from Qt programs";
+    license = stdenv.lib.licenses.gpl2Plus;
     homepage = http://quazip.sourceforge.net/;
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    platforms = stdenv.lib.platforms.linux;
   };
 }

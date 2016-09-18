From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] tqtinterface (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:39 +0000
Message-ID: <18715.patch.77969a04a224@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/77969a04a2243a825c86dfdb345c5d826c7c392d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../R14/dependencies/tqtinterface/default.nix | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
index 8bd201511a83..75d991ef0ab6 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqtinterface/default.nix
@@ -1,26 +1,30 @@
-{ stdenv, fetchurl, cmake, coreutils, which, libuuid, tqt3, mesa }:
+{ stdenv, fetchurl, cmake, coreutils, which, libuuid, mesa, tde }:
 
+let baseName = "tqtinterface"; in
+with stdenv.lib;
 stdenv.mkDerivation rec {
 
-  name = "tqtinterface-${version}";
-  version = "${majorVer}.${minorVer}";
-  majorVer = "R14.0";
-  minorVer = "3";
+  name = "${baseName}-${version}";
+  srcName = "${baseName}-R${version}";
+  version = "${majorVer}.${minorVer}.${patchVer}";
+  majorVer = "14";
+  minorVer = "0";
+  patchVer = "4";
 
   src = fetchurl {
-    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
-    sha256 = "14kxq7nlkalgmlxpijs78fr0zr2ha9xykzqfbr7lh3zn0r79k5a3";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "0ygxqdbqbp6kya4r425702n6z4cqfb4rra0aai8vqpcm6cz2jri9";
   };
 
-  buildInputs = [ cmake coreutils which ];
-  propagatedBuildInputs = [ tqt3 mesa libuuid ];
+  nativeBuildInputs = [ cmake coreutils which ];
+  propagatedBuildInputs = [ mesa libuuid tde.tqt3 ];
   setupHook = ./setup-hook.sh;
 
   cmakeFlags = [
     "-DQT_VERSION=3"
-    "-DQT_PREFIX_DIR=${tqt3}"
-    "-DQT_INCLUDE_DIR=${tqt3}/include"
-    "-DMOC_EXECUTABLE=${tqt3}/bin/tqmoc" ];
+    "-DQT_PREFIX_DIR=${tde.tqt3}"
+    "-DQT_INCLUDE_DIR=${tde.tqt3}/include"
+    "-DMOC_EXECUTABLE=${tde.tqt3}/bin/tqmoc" ];
 
   preConfigure = ''
     cd tqtinterface

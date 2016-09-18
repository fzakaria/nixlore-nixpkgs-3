From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] libart-lgpl (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:44 +0000
Message-ID: <18715.patch.3802f05a91d2@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/3802f05a91d28b72caeba2c1d4da751deb148d2c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../R14/dependencies/libart-lgpl/default.nix  | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
index 9204e375375e..99ce8a8a60a1 100644
--- a/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/libart-lgpl/default.nix
@@ -1,26 +1,29 @@
 { stdenv, fetchurl, pkgconfig }:
 
+let baseName = "libart-lgpl"; in
 with stdenv.lib;
 stdenv.mkDerivation rec {
 
-  name = "libart-lgpl-${version}";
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
-    sha256 = "0gnzdml05ggc95cv069in72glagmn98bs10lyhmvh8k1snxqdj6h";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "0hz7zr8g5sc06f5ayz91rk4144sdn4m36vrpzv6gl05nq37q27d0";
   };
 
-  buildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig ];
 
   configureFlags = ''
     --enable-ansi
   '';
 
   preConfigure = ''
-    cd libart-lgpl
+    cd ${baseName}
   '';
 
   meta = with stdenv.lib;{

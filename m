From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] avahi-tqt (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:45 +0000
Message-ID: <18715.patch.076ade877ab3@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/076ade877ab3fa01226622dafd3a01847921a6d0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../R14/dependencies/avahi-tqt/default.nix    | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix
index 850e697f3bca..d0b92ca072ee 100644
--- a/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix
@@ -1,16 +1,20 @@
 { stdenv, fetchurl, pkgconfig, cmake
 , nssmdns, avahi, tde }:
 
-stdenv.mkDerivation rec{
+let baseName = "avahi-tqt"; in
+with stdenv.lib;
+stdenv.mkDerivation rec {
 
-  name = "avahi-tqt-${version}";
-  version = "${majorVer}.${minorVer}";
-  majorVer = "R14";
-  minorVer = "0.3";
+  name = "${baseName}-${version}";
+  srcName = "${baseName}-R${version}";
+  version = "${majorVer}.${minorVer}.${patchVer}";
+  majorVer = "14";
+  minorVer = "0";
+  patchVer = "4";
 
   src = fetchurl {
-    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
-    sha256 = "1g56mcjg6pqhlljxj6m1b0iv7jg7s22fqjl36r0i7bkgdxz8lbwm";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "179cd6c85v7h7m7dz0rm4n4jmqrqsi2n1ylgaaqps3gr8fm0w2z6";
   };
 
   nativeBuildInputs = [ pkgconfig cmake ];
@@ -18,7 +22,7 @@ stdenv.mkDerivation rec{
   buildInputs = [ nssmdns avahi tde.tqtinterface ];
 
   preConfigure = ''
-    cd avahi-tqt
+    cd ${baseName}
   '';
 
   meta = with stdenv.lib;{

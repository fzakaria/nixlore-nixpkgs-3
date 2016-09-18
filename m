From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] dbus-1-tqt (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:42 +0000
Message-ID: <18715.patch.5fcbaed12d35@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/5fcbaed12d35698ae8f052afe88db48e9997088a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../R14/dependencies/dbus-1-tqt/default.nix   | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
index 876552610141..0fc118926c72 100644
--- a/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-1-tqt/default.nix
@@ -1,22 +1,28 @@
-{ stdenv, fetchurl, cmake, pkgconfig, dbus
-, tqtinterface }:
+{ stdenv, fetchurl, cmake, pkgconfig
+, dbus, tde }:
 
-stdenv.mkDerivation rec{
+let baseName = "dbus-1-tqt"; in
+with stdenv.lib;
+stdenv.mkDerivation rec {
 
-  name = "dbus-1-tqt-${version}";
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
-    sha256 = "1badq4x7lflgdwp8155ljv6f2wr5byy899lpg6ca6s2p3rmd4jjm";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "1l96pw9nj47qgv2gkc5khi5zgpj3jhf3nv1ir55harcq9nspq6ri";
   };
   
-  buildInputs = [ cmake pkgconfig ];
-  propagatedBuildInputs = [ dbus tqtinterface ];
+  nativeBuildInputs = [ cmake pkgconfig ];
+  propagatedBuildInputs = [ dbus tde.tqtinterface ];
 
-  preConfigure = "cd dbus-1-tqt";
+  preConfigure = ''
+    cd ${baseName}
+  '';
 
   meta = with stdenv.lib;{
     description = "A backport of Harald Fernengel's Qt4 D-bus bindings";

From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] dbus-tqt (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:41 +0000
Message-ID: <18715.patch.4d7ed1f230a9@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/4d7ed1f230a991460f0961ceb1b4ba7682eb59e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tde/R14/dependencies/dbus-tqt/default.nix | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
index 2bc949c57b79..ec796092b4fc 100644
--- a/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/dbus-tqt/default.nix
@@ -1,21 +1,27 @@
-{ stdenv, fetchurl, pkgconfig, cmake, dbus-1-tqt }:
+{ stdenv, fetchurl, pkgconfig, cmake, tde }:
 
-stdenv.mkDerivation rec{
+let baseName = "dbus-tqt"; in
+with stdenv.lib;
+stdenv.mkDerivation rec {
 
-  name = "dbus-tqt-${version}";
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
-    sha256 = "13l2ah204y5bbp7zpqgpsis3abvpkayqq38r30dnm5nn6vg7d9zb";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "05q0i918si3q7z3ghjrzmc6npm2f0arzqh295qm19bl0p6ihncgz";
   };
 
-  buildInputs = [ pkgconfig cmake ];
-  propagatedBuildInputs = [ dbus-1-tqt ];
+  nativeBuildInputs = [ pkgconfig cmake ];
+  propagatedBuildInputs = [ tde.dbus-1-tqt ];
 
-  preConfigure = "cd dbus-tqt";
+  preConfigure = ''
+    cd ${baseName}
+  '';
 
   meta = with stdenv.lib;{
     description = "D-Bus API bindings for TDE";

From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] tqca-tls (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:43 +0000
Message-ID: <18715.patch.0ca9eca7de8a@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/0ca9eca7de8a6d4691e7d8d31b0b9b6f64870278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tde/R14/dependencies/tqca-tls/default.nix | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix b/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix
index 1f5481eba2fe..cd7a3d06d6d7 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqca-tls/default.nix
@@ -1,27 +1,33 @@
 { stdenv, fetchurl, pkgconfig
 , openssl, tqtinterface, tqt3 }:
 
-stdenv.mkDerivation rec{
+let baseName = "tqca-tls"; in
+with stdenv.lib;
+stdenv.mkDerivation rec {
 
-  name = "tqca-tls-${version}";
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
-    sha256 = "0ihbrn997w0sh2lxjikkc054igshp3x411kz899dpabrs9cq3n42";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "09ra6qk27x1d2s8d0l71a59rwrp6xwhw4wwdsvm8z7f2dqz12ipz";
   };
   
-  buildInputs = [ pkgconfig ];
-  propagatedBuildInputs = [ openssl tqtinterface ];
+  nativeBuildInputs = [ pkgconfig ];
+  propagatedBuildInputs = [ openssl tde.tqtinterface ];
 
   patchPhase = ''
-    sed -i -e "s|/usr/include/tqt|${tqtinterface}/include/tqt|" tqca-tls/configure
-    sed -i -e '/for p in/ s|/usr|/FAIL|g' tqca-tls/configure
+    sed -i -e "s|/usr/include/tqt|${tde.tqtinterface}/include/tqt|" ${baseName}/configure
+    sed -i -e '/for p in/ s|/usr|/FAILURE|g' ${baseName}/configure
   '';
 
-  preConfigure = "cd tqca-tls";
+  preConfigure = ''
+    cd ${baseName}
+  '';
 
   dontAddPrefix = true;
   configureFlags = "--debug --qtdir=${tqt3} --with-openssl-inc=${openssl.dev}/include --with-openssl-lib=${openssl.out}/lib";

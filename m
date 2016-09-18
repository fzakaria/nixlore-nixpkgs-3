From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] arts (tde): 14.0.3 -> 14.0.4
Date: Sun, 18 Sep 2016 02:15:40 +0000
Message-ID: <18715.patch.72bf73b592b2@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/72bf73b592b20fa5602fb8f5e63f6473829ed039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tde/R14/dependencies/arts/default.nix     | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/tde/R14/dependencies/arts/default.nix b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
index ac213730baac..fdc449972cb2 100644
--- a/pkgs/desktops/tde/R14/dependencies/arts/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/arts/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, cmake
 , glib, pcre, libtool, libogg, libvorbis
-, tqtinterface
+, tde
 , audiofileSupport ? true, audiofile ? null
 , lameSupport ? true, lame ? null
 , libmadSupport ? true, libmad ? null
@@ -18,23 +18,27 @@ assert libmp3spltSupport  -> (libmp3splt != null);
 assert mpdSupport         -> (mpd != null);
 assert vorbisToolsSupport -> (vorbisTools != null);
 assert alsaSupport        -> (alsaLib != null);
-assert jack2Support     -> (jack2Full != null);
+assert jack2Support       -> (jack2Full != null);
 
+let baseName = "arts"; in
 with stdenv.lib;
 stdenv.mkDerivation rec {
 
-  name = "arts-${version}";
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
-    sha256 = "0hh7gkyi5q6r5siz41fr5557zqgxlqja9c8yzyxvq2hgsrdh4883";
+    url = "mirror://tde/R${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "13x5bk093yxr96br1x8wd0a5s00ikjvsmwz6agwmc667sw0a290v";
   };
 
-  buildInputs = [ pkgconfig cmake libtool glib pcre ];
-  propagatedBuildInputs = [ libogg libvorbis tqtinterface ]
+  nativeBuildInputs = [ pkgconfig cmake libtool ];
+  buildInputs = [ glib pcre ];
+  propagatedBuildInputs = [ libogg libvorbis tde.tqtinterface ]
     ++ optional audiofileSupport audiofile
     ++ optional lameSupport lame
     ++ optional libmadSupport libmad
@@ -55,7 +59,7 @@ stdenv.mkDerivation rec {
   '';
 
   preConfigure = ''
-    cd arts
+    cd ${baseName}
   '';
 
   # It doesn't find libmcop.so library without that 'hack'

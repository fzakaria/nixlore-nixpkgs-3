From: "nawal husnoo" <nawal@husnoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] this builds simavr
Date: Sun, 26 Feb 2017 16:46:51 +0000
Message-ID: <23220.patch.43525535c6c7@nixpkgs.nixlore.dev>
In-Reply-To: <23220@nixpkgs.nixlore.dev>
References: <23220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23220/commits/43525535c6c72ca0bc33b67f6c86b425ab3058db
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/avr/simulavr/default.nix | 56 +++++++++++++++--------
 1 file changed, 37 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/avr/simulavr/default.nix b/pkgs/development/avr/simulavr/default.nix
index 82795554bfd4..6ed30ccc29cd 100644
--- a/pkgs/development/avr/simulavr/default.nix
+++ b/pkgs/development/avr/simulavr/default.nix
@@ -1,26 +1,44 @@
-{ stdenv, fetchurl, python, doxygen, tcl, tk, binutils }:
+# /nix/store/151ypclwwxg67zq7in39476agy6njmrb-simavr-1.3/bin/simavr
+# 
+
+{ stdenv, fetchFromGitHub, avrgcclibc, libelf, which, git, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "simulavr";
+  name = "simavr-${version}";
+  version = "1.3";
+  enableParallelBuilding = true;
 
-  src = fetchurl {
-    url = "http://download.savannah.nongnu.org/releases/simulavr/simulavr-1.0.0.tar.gz";
-    sha256 = "39d93faa3eeae2bee15f682dd6a48fb4d4366addd12a2abebb04c99f87809be7";
+  src = fetchFromGitHub {
+    owner = "buserror";
+    repo = "simavr";
+    rev = "51d5fa69f9bc3d62941827faec02f8fbc7e187ab";
+    sha256 = "0k8xwzw9i6xsmf98q43fxhphq0wvflvmzqma1n4jd1ym9wi48lfx";
   };
 
-  configureFlags = [
-    "--enable-python"
-    "--enable-doxygen-doc"
-    "--enable-tcl"
-    "--with-bfd=${binutils}/lib/libbfd.la"
-  ];
-  
-  buildInputs = [ python doxygen tcl tk binutils];
-
-  meta = {
-    description = "";
-    homepage    = http://www.nongnu.org/simulavr/;
-    license     = stdenv.lib.licenses.gpl2;
-    platforms   = stdenv.lib.platforms.all;
+  buildFlags = "AVR_ROOT=${avrgcclibc}/avr SIMAVR_VERSION=${version}";
+  installFlags = buildFlags + " DESTDIR=$(out)";
+
+  postFixup = stdenv.lib.optional (!stdenv.isDarwin) ''
+    target="$out/bin/simavr"
+    patchelf --set-rpath "$(patchelf --print-rpath "$target"):$out/lib" "$target"
+  '';
+
+  buildInputs = [ which git avrgcclibc libelf pkgconfig  ];
+
+  preBuild = ''
+  pwd
+  rm -r tests/*
+  echo "all: ;" > tests/Makefile
+  rm -r examples/*
+  echo "all: ;" > examples/Makefile
+''  ;
+
+
+  meta = with stdenv.lib; {
+    description = "A lean and mean Atmel AVR simulator for Linux";
+    homepage    = https://github.com/buserror/simavr;
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ goodrone ];
   };
+
 }

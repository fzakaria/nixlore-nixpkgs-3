From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] i7z: no longer build the Qt4 GUI
Date: Sun, 31 Dec 2017 09:46:43 +0000
Message-ID: <33239.patch.0c247ce7e456@nixpkgs.nixlore.dev>
In-Reply-To: <33239@nixpkgs.nixlore.dev>
References: <33239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33239/commits/0c247ce7e4568f9e7b2d40770132774a13ae4eca
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/i7z/default.nix | 41 +++++++++++---------------
 1 file changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/os-specific/linux/i7z/default.nix b/pkgs/os-specific/linux/i7z/default.nix
index 6d0c5ae82bcc..784030e9ab75 100644
--- a/pkgs/os-specific/linux/i7z/default.nix
+++ b/pkgs/os-specific/linux/i7z/default.nix
@@ -1,36 +1,31 @@
-{ stdenv, fetchurl, qt4, ncurses }:
+{ stdenv, fetchFromGitHub, ncurses }:
 
 stdenv.mkDerivation rec {
-  name = "i7z-0.27.2";
+  name = "i7z-93";
 
-  src = fetchurl {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/i7z/${name}.tar.gz";
-    sha256 = "1wa7ix6m75wl3k2n88sz0x8cckvlzqklja2gvzqfw5rcfdjjvxx7";
+  src = fetchFromGitHub {
+    owner  = "ajaiantilal";
+    repo   = "i7z";
+    rev    = "5023138d7c35c4667c938b853e5ea89737334e92";
+    sha256 = "0z0aqj79cbwwx3q600nwf3nixgihvcngrgkcn1xw6wpl9rpxpzjk";
   };
 
-  buildInputs = [ qt4 ncurses ];
+  # The GUI is qt4 only so we do not build it as qt4 is deprecated
 
-  buildPhase = ''
-    make
-    cd GUI
-    qmake
-    make clean
-    make
-    cd ..
-  '';
+  buildInputs = [ ncurses ];
+
+  enableParallelBuilding = true;
 
-  installPhase = ''
-    mkdir -p $out/sbin
-    make install prefix=$out
-    install -Dm755 GUI/i7z_GUI $out/sbin/i7z-gui
+  postPatch = ''
+    sed -i Makefile -e "s,^prefix.*,prefix = $out,"
   '';
 
-  meta = {
-    description = "A better i7 (and now i3, i5) reporting tool for Linux";
+  meta = with stdenv.lib; {
+    description = "A better i3, i5 and i7 reporting tool for Linux";
     homepage = https://github.com/ajaiantilal/i7z;
     repositories.git = https://github.com/ajaiantilal/i7z.git;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = [ stdenv.lib.maintainers.bluescreen303 ];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ bluescreen303 ];
+    platforms = platforms.linux;
   };
 }

From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Tcl: 8.5.15 -> 8.6.4
Date: Mon, 13 Apr 2015 01:41:09 +0000
Message-ID: <7353.patch.d3e65944cd1a@nixpkgs.nixlore.dev>
In-Reply-To: <7353@nixpkgs.nixlore.dev>
References: <7353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7353/commits/d3e65944cd1a65d9c8b32f0c79617f8f21336e02
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/default.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/default.nix b/pkgs/development/interpreters/tcl/default.nix
index c9a0fd7546fa..a0018d2bcccf 100644
--- a/pkgs/development/interpreters/tcl/default.nix
+++ b/pkgs/development/interpreters/tcl/default.nix
@@ -1,27 +1,31 @@
 { stdenv, fetchurl }:
 
-stdenv.mkDerivation {
-  name = "tcl-8.5.15";
+with stdenv.lib;
+stdenv.mkDerivation rec{
+  srcName = "tcl${version}-src";
+  name = "tcl-${version}";
+  version = "8.6.4";
 
   src = fetchurl {
-    url = mirror://sourceforge/tcl/tcl8.5.15-src.tar.gz;
-    sha256 = "0kl8lbfwy4v4q4461wjmva95h0pgiprykislpw4nnpkrc7jalkpj";
+    url = "mirror://sourceforge/tcl/Tcl/${version}/${srcName}.tar.gz";
+    sha256 = "13cwa4bc85ylf5gfj9vk182lvgy60qni3f7gbxghq78wk16djvly";
   };
 
   preConfigure = "cd unix";
 
   postInstall = ''
     make install-private-headers
-    ln -s $out/bin/tclsh8.5 $out/bin/tclsh
+    ln -s $out/bin/tclsh8.6 $out/bin/tclsh
   '';
   
   meta = {
-    description = "The Tcl scription language";
+    description = "The Tcl scripting language";
     homepage = http://www.tcl.tk/;
-    license = stdenv.lib.licenses.tcltk;
+    maintainers = [ maintainers.AndersonTorres ];
+    license = licenses.tcltk;
   };
   
   passthru = {
-    libdir = "lib/tcl8.5";
+    libdir = "lib/tcl8.6";
   };
 }

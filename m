From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/83] xchm: cleanup, pin to wxGTK28
Date: Thu, 12 Apr 2018 15:56:08 +0000
Message-ID: <38858.patch.cfb4418b3deb@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/cfb4418b3debe5d451d6167fb9ba1118cc2649b8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xchm/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/xchm/default.nix b/pkgs/applications/misc/xchm/default.nix
index 74c9c807b81e..715ac99a9bd8 100644
--- a/pkgs/applications/misc/xchm/default.nix
+++ b/pkgs/applications/misc/xchm/default.nix
@@ -1,21 +1,23 @@
-{stdenv, fetchurl, wxGTK, chmlib}:
+{ stdenv, fetchurl, wxGTK28, chmlib }:
+
+stdenv.mkDerivation rec {
+  name = "xchm-${version}";
+  version = "1.23";
 
-stdenv.mkDerivation {
-  name = "xchm-1.23";
   src = fetchurl {
-    url = mirror://sourceforge/xchm/xchm-1.23.tar.gz;
+    url = "mirror://sourceforge/xchm/${name}.tar.gz";
     sha256 = "0qn0fyxcrn30ndq2asx31k0qkx3grbm16fb1y580wd2gjmh5r3wg";
   };
-  buildInputs = [wxGTK chmlib];
+  buildInputs = [ wxGTK28 chmlib ];
 
   postConfigure = ''
-    export NIX_LDFLAGS="$NIX_LDFLAGS $(${wxGTK}/lib/wx/config/* --libs | sed -e s@-pthread@@)"
-    echo $NIX_LDFLAGS
+    export NIX_LDFLAGS="$NIX_LDFLAGS $(${wxGTK28}/lib/wx/config/* --libs | sed -e s@-pthread@@)"
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A viewer for Microsoft HTML Help files";
     homepage = http://xchm.sourceforge.net;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
+    licenses = licenses.gpl2;
   };
 }

From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vde2: compile with 64-bit inode support
Date: Fri, 02 Oct 2015 11:51:57 +0000
Message-ID: <10181.patch.9c1fd838a748@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181/commits/9c1fd838a748a62e8b6da85c7fe03dbafab77901
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/vde2/default.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/vde2/default.nix b/pkgs/tools/networking/vde2/default.nix
index 72a31262e26f..40fe981593af 100644
--- a/pkgs/tools/networking/vde2/default.nix
+++ b/pkgs/tools/networking/vde2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, libpcap, python }:
+{ stdenv, fetchurl, openssl, libpcap, python, autoreconfHook }:
 
 stdenv.mkDerivation rec {
   name = "vde2-2.3.2";
@@ -8,7 +8,24 @@ stdenv.mkDerivation rec {
     sha256 = "14xga0ib6p1wrv3hkl4sa89yzjxv7f1vfqaxsch87j6scdm59pr2";
   };
 
-  buildInputs = [ openssl libpcap python ];
+  buildInputs = [ openssl libpcap python autoreconfHook ];
+
+  # Fixes:
+  # Cannot resolve ctl dir path '...': Value too large for defined data type
+  # Do not apply to vdetaplib
+
+  postPatch = ''
+    for f in $(find . -name Makefile.am); do
+      if echo $f|grep -q vdetaplib; then
+        continue
+      fi
+
+      sed \
+        -e 's/AM_CPPFLAGS =/AM_CPPFLAGS = -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE/' \
+        -e 's/AM_CFLAGS =/AM_CFLAGS = -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE/' \
+        -i $f
+    done
+  '';
 
   meta = {
     homepage = http://vde.sourceforge.net/;

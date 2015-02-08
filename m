From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] xosd: update from 2.2.12 to 2.2.14 and added meta information
Date: Sun, 08 Feb 2015 19:22:52 +0000
Message-ID: <6237.patch.288ed0cfa000@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/288ed0cfa0003966588213a7ef183f755e581165
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/xosd/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/xosd/default.nix b/pkgs/misc/xosd/default.nix
index 54538be84b41..b7ab6c9a0fec 100644
--- a/pkgs/misc/xosd/default.nix
+++ b/pkgs/misc/xosd/default.nix
@@ -1,19 +1,21 @@
 { stdenv, fetchurl, libX11, libXext, libXt, xextproto, xproto }:
 
 stdenv.mkDerivation rec {
-  pname = "xosd";
-  version = "2.2.12";
-
-  name = "${pname}-${version}";
+  name = "xosd-${version}";
+  version = "2.2.14";
 
   src = fetchurl {
-    url = "http://ignavus.net/${name}.tar.gz";
-    sha256 = "7d4ae8e1a6dbd7743af3b1cdc85144e2de26abe6daec25f4bd74bf311774df08";
+    url = "mirror://sourceforge/libxosd/${name}.tar.gz";
+    sha256 = "025m7ha89q29swkc7s38knnbn8ysl24g2h5s7imfxflm91psj7sg";
   };
 
   buildInputs = [ libX11 libXext libXt xextproto xproto ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Displays text on your screen";
+    homepage = http://sourceforge.net/projects/libxosd;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pSub ];
   };
 }

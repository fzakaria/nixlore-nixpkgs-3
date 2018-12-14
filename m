From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qtbitcointrader: cleanup
Date: Fri, 14 Dec 2018 16:21:29 +0000
Message-ID: <52077.patch.427f10a19311@nixpkgs.nixlore.dev>
In-Reply-To: <52077@nixpkgs.nixlore.dev>
References: <52077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52077/commits/427f10a1931127e55d721b4181fce42408dee70d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtbitcointrader/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/qtbitcointrader/default.nix b/pkgs/applications/misc/qtbitcointrader/default.nix
index 376823777093..68c94625a835 100644
--- a/pkgs/applications/misc/qtbitcointrader/default.nix
+++ b/pkgs/applications/misc/qtbitcointrader/default.nix
@@ -1,14 +1,12 @@
-{ stdenv, fetchurl, qt5 }:
+{ stdenv, fetchzip, qt5 }:
 
-let
-  version = "1.40.30";
-in
 stdenv.mkDerivation {
   name = "qtbitcointrader-${version}";
+  version = "1.40.30";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/JulyIGHOR/QtBitcoinTrader/archive/v${version}.tar.gz";
-    sha256 = "1g85msnw73jcb021aac4j717vsppganfqamk1arz4w518ajacgky";
+    sha256 = "0xbgdmwb8d3lrddcnx2amfsknd3g408f5gy5mdydcm3vqqfi9a0c";
   };
 
   buildInputs = [ qt5.qtbase qt5.qtmultimedia qt5.qtscript ];
@@ -28,7 +26,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib;
     { description = "Bitcoin trading client";
       homepage = https://centrabit.com/;
-      license = licenses.lgpl3;
+      license = licenses.gpl3;
       platforms = qt5.qtbase.meta.platforms;
       maintainers = [ maintainers.ehmry ];
     };

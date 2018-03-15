From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "splix: move to DRVs over PPDs"
Date: Thu, 15 Mar 2018 16:46:27 +0000
Message-ID: <37122.patch.3369c0da5e3e@nixpkgs.nixlore.dev>
In-Reply-To: <37122@nixpkgs.nixlore.dev>
References: <37122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37122/commits/3369c0da5e3e99714e4b93031d60122dd8084eab
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/splix/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/cups/drivers/splix/default.nix b/pkgs/misc/cups/drivers/splix/default.nix
index 53e8a662697d..2cdaca8d7832 100644
--- a/pkgs/misc/cups/drivers/splix/default.nix
+++ b/pkgs/misc/cups/drivers/splix/default.nix
@@ -1,9 +1,7 @@
-{ stdenv, fetchsvn, cups, zlib, jbigkit }:
-
+{ stdenv, fetchsvn, fetchurl, cups, zlib }:
 let rev = "315"; in
 stdenv.mkDerivation rec {
   name = "splix-svn-${rev}";
-
   src = fetchsvn {
     # We build this from svn, because splix hasn't been in released in several years
     # although the community has been adding some new printer models.
@@ -13,17 +11,12 @@ stdenv.mkDerivation rec {
   };
 
   preBuild = ''
-    makeFlags="$makeFlags CUPSFILTER=$out/lib/cups/filter CUPSDRV=$out/share/cups/drv"
+    makeFlags="V=1 DISABLE_JBIG=1 CUPSFILTER=$out/lib/cups/filter CUPSPPD=$out/share/cups/model"
   '';
 
-  buildFlags = [ "drv" "all" ];
-
-  makeFlags = [ "DRV_ONLY=1" ];
-
-  buildInputs = [ cups zlib jbigkit ];
+  buildInputs = [cups zlib];
 
   meta = {
-    description = "CUPS drivers for SPL (Samsung Printer Language) printers";
     homepage = http://splix.sourceforge.net;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.peti ];

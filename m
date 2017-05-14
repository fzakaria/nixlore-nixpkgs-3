From: "David Waern" <david.waern@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samsung-unified-linux-drive: Fix sane driver by patching rpaths
Date: Sun, 14 May 2017 14:49:59 +0000
Message-ID: <25779.patch.99ecc571a58f@nixpkgs.nixlore.dev>
In-Reply-To: <25779@nixpkgs.nixlore.dev>
References: <25779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25779/commits/99ecc571a58f7ddf23369648f745385b9558609b
X-GitHub-Login: waern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/samsung/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/samsung/default.nix b/pkgs/misc/cups/drivers/samsung/default.nix
index 26bd771e023a..e555648b7160 100644
--- a/pkgs/misc/cups/drivers/samsung/default.nix
+++ b/pkgs/misc/cups/drivers/samsung/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, glibc, cups, libusb, ghostscript }:
+{ stdenv, fetchurl, glibc, cups, libusb, libxml2, ghostscript }:
 
 let
 
@@ -18,6 +18,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     cups
     libusb
+    libxml2
   ];
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
@@ -77,6 +78,8 @@ in stdenv.mkDerivation rec {
 
   patchelf --set-rpath "$out/lib:${stdenv.lib.getLib cups}/lib" "$out/lib/libscmssc.so"
 
+  patchelf --set-rpath "$out/lib:${libxml2.out}/lib:${libusb.out}/lib" "$out/lib/sane/libsane-smfp.so.1.0.1"
+
   ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
 
   '';

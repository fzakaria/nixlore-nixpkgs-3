From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update fuse-exfat 1.0.1 -> 1.1.0
Date: Mon, 26 Jan 2015 03:07:47 +0000
Message-ID: <5972.patch.3ea2b48fe62a@nixpkgs.nixlore.dev>
In-Reply-To: <5972@nixpkgs.nixlore.dev>
References: <5972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5972/commits/3ea2b48fe62abfde5453bd47ae4309abf6e96bdb
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuse-exfat/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/fuse-exfat/default.nix b/pkgs/tools/filesystems/fuse-exfat/default.nix
index 093b01bb1417..983228e9de51 100644
--- a/pkgs/tools/filesystems/fuse-exfat/default.nix
+++ b/pkgs/tools/filesystems/fuse-exfat/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, pkgconfig, fuse, scons }:
 
 stdenv.mkDerivation rec {
-  name = "fuse-exfat-1.0.1";
+  name = "fuse-exfat-1.1.0";
 
   src = fetchurl {
-    url = "http://exfat.googlecode.com/files/${name}.tar.gz";
-    sha256 = "0n27hpi45lj9hpi7k8d7npiwyhasf1v832g7ckpknd6lnyhipb0j";
+    sha256 = "0glmgwrf0nv09am54i6s35ksbvrywrwc51w6q32mv5by8475530r";
+    url = "https://docs.google.com/uc?export=download&id=0B7CLI-REKbE3VTdaa0EzTkhYdU0";
+    name = "${name}.tar.gz";
   };
 
   buildInputs = [ pkgconfig fuse scons ];
@@ -19,11 +20,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ":";
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://code.google.com/p/exfat/;
     description = "A FUSE-based filesystem that allows read and write access to exFAT devices";
-    platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.gpl2;
+    platforms = with platforms; linux;
+    license = with licenses; gpl2Plus;
+    maintainers = with maintainers; [ nckx ];
   };
 }
 

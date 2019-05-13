From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Disable tests
Date: Mon, 13 May 2019 05:52:27 +0000
Message-ID: <61430.patch.f3a72da9c03e@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/f3a72da9c03e772fcd3a009fe59892b3e2ccd7c4
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most tests require network use and/or locally-installed databases.
---
 pkgs/applications/science/biology/blast/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index 1112c52fccef..6260245731b4 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, bzip2, boost168, perl, cpio, gawk, coreutils }:
+{ stdenv, fetchurl, zlib, bzip2, perl, cpio, gawk, coreutils }:
 
 stdenv.mkDerivation rec {
   pname = "blast";
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
-  buildInputs = [ coreutils gawk zlib boost168 bzip2 cpio ];
+  buildInputs = [ coreutils gawk zlib bzip2 cpio ];
   hardeningDisable = [ "format" ];
 
   patches = [ ./no_slash_bin.patch ];
@@ -85,7 +85,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # Many tests require either network access or locally available databases
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = ''Basic Local Alignment Search Tool (BLAST) finds regions of

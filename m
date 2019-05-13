From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] blast: downgrade boost
Date: Mon, 13 May 2019 05:52:26 +0000
Message-ID: <61430.patch.801aa76cefbb@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/801aa76cefbb7883ea6feebdd3e6e16345f2adef
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions cause errors in the unit_test module
---
 pkgs/applications/science/biology/blast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index b7eb887aa360..1112c52fccef 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, bzip2, boost, perl, cpio, gawk, coreutils }:
+{ stdenv, fetchurl, zlib, bzip2, boost168, perl, cpio, gawk, coreutils }:
 
 stdenv.mkDerivation rec {
   pname = "blast";
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
-  buildInputs = [ coreutils gawk zlib boost bzip2 cpio ];
+  buildInputs = [ coreutils gawk zlib boost168 bzip2 cpio ];
   hardeningDisable = [ "format" ];
 
   patches = [ ./no_slash_bin.patch ];

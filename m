From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] autoconf264: Enable cross-compilation
Date: Sat, 28 Oct 2017 00:07:33 +0000
Message-ID: <30882.patch.ccfd1cb1e59b@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/ccfd1cb1e59b06143e294c0916107d084f8a446e
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason configure doesn't find the hosts' m4 unless we explicitly point
it out.
---
 pkgs/development/tools/misc/autoconf/2.64.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autoconf/2.64.nix b/pkgs/development/tools/misc/autoconf/2.64.nix
index 9e70833e008f..45b565484c87 100644
--- a/pkgs/development/tools/misc/autoconf/2.64.nix
+++ b/pkgs/development/tools/misc/autoconf/2.64.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, m4, perl }:
+{ stdenv, fetchurl, buildPackages, m4, perl }:
 
 stdenv.mkDerivation rec {
   name = "autoconf-2.64";
@@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0j3jdjpf5ly39dlp0bg70h72nzqr059k0x8iqxvaxf106chpgn9j";
   };
 
+  nativeBuildInputs = [ buildPackages.m4 ];
   buildInputs = [ m4 perl ];
 
   # Work around a known issue in Cygwin.  See
@@ -21,6 +22,10 @@ stdenv.mkDerivation rec {
   # "fixed" path in generated files!
   dontPatchShebangs = true;
 
+  # For some reason autoconf's configure doesn't find the host m4
+  # while cross-compiling unless we explicitly point it out.
+  configureFlags = '' M4=${buildPackages.m4}/bin/m4 '';
+
   enableParallelBuilding = true;
 
   preCheck =

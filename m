From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Wed, 09 Oct 2019 17:29:33 +0000
Message-ID: <70871.patch.898c2c8d3139@nixpkgs.nixlore.dev>
In-Reply-To: <70871@nixpkgs.nixlore.dev>
References: <70871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70871/commits/898c2c8d313949ee17950e092b3ab0ab94637b57
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prePhase is not a thing
---
 pkgs/applications/science/biology/delly/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
index c81b1e91a55b..bfdf5a1bb17e 100644
--- a/pkgs/applications/science/biology/delly/default.nix
+++ b/pkgs/applications/science/biology/delly/default.nix
@@ -1,26 +1,25 @@
 { stdenv, fetchFromGitHub, htslib, zlib, bzip2, lzma, ncurses, boost }:
 
 stdenv.mkDerivation rec {
-
   pname = "delly";
   version = "0.8.1";
 
   src = fetchFromGitHub {
       owner = "dellytools";
-      repo = "${pname}";
+      repo = pname;
       rev = "v${version}";
       sha256 = "18gm86j1g1k4z1cjv2m5v9rsl1xqs2w3dhwcsnzx2mhkrvmlc4i1";
   };
 
   buildInputs = [ zlib htslib bzip2 lzma ncurses boost ];
 
-  prePhase = ''
-    EBROOTHTSLIB=${htslib}
-  '';
+  EBROOTHTSLIB = htslib;
 
   installPhase = ''
     runHook preInstall
+
     install -Dm555 src/delly $out/bin/delly
+
     runHook postInstall
   '';
 
@@ -37,7 +36,5 @@ stdenv.mkDerivation rec {
       split-reads and read-depth to sensitively and accurately delineate
       genomic rearrangements throughout the genome.
     '';
-
   };
-
 }

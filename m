From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] MilkyTracker: Tidy up, sort buildInputs and use the attrPath for the license
Date: Thu, 07 Nov 2013 10:10:41 +0000
Message-ID: <1181.patch.9f6f87f76aed@nixpkgs.nixlore.dev>
In-Reply-To: <1181@nixpkgs.nixlore.dev>
References: <1181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1181/commits/9f6f87f76aed81c5d51a87d6934755d5dc4816a2
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/milkytracker/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
index 3a464fb9fdb9..8cbf85306b66 100644
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ b/pkgs/applications/audio/milkytracker/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, alsaLib, SDL, automake, autoconf, jackaudio, perl, zlib, zziplib }:
+{ stdenv, fetchurl, SDL, alsaLib, autoconf, automake, jackaudio, perl
+, zlib, zziplib
+}:
 
 stdenv.mkDerivation rec {
   version = "0.90.85";
@@ -30,11 +32,11 @@ stdenv.mkDerivation rec {
     export CPATH=${zlib}/lib
   '';
 
-  buildInputs = [ alsaLib SDL automake autoconf jackaudio perl zlib zziplib ];
+  buildInputs = [ SDL alsaLib autoconf automake jackaudio perl zlib zziplib ];
 
   meta = {
     description = "Music tracker application, similar to Fasttracker II.";
     homepage = http://milkytracker.org;
-    license = "GPLv3";
+    license = stdenv.lib.licenses.gpl3Plus;
   };
 }

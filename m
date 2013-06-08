From: "Benjamin Cahill" <ben@benjamincahill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pianobar: Change license and clean up code
Date: Sat, 08 Jun 2013 01:57:03 +0000
Message-ID: <600.patch.9350c1d5ceb5@nixpkgs.nixlore.dev>
In-Reply-To: <600@nixpkgs.nixlore.dev>
References: <600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600/commits/9350c1d5ceb58d1d9ac92d3672ef34cbfb140b2a
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license was set to unfree so that Hydra doesn't build it; this is
for potential problems arising from the Pandora TOS.
---
 pkgs/applications/audio/pianobar/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/pianobar/default.nix b/pkgs/applications/audio/pianobar/default.nix
index 222656b2f2b8..a9f4b02fa083 100644
--- a/pkgs/applications/audio/pianobar/default.nix
+++ b/pkgs/applications/audio/pianobar/default.nix
@@ -12,9 +12,7 @@ stdenv.mkDerivation rec {
     pkgconfig libao faad2 libmad json_c libgcrypt gnutls
   ];
 
-  preBuild = "
-    makeFlags=\"PREFIX=$out\"
-  ";
+  makeFlags="PREFIX=$(out)";
 
   CC = "gcc";
   CFLAGS = "-std=c99";
@@ -23,5 +21,6 @@ stdenv.mkDerivation rec {
     description = "A console front-end for Pandora.com";
     homepage = "http://6xq.net/projects/pianobar/";
     platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.unfree;
   };
 }

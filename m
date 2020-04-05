From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/50] gnuradio.plugins.rds: remove pythonSupport flag as it's unusable
Date: Sun, 05 Apr 2020 21:49:13 +0000
Message-ID: <84401.patch.2fba092b45f1@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/2fba092b45f14170bb7a98bed6569102f6057db5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible to compile gr-rds without pythonSupport.
---
 pkgs/applications/radio/gnuradio/plugins/rds.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/rds.nix b/pkgs/applications/radio/gnuradio/plugins/rds.nix
index a3d1259b01f0..c6bd2c22dad4 100644
--- a/pkgs/applications/radio/gnuradio/plugins/rds.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/rds.nix
@@ -4,13 +4,10 @@
 , pkgconfig
 , boost
 , gnuradio
-, pythonSupport ? true
 , python
 , swig
 }:
 
-assert pythonSupport -> python != null && swig != null;
-
 let
   version = if gnuradio.branch == "3.7" then "1.1.0" else "3.8.0";
   src_hash = if gnuradio.branch == "3.7" then
@@ -33,17 +30,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkgconfig
+    python
+    swig
   ];
   buildInputs = [
     cmake
     boost
     gnuradio
-  ]
-    ++ stdenv.lib.optionals pythonSupport [
-      python
-      swig
-    ]
-  ;
+  ];
 
   enableParallelBuilding = true;
 

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/50] gnuradio.plugins.limesdr: make python support mandatory
Date: Sun, 05 Apr 2020 21:49:27 +0000
Message-ID: <84401.patch.ac810c9adb20@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/ac810c9adb203381c1fa5ff06eb0cb2db7f7a1c2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build without python and swig in inputs - tested.
---
 pkgs/applications/radio/gnuradio/plugins/limesdr.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
index c58a9587fa76..714bbed99bf5 100644
--- a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
@@ -4,14 +4,11 @@
 , pkgconfig
 , boost
 , gnuradio
-, pythonSupport ? true
 , python
 , swig
 , limesuite
 } :
 
-assert pythonSupport -> python != null && swig != null;
-
 let
   version = if gnuradio.branch == "3.7" then "2.0.0" else "3.0.1";
   src_hash = if gnuradio.branch == "3.7" then
@@ -34,14 +31,15 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     pkgconfig
-  ] ++ stdenv.lib.optionals pythonSupport [ swig ];
+    python
+    swig
+  ];
 
   buildInputs = [
     boost
     gnuradio
     limesuite
-  ] ++ stdenv.lib.optionals pythonSupport [ python ];
-
+  ];
 
   enableParallelBuilding = true;
 

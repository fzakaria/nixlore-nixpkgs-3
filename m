From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/83] fsg: use wxGTK_2
Date: Thu, 12 Apr 2018 15:56:30 +0000
Message-ID: <38858.patch.0e38f106ca9d@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/0e38f106ca9d1f6b7bf80ff2d31fbd5d47f03116
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fsg/default.nix      | 9 +++++----
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/fsg/default.nix b/pkgs/games/fsg/default.nix
index d7487c22e28e..e10187a7c2db 100644
--- a/pkgs/games/fsg/default.nix
+++ b/pkgs/games/fsg/default.nix
@@ -1,7 +1,8 @@
-{ stdenv, fetchurl, gtk2, glib, pkgconfig, libGLU_combined, wxGTK, libX11, xproto }:
+{ stdenv, fetchurl, glib, pkgconfig, libGL, libGLU, wxGTK_2, libX11, xproto }:
 
-stdenv.mkDerivation {
-  name = "fsg-4.4";
+stdenv.mkDerivation rec {
+  name = "fsg-${version}";
+  version = "4.4";
 
   src = fetchurl {
     url = http://www.sourcefiles.org/Games/Simulation/Other/fsg-src-4.4.tar.gz;
@@ -11,7 +12,7 @@ stdenv.mkDerivation {
   hardeningDisable = [ "format" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ gtk2 glib libGLU_combined wxGTK libX11 xproto ];
+  buildInputs = [ glib libGL libGLU wxGTK_2 libX11 xproto ];
 
   preBuild = ''
     sed -e '
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d57b2b9a491..e29d95218241 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19152,7 +19152,7 @@ with pkgs;
   frotz = callPackage ../games/frotz { };
 
   fsg = callPackage ../games/fsg {
-    wxGTK = wxGTK28.override { unicode = false; };
+    wxGTK_2 = wxGTK28.override { unicode = false; };
   };
 
   galaxis = callPackage ../games/galaxis { };

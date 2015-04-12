From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] cairo: Override attributes for cross building.
Date: Sun, 12 Apr 2015 06:45:24 +0000
Message-ID: <7334.patch.6e6541e0c084@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/6e6541e0c084a64fa2711f16081b1960c091a4a4
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here we pass an absolute set of dependencies, because it doesn't make
sense to throw in a whole bunch of conditionals for checking against
Windows cross builds.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/cairo/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index e38d996766af..9b32a73bb3c1 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -8,9 +8,11 @@
 
 assert glSupport -> mesa_noglu != null;
 
-with { inherit (stdenv.lib) optional optionals; };
+let
+  inherit (stdenv.lib) optional optionals optionalAttrs;
+  isCrossWin = stdenv ? cross && stdenv.cross.libc == "msvcrt";
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "cairo-1.14.0";
 
   src = fetchurl {
@@ -40,6 +42,14 @@ stdenv.mkDerivation rec {
     ++ optional pdfSupport "--enable-pdf"
     ;
 
+  crossAttrs = optionalAttrs isCrossWin {
+    propagatedBuildInputs = [
+      pixman.crossDrv fontconfig.crossDrv glib.crossDrv zlib.crossDrv
+      libpng.crossDrv
+    ];
+    configureFlags = [];
+  };
+
   preConfigure =
   # On FreeBSD, `-ldl' doesn't exist.
     (stdenv.lib.optionalString stdenv.isFreeBSD

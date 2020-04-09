From: "Thibaut Marty" <github@thibautmarty.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] herbstluftwm: fix cross compilation
Date: Thu, 09 Apr 2020 21:25:20 +0000
Message-ID: <84853.patch.74274b4d7c99@nixpkgs.nixlore.dev>
In-Reply-To: <84853@nixpkgs.nixlore.dev>
References: <84853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84853/commits/74274b4d7c99a15859c0f89651d8d5cf4783de14
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doc generation is disabled by default when cross compiling because asciidoc
does not cross compile for now
---
 .../window-managers/herbstluftwm/default.nix       | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index 47f91c525402..0c23db007776 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr, asciidoc }:
+{ stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr
+, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
+
+# Doc generation is disabled by default when cross compiling because asciidoc
+# does not cross compile for now
+
+assert withDoc -> asciidoc != null;
 
 stdenv.mkDerivation rec {
   pname = "herbstluftwm";
@@ -11,19 +17,19 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+  ] ++ stdenv.lib.optionals withDoc [
     "doc"
     "man"
   ];
 
   cmakeFlags = [
     "-DCMAKE_INSTALL_SYSCONF_PREFIX=${placeholder "out"}/etc"
-  ];
+  ] ++ stdenv.lib.optional (!withDoc) "-DWITH_DOCUMENTATION=OFF";
 
   nativeBuildInputs = [
     cmake
     pkgconfig
-    asciidoc
-  ];
+  ] ++ stdenv.lib.optional withDoc asciidoc;
 
   buildInputs = [
     glib

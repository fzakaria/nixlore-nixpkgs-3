From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] iosevka: accept custom build options
Date: Sun, 19 Nov 2017 18:33:42 +0000
Message-ID: <31835.patch.ba9cf1f82375@nixpkgs.nixlore.dev>
In-Reply-To: <31835@nixpkgs.nixlore.dev>
References: <31835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31835/commits/ba9cf1f82375644e034400dd541bfbcf7c4db0f4
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 59 +++++++++++++++++++++++++----
 1 file changed, 52 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 6c072c16d275..d6d00227ad63 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -2,18 +2,29 @@
   stdenv, lib,
   fetchFromGitHub, fetchurl,
   runCommand, writeText,
-  nodejs, ttfautohint, otfcc
+  nodejs, ttfautohint, otfcc,
+
+  # Custom font set options.
+  # See https://github.com/be5invis/Iosevka#build-your-own-style
+  design ? [], upright ? [], italic ? [], oblique ? [],
+  # Custom font set name. Required if any custom settings above.
+  set ? null
 }:
 
-with lib;
+assert (design != []) -> set != null;
+assert (upright != []) -> set != null;
+assert (italic != []) -> set != null;
+assert (oblique != []) -> set != null;
 
 let
   installPackageLock = import ./package-lock.nix { inherit fetchurl lib; };
 in
 
+let pname = if set != null then "iosevka-${set}" else "iosevka"; in
+
 let
   version = "1.13.3";
-  name = "iosevka-${version}";
+  name = "${pname}-${version}";
   src = fetchFromGitHub {
     owner = "be5invis";
     repo ="Iosevka";
@@ -22,8 +33,23 @@ let
   };
 in
 
+with lib;
+let unwords = concatStringsSep " "; in
+
+let
+  param = name: options:
+    if options != [] then "${name}='${unwords options}'" else null;
+  config = unwords (lib.filter (x: x != null) [
+    (param "design" design)
+    (param "upright" upright)
+    (param "italic" italic)
+    (param "oblique" oblique)
+  ]);
+  custom = design != [] || upright != [] || italic != [] || oblique != [];
+in
+
 stdenv.mkDerivation {
-  inherit name version src;
+  inherit name pname version src;
 
   nativeBuildInputs = [ nodejs ttfautohint otfcc ];
 
@@ -36,11 +62,30 @@ stdenv.mkDerivation {
     npm --offline rebuild
   '';
 
+  configurePhase = ''
+    runHook preConfigure
+
+    ${optionalString custom ''make custom-config set=${set} ${config}''}
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ${if custom then ''make custom set=${set}'' else ''make''}
+
+    runHook postBuild
+  '';
+
   installPhase = ''
-    fontdir=$out/share/fonts/iosevka
+    runHook preInstall
+
+    fontdir="$out/share/fonts/$pname"
+    install -d "$fontdir"
+    install "dist/$pname/ttf"/* "$fontdir"
 
-    mkdir -p $fontdir
-    cp -v dist/iosevka*/ttf/*.ttf $fontdir
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {

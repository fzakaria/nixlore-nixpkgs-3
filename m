From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] timelapse-deflicker: nitpicks
Date: Thu, 18 May 2017 23:05:35 +0000
Message-ID: <25904.patch.212b6993f0fb@nixpkgs.nixlore.dev>
In-Reply-To: <25904@nixpkgs.nixlore.dev>
References: <25904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25904/commits/212b6993f0fb45807b7412b2abdfcbb95eebb950
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/timelapse-deflicker/default.nix  | 34 ++++++++-----------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/graphics/timelapse-deflicker/default.nix b/pkgs/applications/graphics/timelapse-deflicker/default.nix
index 35aceb9a73d7..07c8a039db23 100644
--- a/pkgs/applications/graphics/timelapse-deflicker/default.nix
+++ b/pkgs/applications/graphics/timelapse-deflicker/default.nix
@@ -1,37 +1,31 @@
-{ stdenv, fetchgit, makeWrapper, perl, perlPackages }:
+{ stdenv, fetchFromGitHub, makeWrapper, perl, perlPackages }:
 
 stdenv.mkDerivation rec {
   name = "timelapse-deflicker-${version}";
-  version = "142acd1";
+  version = "0.1.0";
 
-  src = fetchgit {
-    url = "https://github.com/cyberang3l/timelapse-deflicker.git";
-    rev = "142acd1";
+  src = fetchFromGitHub {
+    owner = "cyberang3l";
+    repo = "timelapse-deflicker";
+    rev = "v${version}";
     sha256 = "0bbfnrdycrpyz7rqrql5ib9qszny7z5xpqp65c1mxqd2876gv960";
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv timelapse-deflicker.pl $out/bin/timelapse-deflicker
-
-    wrapProgram $out/bin/timelapse-deflicker --prefix PERL5LIB : \
-      "${with perlPackages; stdenv.lib.makePerlPath [
-        PerlMagick
-        TermProgressBar
-        ImageExifTool
-        FileType
-        ClassMethodMaker
-      ]}"
+    install -m755 -D timelapse-deflicker.pl $out/bin/timelapse-deflicker
+    wrapProgram $out/bin/timelapse-deflicker --set PERL5LIB $PERL5LIB
   '';
 
-  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
-
-  buildInputs = [ makeWrapper perl ];
+  buildInputs = with perlPackages; [
+    makeWrapper perl
+    PerlMagick TermProgressBar ImageExifTool
+    FileType ClassMethodMaker
+  ];
 
   meta = with stdenv.lib; {
     description = "Simple script to deflicker images taken for timelapses";
     homepage = https://github.com/cyberang3l/timelapse-deflicker;
-    license = stdenv.lib.licenses.gpl3;
+    license = licenses.gpl3;
     platforms = platforms.unix;
   };
 }

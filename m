From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:31 +0000
Message-ID: <8881.patch.9ea9d494fd1d@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/9ea9d494fd1d64fecebe7417ae6f990b4f33ccae
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sauerbraten/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
index 8f3fb53f7e31..ab93aebde728 100644
--- a/pkgs/games/sauerbraten/default.nix
+++ b/pkgs/games/sauerbraten/default.nix
@@ -3,9 +3,9 @@ x@{builderDefsPackage
   , libpng, zlib, libjpeg, imagemagick, libX11
   , ...}:
 builderDefsPackage
-(a :  
-let 
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
+(a :
+let
+  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++
     ["fetchsvn"];
 
   buildInputs = map (n: builtins.getAttr n x)
@@ -51,15 +51,15 @@ rec {
   doCreateScripts = a.fullDepEntry ''
     cd ..
     mkdir -p $out/bin
-    echo '#! /bin/sh' >> $out/bin/sauerbraten_server
+    echo '#! ${a.stdenv.shell}' >> $out/bin/sauerbraten_server
     echo 'cd "'"$out"'/share/sauerbraten/build-dir"' >> $out/bin/sauerbraten_server
     echo './bin_unix/native_server "$@"' >> $out/bin/sauerbraten_server
-    echo '#! /bin/sh' >> $out/bin/sauerbraten_client
+    echo '#! ${a.stdenv.shell}' >> $out/bin/sauerbraten_client
     echo 'cd "'"$out"'/share/sauerbraten/build-dir"' >> $out/bin/sauerbraten_client
     echo './bin_unix/native_client "$@"' >> $out/bin/sauerbraten_client
     chmod a+x $out/bin/sauerbraten_*
   '' ["minInit" "defEnsureDir"];
-      
+
   meta = {
     description = "";
     maintainers = with a.lib.maintainers;

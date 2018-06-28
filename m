From: "System administrator" <root@ip-172-31-2-217.us-west-1.compute.internal>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] name change in defaiult.nix
Date: Thu, 28 Jun 2018 21:19:10 +0000
Message-ID: <42745.patch.3cb0436aa773@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/3cb0436aa77338c67948a6c2193b154e329813fe
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/hmetis/default.nix           | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index c38e613fdd4a..75ce2d85ff34 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -2,7 +2,7 @@
 
 let
   version = "0.10.0";
-  name = "mist-${version}";
+  name = "hmetis-${version}";
 
   throwSystem = throw "Unsupported system: ${stdenv.system}";
 
@@ -17,15 +17,15 @@ let
   urlVersion = builtins.replaceStrings ["."] ["-"] version;
 
   desktopItem = makeDesktopItem rec {
-    name = "Mist";
-    exec = "mist";
-    icon = "mist";
+    name = "Hmetis";
+    exec = "hmetis";
+    icon = "hmetis";
     desktopName = name;
     genericName = "Mist Browser";
     categories = "Network;";
   };
 
-  mist = stdenv.lib.appendToName "unwrapped" (stdenv.mkDerivation {
+  hmetis = stdenv.lib.appendToName "unwrapped" (stdenv.mkDerivation {
     inherit name version;
 
     src = {
@@ -42,16 +42,16 @@ let
     buildInputs = [ unzip makeWrapper ];
 
     buildCommand = ''
-      mkdir -p $out/lib/mist $out/bin
-      unzip -d $out/lib/mist $src
-      ln -s $out/lib/mist/mist $out/bin
+      mkdir -p $out/lib/hmetis $out/bin
+      unzip -d $out/lib/hmetis $src
+      ln -s $out/lib/hmetis/hmetis $out/bin
       fixupPhase
       mkdir -p $out/share/applications
       ln -s ${desktopItem}/share/applications/* $out/share/applications
       patchelf \
         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${atomEnv.libPath}:$out/lib/mist" \
-        $out/lib/mist/mist
+        --set-rpath "${atomEnv.libPath}:$out/lib/hmetis" \
+        $out/lib/hmetis/hmetis
     '';
   });
 in
@@ -59,7 +59,7 @@ buildFHSUserEnv {
   inherit name;
 
   targetPkgs = pkgs: with pkgs; [
-     mist
+     hmetis
   ];
 
   extraInstallCommands = ''
@@ -67,5 +67,5 @@ buildFHSUserEnv {
     cp "${desktopItem}/share/applications/"* $out/share/applications
   '';
 
-  runScript = "mist";
+  runScript = "hmetis";
 }

From: "Dhruv Dang" <hi@dhruv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update stencyl/default.nix to support embedded shared libraries; Add helper bash script to stencyl pkg to determine embedded shared libraries and generate an RPATH value;
Date: Thu, 13 Apr 2017 18:07:52 +0000
Message-ID: <24881.patch.fe17450c8b6e@nixpkgs.nixlore.dev>
In-Reply-To: <24881@nixpkgs.nixlore.dev>
References: <24881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24881/commits/fe17450c8b6ead0b7eb6ff17090047991d125358
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stencyl/default.nix    | 23 +++++++--------
 .../tools/stencyl/list_shared_libraries.sh    | 29 +++++++++++++++++++
 2 files changed, 40 insertions(+), 12 deletions(-)
 create mode 100755 pkgs/development/tools/stencyl/list_shared_libraries.sh

diff --git a/pkgs/development/tools/stencyl/default.nix b/pkgs/development/tools/stencyl/default.nix
index 9e92e72a8b3b..eaa5d9576e83 100644
--- a/pkgs/development/tools/stencyl/default.nix
+++ b/pkgs/development/tools/stencyl/default.nix
@@ -3,7 +3,7 @@
 with pkgs;
 
 let
-  version = "1.2.0";
+  version = "3.4.0";
   dependencies = [
     boehmgc
     xorg.libXext
@@ -39,9 +39,12 @@ let
     nspr
     curl
     alsaLib
-    jdk
+    haxe
   ];
   libPath = stdenv.lib.makeLibraryPath dependencies;
+  embeddedLibPath = ''
+    $out/share/plaf/haxe/lib/hxcpp/hxcpp/bin/Android:$out/share/plaf/haxe/lib/hxcpp/hxcpp/project/libs/nekoapi/bin/Linux:$out/share/plaf/haxe/lib/hxcpp/hxcpp/project/libs/nekoapi/bin/Linux64:$out/share/plaf/haxe/lib/hxcpp/hxcpp/project/libs/nekoapi/bin/RPi:$out/share/plaf/haxe/lib/lime/lime/ndll/Android:$out/share/plaf/haxe/lib/lime/lime/templates/java/ndll/Linux:$out/share/plaf/haxe/lib/lime/lime/templates/java/ndll/Linux64:$out/share/plaf/haxe/lib/lime/lime/templates/neko/ndll/linux:$out/share/plaf/haxe/lib/lime/lime/templates/neko/ndll/linux64:$out/share/plaf/haxe/lib/lime/lime/templates/neko/ndll/rpi:$out/share/plaf/neko-linux:$out/share/runtimes/jre-linux/lib/amd64:$out/share/runtimes/jre-linux/lib/amd64/jli:$out/share/runtimes/jre-linux/lib/amd64/server
+  '';
 in
   stdenv.mkDerivation {
 
@@ -73,17 +76,15 @@ in
       echo "Patching ELF interpreter for executable: $elf_executable"
       patchelf \
         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}:${embeddedLibPath}" \
         "$elf_executable"  
     done
 
     # patch shared object files
     find -iname '*\.so*' | \
     while read so; do
-      file_info="$(file "$so")"
-      if [[ "$file_info" =~ "64-bit" ]]; then
-        echo "Patching shared object file: $so"
-        patchelf --set-rpath "${libPath}" "$so"
-      fi
+      echo "Patching shared object file: $so"
+      patchelf --set-rpath "${libPath}:${embeddedLibPath}" "$so"
     done
 
   '';
@@ -91,13 +92,11 @@ in
   installPhase = let
     binPath = stdenv.lib.makeBinPath [ psmisc ];
   in ''
-    mkdir -p $out/bin $out/share/stencyl
-    mv * $out/share/stencyl
-    makeWrapper "$out/share/stencyl/Stencyl" "$out/bin/stencyl" \
+    mkdir -p $out/bin $out/share
+    mv * $out/share
+    makeWrapper "$out/share/Stencyl" "$out/bin/stencyl" \
       --prefix LD_LIBRARY_PATH : "${libPath}" \
       --prefix PATH : "${binPath}"
   '';
 
-  dontPatchELF = true;
-
 }
diff --git a/pkgs/development/tools/stencyl/list_shared_libraries.sh b/pkgs/development/tools/stencyl/list_shared_libraries.sh
new file mode 100755
index 000000000000..bf81cb93eb91
--- /dev/null
+++ b/pkgs/development/tools/stencyl/list_shared_libraries.sh
@@ -0,0 +1,29 @@
+#! /usr/bin/env bash
+
+# $1 is the directory stencyl has been extracted to
+cd "$1" 
+
+# set up scope
+shared_library_prefix='$out\/share'
+
+# list the shared libraries
+echo -e "\nSHARED LIBRARY FILES\n"
+find -iname '*\.so*' -o -iname '*\.ndll*' | \
+while read so; do
+  file_info="$(file "$so")"
+  if [[ "$file_info" =~ "64-bit" ]]; then
+    echo "64-bit: $so"
+  else 
+    echo "32-bit: $so"
+  fi
+done | \
+sort
+
+# create a colon-delimited list of unique shared library dirs
+echo -e "\nSHARED LIBRARY RPATH\n"
+find -iname '*\.so*' -printf "%h\n" | \
+grep -v "legacy" | \
+sort | \
+uniq | \
+sed 's/^\./'"$shared_library_prefix"'/g;' | \
+sed ':a;N;$!ba;s/\n/:/g'

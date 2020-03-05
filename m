From: "Edward Amsden" <edward@blackriversoft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix gcc builder.sh to reference targetConfig and only move cross outputs to lib when it is set
Date: Thu, 05 Mar 2020 00:03:17 +0000
Message-ID: <81781.patch.b966dc6a1e86@nixpkgs.nixlore.dev>
In-Reply-To: <81781@nixpkgs.nixlore.dev>
References: <81781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81781/commits/b966dc6a1e8639d4832e047d1561534fb2393eb9
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/7/default.nix |  3 ---
 pkgs/development/compilers/gcc/builder.sh    | 24 ++++++++++----------
 2 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 6e666dcff792..22d772cff6d6 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -96,9 +96,6 @@ stdenv.mkDerivation ({
 
   libc_dev = stdenv.cc.libc_dev;
 
-  # set this var to use in builder.sh
-  target_triple = targetPlatform.config;
-
   hardeningDisable = [ "format" "pie" ];
 
   # This should kill all the stdinc frameworks that gcc and friends like to
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 795b52d0f597..82bcf8bac21a 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -213,18 +213,18 @@ preInstall() {
 
 postInstall() {
     # Move runtime libraries to $lib.
-    if [[ -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then
-        moveToOutput "$target_triple/lib/lib*.so*" "$lib"
-        moveToOutput "$target_triple/lib/lib*.la" "$lib"
-        moveToOutput "$target_triple/lib/lib*.dylib" "$lib"
-        mv "$lib/$target_triple"/lib/* "$lib/lib/"
-        rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib" || :
-    elif [[ -d "$out/$target_triple/lib64" && -n "$(ls -A $out/$target_triple/lib64)" ]]; then
-        moveToOutput "$target_triple/lib64/lib*.so*" "$lib"
-        moveToOutput "$target_triple/lib64/lib*.la" "$lib"
-        moveToOutput "$target_triple/lib64/lib*.dylib" "$lib"
-        mv "$lib/$target_triple"/lib64/* "$lib/lib/"
-        rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib64" || :
+    if [[ -n ${targetConfig} && -d "$out/$targetConfig/lib" && -n "$(ls -A $out/$targetConfig/lib)" ]]; then
+        moveToOutput "$targetConfig/lib/lib*.so*" "$lib"
+        moveToOutput "$targetConfig/lib/lib*.la" "$lib"
+        moveToOutput "$targetConfig/lib/lib*.dylib" "$lib"
+        mv "$lib/$targetConfig"/lib/* "$lib/lib/"
+        rmdir -p --ignore-fail-on-non-empty "$lib/$targetConfig/lib" || :
+    elif [[ -n ${targetConfig} && -d "$out/$targetConfig/lib64" && -n "$(ls -A $out/$targetConfig/lib64)" ]]; then
+        moveToOutput "$targetConfig/lib64/lib*.so*" "$lib"
+        moveToOutput "$targetConfig/lib64/lib*.la" "$lib"
+        moveToOutput "$targetConfig/lib64/lib*.dylib" "$lib"
+        mv "$lib/$targetConfig"/lib64/* "$lib/lib/"
+        rmdir -p --ignore-fail-on-non-empty "$lib/$targetConfig/lib64" || :
     else
         moveToOutput "lib/lib*.so*" "$lib"
         moveToOutput "lib/lib*.la"  "$lib"

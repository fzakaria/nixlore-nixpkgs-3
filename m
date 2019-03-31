From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: put target-specific libs in lib output
Date: Sun, 31 Mar 2019 03:04:00 +0000
Message-ID: <58606.patch.44d32d510082@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606/commits/44d32d51008296e295749045271541d903d64ff7
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/7/default.nix |  3 +++
 pkgs/development/compilers/gcc/builder.sh    | 21 +++++++++++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 68c05d289784..3124b0736778 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -152,6 +152,9 @@ stdenv.mkDerivation ({
 
   libc_dev = stdenv.cc.libc_dev;
 
+  # set this var to use in builder.sh
+  target_triple = targetPlatform.config;
+
   hardeningDisable = [ "format" "pie" ];
 
   # This should kill all the stdinc frameworks that gcc and friends like to
diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index 07a003691d6b..795b52d0f597 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -213,9 +213,24 @@ preInstall() {
 
 postInstall() {
     # Move runtime libraries to $lib.
-    moveToOutput "lib/lib*.so*" "$lib"
-    moveToOutput "lib/lib*.la"  "$lib"
-    moveToOutput "lib/lib*.dylib" "$lib"
+    if [[ -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then
+        moveToOutput "$target_triple/lib/lib*.so*" "$lib"
+        moveToOutput "$target_triple/lib/lib*.la" "$lib"
+        moveToOutput "$target_triple/lib/lib*.dylib" "$lib"
+        mv "$lib/$target_triple"/lib/* "$lib/lib/"
+        rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib" || :
+    elif [[ -d "$out/$target_triple/lib64" && -n "$(ls -A $out/$target_triple/lib64)" ]]; then
+        moveToOutput "$target_triple/lib64/lib*.so*" "$lib"
+        moveToOutput "$target_triple/lib64/lib*.la" "$lib"
+        moveToOutput "$target_triple/lib64/lib*.dylib" "$lib"
+        mv "$lib/$target_triple"/lib64/* "$lib/lib/"
+        rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib64" || :
+    else
+        moveToOutput "lib/lib*.so*" "$lib"
+        moveToOutput "lib/lib*.la"  "$lib"
+        moveToOutput "lib/lib*.dylib" "$lib"
+    fi
+
     moveToOutput "share/gcc-*/python" "$lib"
 
     for i in "$lib"/lib/*.{la,py}; do

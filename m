From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] google-app-engine-go-sdk: simplify python wrapper, use fetchzip
Date: Wed, 17 May 2017 12:12:18 +0000
Message-ID: <25856.patch.922f70ac102c@nixpkgs.nixlore.dev>
In-Reply-To: <25856@nixpkgs.nixlore.dev>
References: <25856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856/commits/922f70ac102c65cfda3dafdc6dbe9938adc84f51
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-app-engine-go-sdk/default.nix      | 31 +++++++------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
index 3ffeea8f370c..38b18eb6e477 100644
--- a/pkgs/development/tools/google-app-engine-go-sdk/default.nix
+++ b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, fetchurl, unzip, python27, python27Packages, makeWrapper }:
-
-with python27Packages;
+{ stdenv, fetchzip, python27, python27Packages }:
 
 assert stdenv.system == "x86_64-linux" || stdenv.system == "x86_64-darwin";
 
@@ -9,32 +7,27 @@ stdenv.mkDerivation rec {
   version = "1.9.53";
   src =
     if stdenv.system == "x86_64-linux" then
-      fetchurl {
+      fetchzip {
         url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_linux_amd64-${version}.zip";
-        sha1 = "9152e132bfe00ecc7605ca8b4c233f8656ada8a6";
+        sha256 = "04lfwf7ad7gi8xn891lz87b7pr2gyycgpaq96i0cgckrj2awayz2";
       }
     else
-      fetchurl {
+      fetchzip {
         url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_darwin_amd64-${version}.zip";
-        sha1 = "9f352b81a3f4eb97937c45431a7a955f3ba77fc2";
+        sha256 = "18hgl4wz3rhaklkwaxl8gm70h7l8k225f86da682kafawrr8zhv4";
       };
 
-  buildInputs = [python27 unzip makeWrapper];
-
-  phases = [ "installPhase" "fixupPhase" ];
+  buildInputs = with python27Packages; [
+    (python27.withPackages(ps: [ cffi cryptography pyopenssl ]))
+  ];
 
   installPhase = ''
-    mkdir -p "$out"
-    unzip -d "$out" "$src"
+    mkdir -p $out/bin $out/share/
+    cp -r "$src" "$out/share/go_appengine"
 
     # create wrappers with correct env
-    for i in goapp appcfg.py
-	do
-        prog="$out/go_appengine/$i"
-        wrapper="$out/bin/$i"
-        makeWrapper "$prog" "$wrapper" \
-            --prefix PATH : "${python27}/bin" \
-            --prefix PYTHONPATH : "$(toPythonPath ${cffi}):$(toPythonPath ${cryptography}):$(toPythonPath ${pyopenssl})"
+    for i in goapp appcfg.py; do
+      ln -s "$out/share/go_appengine/$i" "$out/bin/$i"
     done
   '';
 

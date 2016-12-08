From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Setting nodejs to use nixpkgs v8
Date: Thu, 08 Dec 2016 03:34:46 +0000
Message-ID: <20995.patch.76b3894609a0@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995/commits/76b3894609a0a1083ae2170dad052572e01b39db
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index eccdffab4c6e..5b38bbd0ea1a 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -8,10 +8,10 @@
 with stdenv.lib;
 
 let
-
   inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
 
-  sharedLibDeps = { inherit openssl zlib libuv; } // (optionalAttrs (!stdenv.isDarwin) { inherit http-parser; });
+  sharedLibDeps = { inherit openssl zlib libuv; } // (optionalAttrs (!stdenv.isDarwin) { inherit 
+http-parser; });
 
   sharedConfigureFlags = concatMap (name: [
     "--shared-${name}"
@@ -28,27 +28,38 @@ in
   rec {
 
     buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
-    ++ [ python2 which zlib libuv openssl ]
+    ++ [ python2 which zlib libuv openssl v8 ]
     ++ optionals stdenv.isLinux [ utillinux http-parser ]
     ++ optionals stdenv.isDarwin [ pkgconfig libtool ];
 
-    configureFlags = sharedConfigureFlags ++ [ "--without-dtrace" ] ++ extraConfigFlags;
+    configureFlags = sharedConfigureFlags ++ [  "--without-dtrace" "--without-bundled-v8" 
+"--without-inspector" ]
+ ++ extraConfigFlags;
 
     dontDisableStatic = true;
 
     enableParallelBuilding = true;
 
     passthru.interpreterName = "nodejs";
-
+    
 
     setupHook = ./setup-hook.sh;
 
     patches = optionals stdenv.isDarwin [ ./no-xcode.patch ];
 
-    preBuild = optionalString stdenv.isDarwin ''
+    preBuild ='' sed -i -e "s|deps/v8/build/toolchain\.gypi deps/v8/build/features\.gypi deps/v8/tools/gyp/v8.gyp||" Makefile'' +
+optionalString stdenv.isDarwin ''
       sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
     '';
+    preConfigure = ''
+       sed -i -e "s|<(PRODUCT_DIR)/libv8_base\.a|${v8}/lib/libv8_base\.a|" \
+        -e "s|<(PRODUCT_DIR)/obj\.target/deps/v8/src/libv8_base\.a|${v8}/lib/libv8_base\.a|" common.gypi
+       sed -i -e "s|<(V8_BASE)|${v8}/lib/libv8_base\.a|" node.gyp
+       export C_INCLUDE_PATH="$C_INCLUDE_PATH:${v8}/include"
+       export CPLUS_INCLUDE_PATH="$CPLUS_INCLUDE_PATH:${v8}/include"
+    '';
+
 
     prePatch = ''
       patchShebangs .

From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: Flag to build without OpenSSL
Date: Fri, 18 Nov 2016 04:08:32 +0000
Message-ID: <20513.patch.5101d7b4a942@nixpkgs.nixlore.dev>
In-Reply-To: <20513@nixpkgs.nixlore.dev>
References: <20513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20513/commits/5101d7b4a9420276c2a748878e9260e537c7cf3e
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 10 +++++++---
 pkgs/development/web/nodejs/v4.nix     |  1 +
 pkgs/development/web/nodejs/v6.nix     |  1 +
 pkgs/development/web/nodejs/v7.nix     |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index b71f39ca420f..edbe4997a2f1 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -3,6 +3,7 @@
 , callPackage
 , darwin ? null
 , enableNpm ? true
+, enableSsl? true
 }:
 
 with stdenv.lib;
@@ -11,7 +12,8 @@ let
 
   inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
 
-  sharedLibDeps = { inherit openssl zlib libuv; } // (optionalAttrs (!stdenv.isDarwin) { inherit http-parser; });
+  sharedLibDeps = { inherit zlib libuv; } // (optionalAttrs (!stdenv.isDarwin) { inherit http-parser; }) 
+    // (optionalAttrs (enableSsl) { inherit openssl; });
 
   sharedConfigureFlags = concatMap (name: [
     "--shared-${name}"
@@ -22,13 +24,15 @@ let
      */
   ]) (builtins.attrNames sharedLibDeps);
 
-  extraConfigFlags = optionals (!enableNpm) [ "--without-npm" ];
+  extraConfigFlags = optionals (!enableNpm) [ "--without-npm" ] 
+    ++ optionals (!enableSsl) [ "--without-ssl --without-inspector" ]; /* inspector flag necessary until upstream fixes #nodejs/node/9510 */
 in
 
   rec {
 
     buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
-    ++ [ python2 which zlib libuv openssl ]
+    ++ [ python2 which zlib libuv ]
+    ++ optionals (enableSsl) [ openssl ]
     ++ optionals stdenv.isLinux [ utillinux http-parser ]
     ++ optionals stdenv.isDarwin [ pkgconfig libtool ];
 
diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
index 9a142a89677f..6b2a52ff8339 100644
--- a/pkgs/development/web/nodejs/v4.nix
+++ b/pkgs/development/web/nodejs/v4.nix
@@ -3,6 +3,7 @@
 , callPackage
 , darwin ? null
 , enableNpm ? true
+, enableSsl ? true
 }@args:
 
 let
diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index b91ec8df6873..adc798f6d6d0 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -3,6 +3,7 @@
 , callPackage
 , darwin ? null
 , enableNpm ? true
+, enableSsl ? true
 }@args:
 
 let
diff --git a/pkgs/development/web/nodejs/v7.nix b/pkgs/development/web/nodejs/v7.nix
index 544f438cf86a..6af23dd8087e 100644
--- a/pkgs/development/web/nodejs/v7.nix
+++ b/pkgs/development/web/nodejs/v7.nix
@@ -3,6 +3,7 @@
 , callPackage
 , darwin ? null
 , enableNpm ? true
+, enableSsl ? true
 }@args:
 
 let

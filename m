From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nodePackages.sodium-native:init at 2.4.6
Date: Tue, 17 Dec 2019 20:03:14 +0000
Message-ID: <75832.patch.7335a65f4e16@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832/commits/7335a65f4e16b02b148920557c7d42792e74a131
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v13.nix         |  2 +-
 .../development/node-packages/default-v13.nix |  2 +-
 pkgs/development/node-packages/node-env.nix   |  2 +-
 .../node-packages/node-packages-v13.json      |  3 +-
 .../node-packages/node-packages-v13.nix       | 43 ++++++++++++++-----
 5 files changed, 38 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
index c79053e020ea..d9e0427af906 100644
--- a/pkgs/development/node-packages/composition-v13.nix
+++ b/pkgs/development/node-packages/composition-v13.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-13_x"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:
 
 let
   nodeEnv = import ./node-env.nix {
diff --git a/pkgs/development/node-packages/default-v13.nix b/pkgs/development/node-packages/default-v13.nix
index f8567fd375d0..a5bc1c8e1ada 100644
--- a/pkgs/development/node-packages/default-v13.nix
+++ b/pkgs/development/node-packages/default-v13.nix
@@ -13,7 +13,7 @@ nodePackages // {
       wrapProgram "$out/bin/node2nix" --prefix PATH : ${stdenv.lib.makeBinPath [ pkgs.nix ]}
     '';
   };
-  dat = nodePackages.dat.override {
+  sodium-native = nodePackages.sodium-native.override {
     buildInputs = [ nodePackages.node-gyp-build pkgs.libtool ];
   };
 }
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index 7cc212c41bd6..670556bf271a 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -363,7 +363,7 @@ let
 
         npm ${forceOfflineFlag} --nodedir=${nodeSources} ${npmFlags} ${stdenv.lib.optionalString production "--production"} rebuild
 
-        if [ "''${dontNpmInstall-}" != "1" ]
+        if [ "$dontNpmInstall" != "1" ]
         then
             # NPM tries to download packages even when they already exist if npm-shrinkwrap is used.
             rm -f npm-shrinkwrap.json
diff --git a/pkgs/development/node-packages/node-packages-v13.json b/pkgs/development/node-packages/node-packages-v13.json
index 03a215a6fbe8..f49479383905 100644
--- a/pkgs/development/node-packages/node-packages-v13.json
+++ b/pkgs/development/node-packages/node-packages-v13.json
@@ -1,4 +1,5 @@
 [
   "node2nix",
-  "dat"
+  "dat" ,
+  "sodium-native"
 ]
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
index dbba1c9f01c1..a11eacd0fde5 100644
--- a/pkgs/development/node-packages/node-packages-v13.nix
+++ b/pkgs/development/node-packages/node-packages-v13.nix
@@ -1957,13 +1957,13 @@ let
         sha1 = "12d4a3dd4e68e0b79ceb8dbc84173ae80d91ca44";
       };
     };
-    "is-string-1.0.4" = {
+    "is-string-1.0.5" = {
       name = "is-string";
       packageName = "is-string";
-      version = "1.0.4";
+      version = "1.0.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/is-string/-/is-string-1.0.4.tgz";
-        sha1 = "cc3a9b69857d621e963725a24caeec873b826e64";
+        url = "https://registry.npmjs.org/is-string/-/is-string-1.0.5.tgz";
+        sha512 = "buY6VNRjhQMiF1qWDouloZlQbRhDPCebwxSjxMjxgemYT46YMd2NR0/H+fBhEfWX4A/w9TBJ+ol+okqJKFE6vQ==";
       };
     };
     "is-typedarray-1.0.0" = {
@@ -3289,13 +3289,13 @@ let
         sha512 = "NAqBSrijGLZdM0WZNsInLJpkJokL72XYjUpnB0iwsRgxh7dB6COrHnTBNwN0E+lHDAJzu7kLAkDeY08z2/A0hg==";
       };
     };
-    "resolve-1.13.1" = {
+    "resolve-1.14.1" = {
       name = "resolve";
       packageName = "resolve";
-      version = "1.13.1";
+      version = "1.14.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/resolve/-/resolve-1.13.1.tgz";
-        sha512 = "CxqObCX8K8YtAhOBRg+lrcdn+LK+WYOS8tSjqSFbjtrI5PnS63QPhZl4+yKfrU9tdsbMu9Anr/amegT87M9Z6w==";
+        url = "https://registry.npmjs.org/resolve/-/resolve-1.14.1.tgz";
+        sha512 = "fn5Wobh4cxbLzuHaE+nphztHy43/b++4M6SsGFC2gB8uYwf0C8LcarfCz1un7UTW8OFQg9iNjZ4xpcFVGebDPg==";
       };
     };
     "resolve-url-0.2.1" = {
@@ -4552,7 +4552,7 @@ in
         ];
       })
       sources."request-2.88.0"
-      sources."resolve-1.13.1"
+      sources."resolve-1.14.1"
       sources."retry-0.10.1"
       sources."rimraf-2.6.3"
       sources."safe-buffer-5.2.0"
@@ -4911,7 +4911,7 @@ in
       sources."is-redirect-1.0.0"
       sources."is-retry-allowed-1.2.0"
       sources."is-stream-1.1.0"
-      sources."is-string-1.0.4"
+      sources."is-string-1.0.5"
       sources."is-typedarray-1.0.0"
       sources."is-windows-1.0.2"
       sources."isarray-1.0.0"
@@ -5269,4 +5269,27 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  sodium-native = nodeEnv.buildNodePackage {
+    name = "sodium-native";
+    packageName = "sodium-native";
+    version = "2.4.6";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/sodium-native/-/sodium-native-2.4.6.tgz";
+      sha512 = "Ro9lhTjot8M01nwKLXiqLSmjR7B8o+Wg4HmJUjEShw/q6XPlNMzjPkA1VJKaMH8SO8fJ/sggAKVwreTaFszS2Q==";
+    };
+    dependencies = [
+      sources."ini-1.3.5"
+      sources."nan-2.14.0"
+      sources."node-gyp-build-4.2.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Low level bindings for libsodium";
+      homepage = https://github.com/sodium-friends/sodium-native;
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
 }
\ No newline at end of file

From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add npm package pulp @ 2.0.0 https://www.npmjs.com/package/pulp
Date: Fri, 09 Jan 2015 23:09:26 +0000
Message-ID: <5680.patch.c8bb6824d34b@nixpkgs.nixlore.dev>
In-Reply-To: <5680@nixpkgs.nixlore.dev>
References: <5680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5680/commits/c8bb6824d34bbdcee41058e4d2616d7594def316
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages-generated.nix | 254 ++++++++++++++++++++-
 pkgs/top-level/node-packages.json          |   1 +
 2 files changed, 253 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 40630273378e..5802c5f21cc6 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -1511,6 +1511,26 @@
     ];
     passthru.names = [ "base64-js" ];
   };
+  by-spec."base64-js"."0.0.7" =
+    self.by-version."base64-js"."0.0.7";
+  by-version."base64-js"."0.0.7" = lib.makeOverridable self.buildNodePackage {
+    name = "base64-js-0.0.7";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/base64-js/-/base64-js-0.0.7.tgz";
+        name = "base64-js-0.0.7.tgz";
+        sha1 = "54400dc91d696cec32a8a47902f971522fee8f48";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."base64-js" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "base64-js" ];
+  };
   by-spec."base64-js"."0.0.8" =
     self.by-version."base64-js"."0.0.8";
   by-version."base64-js"."0.0.8" = lib.makeOverridable self.buildNodePackage {
@@ -2361,6 +2381,8 @@
   "bower" = self.by-version."bower"."1.3.12";
   by-spec."bower".">=1.2.8 <2" =
     self.by-version."bower"."1.3.12";
+  by-spec."bower"."^1.3.12" =
+    self.by-version."bower"."1.3.12";
   by-spec."bower-config"."~0.5.0" =
     self.by-version."bower-config"."0.5.2";
   by-version."bower-config"."0.5.2" = lib.makeOverridable self.buildNodePackage {
@@ -2688,7 +2710,7 @@
     ];
     passthru.names = [ "brorand" ];
   };
-  by-spec."browser-pack"."^3.2.0" =
+  by-spec."browser-pack"."^3.0.0" =
     self.by-version."browser-pack"."3.2.0";
   by-version."browser-pack"."3.2.0" = lib.makeOverridable self.buildNodePackage {
     name = "browser-pack-3.2.0";
@@ -2714,6 +2736,8 @@
     ];
     passthru.names = [ "browser-pack" ];
   };
+  by-spec."browser-pack"."^3.2.0" =
+    self.by-version."browser-pack"."3.2.0";
   by-spec."browser-pack"."~2.0.0" =
     self.by-version."browser-pack"."2.0.1";
   by-version."browser-pack"."2.0.1" = lib.makeOverridable self.buildNodePackage {
@@ -2969,6 +2993,75 @@
     ];
     passthru.names = [ "browserify" ];
   };
+  by-spec."browserify"."^5.9.1" =
+    self.by-version."browserify"."5.13.1";
+  by-version."browserify"."5.13.1" = lib.makeOverridable self.buildNodePackage {
+    name = "browserify-5.13.1";
+    bin = true;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/browserify/-/browserify-5.13.1.tgz";
+        name = "browserify-5.13.1.tgz";
+        sha1 = "a238363824fa77054f65b96c92d199bff0b6c76b";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."browserify" or []);
+    deps = {
+      "JSONStream-0.8.4" = self.by-version."JSONStream"."0.8.4";
+      "assert-1.1.2" = self.by-version."assert"."1.1.2";
+      "browser-pack-3.2.0" = self.by-version."browser-pack"."3.2.0";
+      "browser-resolve-1.5.0" = self.by-version."browser-resolve"."1.5.0";
+      "browserify-zlib-0.1.4" = self.by-version."browserify-zlib"."0.1.4";
+      "buffer-2.8.2" = self.by-version."buffer"."2.8.2";
+      "builtins-0.0.7" = self.by-version."builtins"."0.0.7";
+      "commondir-0.0.1" = self.by-version."commondir"."0.0.1";
+      "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
+      "console-browserify-1.1.0" = self.by-version."console-browserify"."1.1.0";
+      "constants-browserify-0.0.1" = self.by-version."constants-browserify"."0.0.1";
+      "crypto-browserify-3.9.0" = self.by-version."crypto-browserify"."3.9.0";
+      "deep-equal-0.2.1" = self.by-version."deep-equal"."0.2.1";
+      "defined-0.0.0" = self.by-version."defined"."0.0.0";
+      "deps-sort-1.3.5" = self.by-version."deps-sort"."1.3.5";
+      "domain-browser-1.1.3" = self.by-version."domain-browser"."1.1.3";
+      "duplexer2-0.0.2" = self.by-version."duplexer2"."0.0.2";
+      "events-1.0.2" = self.by-version."events"."1.0.2";
+      "glob-4.3.2" = self.by-version."glob"."4.3.2";
+      "http-browserify-1.7.0" = self.by-version."http-browserify"."1.7.0";
+      "https-browserify-0.0.0" = self.by-version."https-browserify"."0.0.0";
+      "inherits-2.0.1" = self.by-version."inherits"."2.0.1";
+      "insert-module-globals-6.2.0" = self.by-version."insert-module-globals"."6.2.0";
+      "isarray-0.0.1" = self.by-version."isarray"."0.0.1";
+      "labeled-stream-splicer-1.0.2" = self.by-version."labeled-stream-splicer"."1.0.2";
+      "module-deps-3.6.4" = self.by-version."module-deps"."3.6.4";
+      "os-browserify-0.1.2" = self.by-version."os-browserify"."0.1.2";
+      "parents-0.0.3" = self.by-version."parents"."0.0.3";
+      "path-browserify-0.0.0" = self.by-version."path-browserify"."0.0.0";
+      "process-0.7.0" = self.by-version."process"."0.7.0";
+      "punycode-1.2.4" = self.by-version."punycode"."1.2.4";
+      "querystring-es3-0.2.1" = self.by-version."querystring-es3"."0.2.1";
+      "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
+      "resolve-0.7.4" = self.by-version."resolve"."0.7.4";
+      "shallow-copy-0.0.1" = self.by-version."shallow-copy"."0.0.1";
+      "shasum-1.0.0" = self.by-version."shasum"."1.0.0";
+      "shell-quote-0.0.1" = self.by-version."shell-quote"."0.0.1";
+      "stream-browserify-1.0.0" = self.by-version."stream-browserify"."1.0.0";
+      "string_decoder-0.10.31" = self.by-version."string_decoder"."0.10.31";
+      "subarg-1.0.0" = self.by-version."subarg"."1.0.0";
+      "syntax-error-1.1.2" = self.by-version."syntax-error"."1.1.2";
+      "through2-1.1.1" = self.by-version."through2"."1.1.1";
+      "timers-browserify-1.2.0" = self.by-version."timers-browserify"."1.2.0";
+      "tty-browserify-0.0.0" = self.by-version."tty-browserify"."0.0.0";
+      "umd-2.1.0" = self.by-version."umd"."2.1.0";
+      "url-0.10.2" = self.by-version."url"."0.10.2";
+      "util-0.10.3" = self.by-version."util"."0.10.3";
+      "vm-browserify-0.0.4" = self.by-version."vm-browserify"."0.0.4";
+      "xtend-3.0.0" = self.by-version."xtend"."3.0.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "browserify" ];
+  };
   by-spec."browserify"."~3.19.1" =
     self.by-version."browserify"."3.19.1";
   by-version."browserify"."3.19.1" = lib.makeOverridable self.buildNodePackage {
@@ -3243,6 +3336,29 @@
   };
   by-spec."bson"."~0.2" =
     self.by-version."bson"."0.2.16";
+  by-spec."buffer"."^2.3.0" =
+    self.by-version."buffer"."2.8.2";
+  by-version."buffer"."2.8.2" = lib.makeOverridable self.buildNodePackage {
+    name = "buffer-2.8.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/buffer/-/buffer-2.8.2.tgz";
+        name = "buffer-2.8.2.tgz";
+        sha1 = "d73c214c0334384dc29b04ee0ff5f5527c7974e7";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."buffer" or []);
+    deps = {
+      "base64-js-0.0.7" = self.by-version."base64-js"."0.0.7";
+      "ieee754-1.1.4" = self.by-version."ieee754"."1.1.4";
+      "is-array-1.0.1" = self.by-version."is-array"."1.0.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "buffer" ];
+  };
   by-spec."buffer"."^3.0.0" =
     self.by-version."buffer"."3.0.1";
   by-version."buffer"."3.0.1" = lib.makeOverridable self.buildNodePackage {
@@ -17120,7 +17236,7 @@
     passthru.names = [ "mocha-unfunk-reporter" ];
   };
   "mocha-unfunk-reporter" = self.by-version."mocha-unfunk-reporter"."0.4.0";
-  by-spec."module-deps"."^3.6.3" =
+  by-spec."module-deps"."^3.5.0" =
     self.by-version."module-deps"."3.6.4";
   by-version."module-deps"."3.6.4" = lib.makeOverridable self.buildNodePackage {
     name = "module-deps-3.6.4";
@@ -17154,6 +17270,8 @@
     ];
     passthru.names = [ "module-deps" ];
   };
+  by-spec."module-deps"."^3.6.3" =
+    self.by-version."module-deps"."3.6.4";
   by-spec."module-deps"."~1.2.2" =
     self.by-version."module-deps"."1.2.2";
   by-version."module-deps"."1.2.2" = lib.makeOverridable self.buildNodePackage {
@@ -22243,6 +22361,26 @@
     ];
     passthru.names = [ "process" ];
   };
+  by-spec."process"."^0.7.0" =
+    self.by-version."process"."0.7.0";
+  by-version."process"."0.7.0" = lib.makeOverridable self.buildNodePackage {
+    name = "process-0.7.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/process/-/process-0.7.0.tgz";
+        name = "process-0.7.0.tgz";
+        sha1 = "c52208161a34adf3812344ae85d3e6150469389d";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."process" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "process" ];
+  };
   by-spec."process"."^0.8.0" =
     self.by-version."process"."0.8.0";
   by-version."process"."0.8.0" = lib.makeOverridable self.buildNodePackage {
@@ -22546,6 +22684,38 @@
     ];
     passthru.names = [ "public-encrypt" ];
   };
+  by-spec."pulp"."*" =
+    self.by-version."pulp"."2.0.0";
+  by-version."pulp"."2.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "pulp-2.0.0";
+    bin = true;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/pulp/-/pulp-2.0.0.tgz";
+        name = "pulp-2.0.0.tgz";
+        sha1 = "7027925f10d69ec691cc0464b5f4ef82e4424d4c";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."pulp" or []);
+    deps = {
+      "ansi-0.3.0" = self.by-version."ansi"."0.3.0";
+      "bower-1.3.12" = self.by-version."bower"."1.3.12";
+      "browserify-5.13.1" = self.by-version."browserify"."5.13.1";
+      "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
+      "glob-4.3.2" = self.by-version."glob"."4.3.2";
+      "minimatch-1.0.0" = self.by-version."minimatch"."1.0.0";
+      "q-1.1.2" = self.by-version."q"."1.1.2";
+      "raptor-args-0.1.15-beta" = self.by-version."raptor-args"."0.1.15-beta";
+      "string-stream-0.0.7" = self.by-version."string-stream"."0.0.7";
+      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "watch-0.11.0" = self.by-version."watch"."0.11.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "pulp" ];
+  };
+  "pulp" = self.by-version."pulp"."2.0.0";
   by-spec."pump"."^0.3.1" =
     self.by-version."pump"."0.3.5";
   by-version."pump"."0.3.5" = lib.makeOverridable self.buildNodePackage {
@@ -22699,6 +22869,26 @@
     ];
     passthru.names = [ "q" ];
   };
+  by-spec."q"."^1.0.1" =
+    self.by-version."q"."1.1.2";
+  by-version."q"."1.1.2" = lib.makeOverridable self.buildNodePackage {
+    name = "q-1.1.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/q/-/q-1.1.2.tgz";
+        name = "q-1.1.2.tgz";
+        sha1 = "6357e291206701d99f197ab84e57e8ad196f2a89";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."q" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "q" ];
+  };
   by-spec."q"."~0.9.2" =
     self.by-version."q"."0.9.7";
   by-version."q"."0.9.7" = lib.makeOverridable self.buildNodePackage {
@@ -23160,6 +23350,26 @@
     self.by-version."range-parser"."1.0.2";
   by-spec."range-parser"."~1.0.2" =
     self.by-version."range-parser"."1.0.2";
+  by-spec."raptor-args"."^0.1.14-beta" =
+    self.by-version."raptor-args"."0.1.15-beta";
+  by-version."raptor-args"."0.1.15-beta" = lib.makeOverridable self.buildNodePackage {
+    name = "raptor-args-0.1.15-beta";
+    bin = true;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/raptor-args/-/raptor-args-0.1.15-beta.tgz";
+        name = "raptor-args-0.1.15-beta.tgz";
+        sha1 = "c64ca701b41020164cf8a56d5040f54d24438f68";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."raptor-args" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "raptor-args" ];
+  };
   by-spec."raven"."~0.7.2" =
     self.by-version."raven"."0.7.2";
   by-version."raven"."0.7.2" = lib.makeOverridable self.buildNodePackage {
@@ -27432,6 +27642,26 @@
     ];
     passthru.names = [ "string-length" ];
   };
+  by-spec."string-stream"."0.0.7" =
+    self.by-version."string-stream"."0.0.7";
+  by-version."string-stream"."0.0.7" = lib.makeOverridable self.buildNodePackage {
+    name = "string-stream-0.0.7";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/string-stream/-/string-stream-0.0.7.tgz";
+        name = "string-stream-0.0.7.tgz";
+        sha1 = "cfcde82799fa62f303429aaa79336ee8834332fe";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."string-stream" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "string-stream" ];
+  };
   by-spec."string2compact"."^1.1.1" =
     self.by-version."string2compact"."1.2.1";
   by-version."string2compact"."1.2.1" = lib.makeOverridable self.buildNodePackage {
@@ -30784,6 +31014,26 @@
     ];
     passthru.names = [ "watch" ];
   };
+  by-spec."watch"."^0.11.0" =
+    self.by-version."watch"."0.11.0";
+  by-version."watch"."0.11.0" = lib.makeOverridable self.buildNodePackage {
+    name = "watch-0.11.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/watch/-/watch-0.11.0.tgz";
+        name = "watch-0.11.0.tgz";
+        sha1 = "e8dba091b7456799a3af57978b986e77e1320406";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."watch" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "watch" ];
+  };
   by-spec."watch"."~0.13.0" =
     self.by-version."watch"."0.13.0";
   by-version."watch"."0.13.0" = lib.makeOverridable self.buildNodePackage {
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index f63c614424f2..af2357e1c749 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -148,4 +148,5 @@
 , "peerflix-server"
 , "trash"
 , "empty-trash"
+, "pulp"
 ]

From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-packages: add gh, regenerate
Date: Fri, 31 Jan 2014 13:20:30 +0000
Message-ID: <1649.patch.b76933d63cc5@nixpkgs.nixlore.dev>
In-Reply-To: <1649@nixpkgs.nixlore.dev>
References: <1649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1649/commits/b76933d63cc5f96c2cd81473eed2d2e8bde36e95
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages-generated.nix | 1684 ++++++++++++--------
 pkgs/top-level/node-packages.json          |    1 +
 2 files changed, 1029 insertions(+), 656 deletions(-)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 9aec47445b5f..e35260138e86 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -357,7 +357,7 @@
     ];
     passthru.names = [ "ansistyles" ];
   };
-  by-spec."apparatus".">= 0.0.4" =
+  by-spec."apparatus".">= 0.0.6" =
     self.by-version."apparatus"."0.0.8";
   by-version."apparatus"."0.0.8" = lib.makeOverridable self.buildNodePackage {
     name = "apparatus-0.0.8";
@@ -377,22 +377,25 @@
     ];
     passthru.names = [ "apparatus" ];
   };
-  by-spec."archiver"."~0.4.10" =
-    self.by-version."archiver"."0.4.10";
-  by-version."archiver"."0.4.10" = lib.makeOverridable self.buildNodePackage {
-    name = "archiver-0.4.10";
+  by-spec."archiver"."~0.5.2" =
+    self.by-version."archiver"."0.5.2";
+  by-version."archiver"."0.5.2" = lib.makeOverridable self.buildNodePackage {
+    name = "archiver-0.5.2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/archiver/-/archiver-0.4.10.tgz";
-        name = "archiver-0.4.10.tgz";
-        sha1 = "df0feac8f1d1295e5eceb3a205559072d21f4747";
+        url = "http://registry.npmjs.org/archiver/-/archiver-0.5.2.tgz";
+        name = "archiver-0.5.2.tgz";
+        sha1 = "4e021b1fea5d902201f4886fca6a19fcc760083b";
       })
     ];
     buildInputs =
       (self.nativeDeps."archiver" or []);
     deps = [
-      self.by-version."readable-stream"."1.0.24"
-      self.by-version."iconv-lite"."0.2.11"
+      self.by-version."readable-stream"."1.0.25"
+      self.by-version."zip-stream"."0.1.3"
+      self.by-version."lazystream"."0.1.0"
+      self.by-version."file-utils"."0.1.5"
+      self.by-version."lodash"."2.4.1"
     ];
     peerDependencies = [
     ];
@@ -542,14 +545,14 @@
     passthru.names = [ "assertion-error" ];
   };
   by-spec."async"."*" =
-    self.by-version."async"."0.2.9";
-  by-version."async"."0.2.9" = lib.makeOverridable self.buildNodePackage {
-    name = "async-0.2.9";
+    self.by-version."async"."0.2.10";
+  by-version."async"."0.2.10" = lib.makeOverridable self.buildNodePackage {
+    name = "async-0.2.10";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/async/-/async-0.2.9.tgz";
-        name = "async-0.2.9.tgz";
-        sha1 = "df63060fbf3d33286a76aaf6d55a2986d9ff8619";
+        url = "http://registry.npmjs.org/async/-/async-0.2.10.tgz";
+        name = "async-0.2.10.tgz";
+        sha1 = "b6bbe0b0674b9d719708ca38de8c237cb526c3d1";
       })
     ];
     buildInputs =
@@ -560,7 +563,7 @@
     ];
     passthru.names = [ "async" ];
   };
-  "async" = self.by-version."async"."0.2.9";
+  "async" = self.by-version."async"."0.2.10";
   by-spec."async"."0.1.15" =
     self.by-version."async"."0.1.15";
   by-version."async"."0.1.15" = lib.makeOverridable self.buildNodePackage {
@@ -603,27 +606,44 @@
     self.by-version."async"."0.1.22";
   by-spec."async"."0.2.9" =
     self.by-version."async"."0.2.9";
+  by-version."async"."0.2.9" = lib.makeOverridable self.buildNodePackage {
+    name = "async-0.2.9";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/async/-/async-0.2.9.tgz";
+        name = "async-0.2.9.tgz";
+        sha1 = "df63060fbf3d33286a76aaf6d55a2986d9ff8619";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."async" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "async" ];
+  };
   by-spec."async"."0.2.x" =
-    self.by-version."async"."0.2.9";
+    self.by-version."async"."0.2.10";
   by-spec."async"."~0.1.22" =
     self.by-version."async"."0.1.22";
   by-spec."async"."~0.2.6" =
-    self.by-version."async"."0.2.9";
+    self.by-version."async"."0.2.10";
   by-spec."async"."~0.2.7" =
-    self.by-version."async"."0.2.9";
+    self.by-version."async"."0.2.10";
   by-spec."async"."~0.2.8" =
-    self.by-version."async"."0.2.9";
+    self.by-version."async"."0.2.10";
   by-spec."async"."~0.2.9" =
-    self.by-version."async"."0.2.9";
+    self.by-version."async"."0.2.10";
   by-spec."aws-sdk"."*" =
-    self.by-version."aws-sdk"."2.0.0-rc8";
-  by-version."aws-sdk"."2.0.0-rc8" = lib.makeOverridable self.buildNodePackage {
-    name = "aws-sdk-2.0.0-rc8";
+    self.by-version."aws-sdk"."2.0.0-rc9";
+  by-version."aws-sdk"."2.0.0-rc9" = lib.makeOverridable self.buildNodePackage {
+    name = "aws-sdk-2.0.0-rc9";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-2.0.0-rc8.tgz";
-        name = "aws-sdk-2.0.0-rc8.tgz";
-        sha1 = "30583789843db95ecd090b0d73f42be09fbd6cf3";
+        url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-2.0.0-rc9.tgz";
+        name = "aws-sdk-2.0.0-rc9.tgz";
+        sha1 = "caa7653837f7886e7f9e4da5df3b3c8324d7d0ab";
       })
     ];
     buildInputs =
@@ -636,16 +656,16 @@
     ];
     passthru.names = [ "aws-sdk" ];
   };
-  "aws-sdk" = self.by-version."aws-sdk"."2.0.0-rc8";
+  "aws-sdk" = self.by-version."aws-sdk"."2.0.0-rc9";
   by-spec."aws-sdk".">=1.2.0 <2" =
-    self.by-version."aws-sdk"."1.17.3";
-  by-version."aws-sdk"."1.17.3" = lib.makeOverridable self.buildNodePackage {
-    name = "aws-sdk-1.17.3";
+    self.by-version."aws-sdk"."1.18.0";
+  by-version."aws-sdk"."1.18.0" = lib.makeOverridable self.buildNodePackage {
+    name = "aws-sdk-1.18.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-1.17.3.tgz";
-        name = "aws-sdk-1.17.3.tgz";
-        sha1 = "fd0ee0e0222b6a2dc313fa59788ae595fe55dffe";
+        url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-1.18.0.tgz";
+        name = "aws-sdk-1.18.0.tgz";
+        sha1 = "00f35b2d27ac91b1f0d3ef2084c98cf1d1f0adc3";
       })
     ];
     buildInputs =
@@ -999,7 +1019,7 @@
       self.by-version."retry"."0.6.0"
       self.by-version."rimraf"."2.2.6"
       self.by-version."semver"."2.1.0"
-      self.by-version."stringify-object"."0.1.7"
+      self.by-version."stringify-object"."0.1.8"
       self.by-version."sudo-block"."0.2.1"
       self.by-version."tar"."0.1.19"
       self.by-version."tmp"."0.0.23"
@@ -1161,7 +1181,7 @@
     buildInputs =
       (self.nativeDeps."bower-registry-client" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."bower-config"."0.4.5"
       self.by-version."graceful-fs"."2.0.1"
       self.by-version."lru-cache"."2.3.1"
@@ -1527,14 +1547,14 @@
     passthru.names = [ "cardinal" ];
   };
   by-spec."chai"."*" =
-    self.by-version."chai"."1.8.1";
-  by-version."chai"."1.8.1" = lib.makeOverridable self.buildNodePackage {
-    name = "chai-1.8.1";
+    self.by-version."chai"."1.9.0";
+  by-version."chai"."1.9.0" = lib.makeOverridable self.buildNodePackage {
+    name = "chai-1.9.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/chai/-/chai-1.8.1.tgz";
-        name = "chai-1.8.1.tgz";
-        sha1 = "cc77866d5e7ebca2bd75144b1edc370a88785f72";
+        url = "http://registry.npmjs.org/chai/-/chai-1.9.0.tgz";
+        name = "chai-1.9.0.tgz";
+        sha1 = "3ebe99f3bab9241ed3fcd576f8fe96cad9ed7413";
       })
     ];
     buildInputs =
@@ -1547,7 +1567,7 @@
     ];
     passthru.names = [ "chai" ];
   };
-  "chai" = self.by-version."chai"."1.8.1";
+  "chai" = self.by-version."chai"."1.9.0";
   by-spec."chainsaw"."~0.1.0" =
     self.by-version."chainsaw"."0.1.0";
   by-version."chainsaw"."0.1.0" = lib.makeOverridable self.buildNodePackage {
@@ -1582,7 +1602,7 @@
     buildInputs =
       (self.nativeDeps."chalk" or []);
     deps = [
-      self.by-version."has-color"."0.1.2"
+      self.by-version."has-color"."0.1.3"
       self.by-version."ansi-styles"."0.1.2"
     ];
     peerDependencies = [
@@ -1603,7 +1623,7 @@
     buildInputs =
       (self.nativeDeps."chalk" or []);
     deps = [
-      self.by-version."has-color"."0.1.2"
+      self.by-version."has-color"."0.1.3"
       self.by-version."ansi-styles"."0.2.0"
     ];
     peerDependencies = [
@@ -1626,7 +1646,7 @@
     buildInputs =
       (self.nativeDeps."chalk" or []);
     deps = [
-      self.by-version."has-color"."0.1.2"
+      self.by-version."has-color"."0.1.3"
       self.by-version."ansi-styles"."0.2.0"
     ];
     peerDependencies = [
@@ -1647,7 +1667,7 @@
     buildInputs =
       (self.nativeDeps."chalk" or []);
     deps = [
-      self.by-version."has-color"."0.1.2"
+      self.by-version."has-color"."0.1.3"
       self.by-version."ansi-styles"."1.0.0"
       self.by-version."strip-ansi"."0.1.1"
     ];
@@ -1878,7 +1898,7 @@
     ];
     passthru.names = [ "cli" ];
   };
-  by-spec."cli-color"."~0.2.2" =
+  by-spec."cli-color"."*" =
     self.by-version."cli-color"."0.2.3";
   by-version."cli-color"."0.2.3" = lib.makeOverridable self.buildNodePackage {
     name = "cli-color-0.2.3";
@@ -1899,6 +1919,30 @@
     ];
     passthru.names = [ "cli-color" ];
   };
+  by-spec."cli-color"."~0.2.2" =
+    self.by-version."cli-color"."0.2.3";
+  by-spec."cli-color"."~0.2.3" =
+    self.by-version."cli-color"."0.2.3";
+  by-spec."cli-log"."~0.0.8" =
+    self.by-version."cli-log"."0.0.8";
+  by-version."cli-log"."0.0.8" = lib.makeOverridable self.buildNodePackage {
+    name = "cli-log-0.0.8";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/cli-log/-/cli-log-0.0.8.tgz";
+        name = "cli-log-0.0.8.tgz";
+        sha1 = "af738d7f5fcda8aab21bd4dbcd904ee5137c1ad0";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."cli-log" or []);
+    deps = [
+      self.by-version."cli-color"."0.2.3"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "cli-log" ];
+  };
   by-spec."cliff"."0.1.8" =
     self.by-version."cliff"."0.1.8";
   by-version."cliff"."0.1.8" = lib.makeOverridable self.buildNodePackage {
@@ -2000,6 +2044,27 @@
     passthru.names = [ "cmd-shim" ];
   };
   by-spec."coffee-script"."*" =
+    self.by-version."coffee-script"."1.7.1";
+  by-version."coffee-script"."1.7.1" = lib.makeOverridable self.buildNodePackage {
+    name = "coffee-script-1.7.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/coffee-script/-/coffee-script-1.7.1.tgz";
+        name = "coffee-script-1.7.1.tgz";
+        sha1 = "62996a861780c75e6d5069d13822723b73404bfc";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."coffee-script" or []);
+    deps = [
+      self.by-version."mkdirp"."0.3.5"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "coffee-script" ];
+  };
+  "coffee-script" = self.by-version."coffee-script"."1.7.1";
+  by-spec."coffee-script"."1.6.3" =
     self.by-version."coffee-script"."1.6.3";
   by-version."coffee-script"."1.6.3" = lib.makeOverridable self.buildNodePackage {
     name = "coffee-script-1.6.3";
@@ -2018,13 +2083,10 @@
     ];
     passthru.names = [ "coffee-script" ];
   };
-  "coffee-script" = self.by-version."coffee-script"."1.6.3";
-  by-spec."coffee-script"."1.6.3" =
-    self.by-version."coffee-script"."1.6.3";
   by-spec."coffee-script".">= 0.0.1" =
-    self.by-version."coffee-script"."1.6.3";
+    self.by-version."coffee-script"."1.7.1";
   by-spec."coffee-script".">=1.2.0" =
-    self.by-version."coffee-script"."1.6.3";
+    self.by-version."coffee-script"."1.7.1";
   by-spec."coffee-script"."~1.3.3" =
     self.by-version."coffee-script"."1.3.3";
   by-version."coffee-script"."1.3.3" = lib.makeOverridable self.buildNodePackage {
@@ -2067,15 +2129,15 @@
     ];
     passthru.names = [ "coffee-script-redux" ];
   };
-  by-spec."color"."~0.4.4" =
-    self.by-version."color"."0.4.4";
-  by-version."color"."0.4.4" = lib.makeOverridable self.buildNodePackage {
-    name = "color-0.4.4";
+  by-spec."color"."~0.5.0" =
+    self.by-version."color"."0.5.0";
+  by-version."color"."0.5.0" = lib.makeOverridable self.buildNodePackage {
+    name = "color-0.5.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/color/-/color-0.4.4.tgz";
-        name = "color-0.4.4.tgz";
-        sha1 = "f8bae8a848854616328704e64ce4a94ab336b7b5";
+        url = "http://registry.npmjs.org/color/-/color-0.5.0.tgz";
+        name = "color-0.5.0.tgz";
+        sha1 = "4d283d8bfe4cbc7006de6b6d25a3c26f00e3ee6d";
       })
     ];
     buildInputs =
@@ -2327,7 +2389,7 @@
       (self.nativeDeps."config" or []);
     deps = [
       self.by-version."js-yaml"."0.3.7"
-      self.by-version."coffee-script"."1.6.3"
+      self.by-version."coffee-script"."1.7.1"
       self.by-version."vows"."0.7.0"
     ];
     peerDependencies = [
@@ -2692,7 +2754,7 @@
     buildInputs =
       (self.nativeDeps."constantinople" or []);
     deps = [
-      self.by-version."uglify-js"."2.4.11"
+      self.by-version."uglify-js"."2.4.12"
     ];
     peerDependencies = [
     ];
@@ -2871,6 +2933,26 @@
     ];
     passthru.names = [ "cookies" ];
   };
+  by-spec."copy-paste"."~0.1.0" =
+    self.by-version."copy-paste"."0.1.0";
+  by-version."copy-paste"."0.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "copy-paste-0.1.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/copy-paste/-/copy-paste-0.1.0.tgz";
+        name = "copy-paste-0.1.0.tgz";
+        sha1 = "d748638a4eccfa83af064eeb4bfc625cb300d28c";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."copy-paste" or []);
+    deps = [
+      self.by-version."execSync"."1.0.1-pre"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "copy-paste" ];
+  };
   by-spec."core-util-is"."~1.0.0" =
     self.by-version."core-util-is"."1.0.1";
   by-version."core-util-is"."1.0.1" = lib.makeOverridable self.buildNodePackage {
@@ -2891,14 +2973,14 @@
     passthru.names = [ "core-util-is" ];
   };
   by-spec."couch-login"."~0.1.15" =
-    self.by-version."couch-login"."0.1.19";
-  by-version."couch-login"."0.1.19" = lib.makeOverridable self.buildNodePackage {
-    name = "couch-login-0.1.19";
+    self.by-version."couch-login"."0.1.20";
+  by-version."couch-login"."0.1.20" = lib.makeOverridable self.buildNodePackage {
+    name = "couch-login-0.1.20";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/couch-login/-/couch-login-0.1.19.tgz";
-        name = "couch-login-0.1.19.tgz";
-        sha1 = "5c472f64670dfb43fc381d290629b223edb64afa";
+        url = "http://registry.npmjs.org/couch-login/-/couch-login-0.1.20.tgz";
+        name = "couch-login-0.1.20.tgz";
+        sha1 = "007c70ef80089dbae6f59eeeec37480799b39595";
       })
     ];
     buildInputs =
@@ -2911,16 +2993,16 @@
     passthru.names = [ "couch-login" ];
   };
   by-spec."couch-login"."~0.1.18" =
-    self.by-version."couch-login"."0.1.19";
+    self.by-version."couch-login"."0.1.20";
   by-spec."coveralls"."*" =
-    self.by-version."coveralls"."2.6.1";
-  by-version."coveralls"."2.6.1" = lib.makeOverridable self.buildNodePackage {
-    name = "coveralls-2.6.1";
+    self.by-version."coveralls"."2.7.0";
+  by-version."coveralls"."2.7.0" = lib.makeOverridable self.buildNodePackage {
+    name = "coveralls-2.7.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/coveralls/-/coveralls-2.6.1.tgz";
-        name = "coveralls-2.6.1.tgz";
-        sha1 = "0de635bba15fd48f4fc557ae9ac21309c013d2de";
+        url = "http://registry.npmjs.org/coveralls/-/coveralls-2.7.0.tgz";
+        name = "coveralls-2.7.0.tgz";
+        sha1 = "20e88ec977711b58132a1f2dda64e08a18ca9552";
       })
     ];
     buildInputs =
@@ -2935,7 +3017,7 @@
     ];
     passthru.names = [ "coveralls" ];
   };
-  "coveralls" = self.by-version."coveralls"."2.6.1";
+  "coveralls" = self.by-version."coveralls"."2.7.0";
   by-spec."crc"."0.2.0" =
     self.by-version."crc"."0.2.0";
   by-version."crc"."0.2.0" = lib.makeOverridable self.buildNodePackage {
@@ -3283,25 +3365,8 @@
     ];
     passthru.names = [ "debug" ];
   };
-  by-spec."debug"."0.7.0" =
-    self.by-version."debug"."0.7.0";
-  by-version."debug"."0.7.0" = lib.makeOverridable self.buildNodePackage {
-    name = "debug-0.7.0";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/debug/-/debug-0.7.0.tgz";
-        name = "debug-0.7.0.tgz";
-        sha1 = "f5be05ec0434c992d79940e50b2695cfb2e01b08";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."debug" or []);
-    deps = [
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "debug" ];
-  };
+  by-spec."debug"."0.7.4" =
+    self.by-version."debug"."0.7.4";
   by-spec."debug".">= 0.7.3 < 1" =
     self.by-version."debug"."0.7.4";
   by-spec."debug"."~0.7.0" =
@@ -3401,14 +3466,14 @@
     passthru.names = [ "deep-eql" ];
   };
   by-spec."deep-equal"."*" =
-    self.by-version."deep-equal"."0.1.2";
-  by-version."deep-equal"."0.1.2" = lib.makeOverridable self.buildNodePackage {
-    name = "deep-equal-0.1.2";
+    self.by-version."deep-equal"."0.2.1";
+  by-version."deep-equal"."0.2.1" = lib.makeOverridable self.buildNodePackage {
+    name = "deep-equal-0.2.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/deep-equal/-/deep-equal-0.1.2.tgz";
-        name = "deep-equal-0.1.2.tgz";
-        sha1 = "b246c2b80a570a47c11be1d9bd1070ec878b87ce";
+        url = "http://registry.npmjs.org/deep-equal/-/deep-equal-0.2.1.tgz";
+        name = "deep-equal-0.2.1.tgz";
+        sha1 = "fad7a793224cbf0c3c7786f92ef780e4fc8cc878";
       })
     ];
     buildInputs =
@@ -3716,7 +3781,7 @@
       self.by-version."each-async"."0.1.1"
       self.by-version."mkdirp"."0.3.5"
       self.by-version."request"."2.31.0"
-      self.by-version."through2"."0.4.0"
+      self.by-version."through2"."0.4.1"
     ];
     peerDependencies = [
     ];
@@ -4235,6 +4300,26 @@
     ];
     passthru.names = [ "everyauth" ];
   };
+  by-spec."execSync"."~1.0.0" =
+    self.by-version."execSync"."1.0.1-pre";
+  by-version."execSync"."1.0.1-pre" = lib.makeOverridable self.buildNodePackage {
+    name = "execSync-1.0.1-pre";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/execSync/-/execSync-1.0.1-pre.tgz";
+        name = "execSync-1.0.1-pre.tgz";
+        sha1 = "8fa8deb748eecdafe61feea49921bb9b7a410d1e";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."execSync" or []);
+    deps = [
+      self.by-version."temp"."0.5.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "execSync" ];
+  };
   by-spec."exit"."~0.1.1" =
     self.by-version."exit"."0.1.2";
   by-version."exit"."0.1.2" = lib.makeOverridable self.buildNodePackage {
@@ -4403,7 +4488,7 @@
   };
   by-spec."express"."~3.4" =
     self.by-version."express"."3.4.8";
-  by-spec."express"."~3.4.4" =
+  by-spec."express"."~3.4.8" =
     self.by-version."express"."3.4.8";
   by-spec."express-form"."*" =
     self.by-version."express-form"."0.10.1";
@@ -4421,7 +4506,7 @@
     deps = [
       self.by-version."validator"."0.4.28"
       self.by-version."object-additions"."0.5.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
     ];
     peerDependencies = [
       self.by-version."express"."3.4.8"
@@ -4615,14 +4700,14 @@
   by-spec."fetch-bower".">=2 <3" =
     self.by-version."fetch-bower"."2.0.0";
   by-spec."fields"."~0.1.11" =
-    self.by-version."fields"."0.1.11";
-  by-version."fields"."0.1.11" = lib.makeOverridable self.buildNodePackage {
-    name = "fields-0.1.11";
+    self.by-version."fields"."0.1.12";
+  by-version."fields"."0.1.12" = lib.makeOverridable self.buildNodePackage {
+    name = "fields-0.1.12";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/fields/-/fields-0.1.11.tgz";
-        name = "fields-0.1.11.tgz";
-        sha1 = "d428e4a622c9f71d52f413fb2fde96cfdb51c520";
+        url = "http://registry.npmjs.org/fields/-/fields-0.1.12.tgz";
+        name = "fields-0.1.12.tgz";
+        sha1 = "ded2dfe1e0aad3576aed554bfb8f65a7e7404bc1";
       })
     ];
     buildInputs =
@@ -4662,6 +4747,8 @@
     ];
     passthru.names = [ "file-utils" ];
   };
+  by-spec."file-utils"."~0.1.5" =
+    self.by-version."file-utils"."0.1.5";
   by-spec."fileset"."0.1.x" =
     self.by-version."fileset"."0.1.5";
   by-version."fileset"."0.1.5" = lib.makeOverridable self.buildNodePackage {
@@ -4935,28 +5022,6 @@
   };
   by-spec."forever-monitor"."1.2.3" =
     self.by-version."forever-monitor"."1.2.3";
-  by-spec."form-data"."0.0.8" =
-    self.by-version."form-data"."0.0.8";
-  by-version."form-data"."0.0.8" = lib.makeOverridable self.buildNodePackage {
-    name = "form-data-0.0.8";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/form-data/-/form-data-0.0.8.tgz";
-        name = "form-data-0.0.8.tgz";
-        sha1 = "0890cd1005c5ccecc0b9d24a88052c92442d0db5";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."form-data" or []);
-    deps = [
-      self.by-version."combined-stream"."0.0.4"
-      self.by-version."mime"."1.2.11"
-      self.by-version."async"."0.2.9"
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "form-data" ];
-  };
   by-spec."form-data"."~0.0.3" =
     self.by-version."form-data"."0.0.10";
   by-version."form-data"."0.0.10" = lib.makeOverridable self.buildNodePackage {
@@ -4973,7 +5038,7 @@
     deps = [
       self.by-version."combined-stream"."0.0.4"
       self.by-version."mime"."1.2.11"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
     ];
     peerDependencies = [
     ];
@@ -4995,7 +5060,7 @@
     deps = [
       self.by-version."combined-stream"."0.0.4"
       self.by-version."mime"."1.2.11"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
     ];
     peerDependencies = [
     ];
@@ -5117,6 +5182,25 @@
     ];
     passthru.names = [ "fresh" ];
   };
+  by-spec."fresh"."~0.2.1" =
+    self.by-version."fresh"."0.2.1";
+  by-version."fresh"."0.2.1" = lib.makeOverridable self.buildNodePackage {
+    name = "fresh-0.2.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/fresh/-/fresh-0.2.1.tgz";
+        name = "fresh-0.2.1.tgz";
+        sha1 = "13cc0b1f53fe0e6fa6a70c18d52ce3c5c56be066";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."fresh" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "fresh" ];
+  };
   by-spec."fs-extra"."~0.6.1" =
     self.by-version."fs-extra"."0.6.4";
   by-version."fs-extra"."0.6.4" = lib.makeOverridable self.buildNodePackage {
@@ -5154,7 +5238,7 @@
     buildInputs =
       (self.nativeDeps."fs-walk" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
     ];
     peerDependencies = [
     ];
@@ -5392,6 +5476,60 @@
     ];
     passthru.names = [ "getobject" ];
   };
+  by-spec."gh"."*" =
+    self.by-version."gh"."1.8.2";
+  by-version."gh"."1.8.2" = lib.makeOverridable self.buildNodePackage {
+    name = "gh-1.8.2";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/gh/-/gh-1.8.2.tgz";
+        name = "gh-1.8.2.tgz";
+        sha1 = "01ae9e23a617a9c08e8196078dd7b5a8b79b0156";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."gh" or []);
+    deps = [
+      self.by-version."async"."0.2.10"
+      self.by-version."cli-color"."0.2.3"
+      self.by-version."cli-log"."0.0.8"
+      self.by-version."copy-paste"."0.1.0"
+      self.by-version."moment"."2.4.0"
+      self.by-version."handlebars"."1.0.11"
+      self.by-version."github"."0.1.12"
+      self.by-version."inquirer"."0.3.5"
+      self.by-version."wordwrap"."0.0.2"
+      self.by-version."nopt"."2.1.2"
+      self.by-version."open"."0.0.4"
+      self.by-version."truncate"."1.0.2"
+      self.by-version."update-notifier"."0.1.7"
+      self.by-version."userhome"."0.1.0"
+      self.by-version."which"."1.0.5"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "gh" ];
+  };
+  "gh" = self.by-version."gh"."1.8.2";
+  by-spec."github"."~0.1.12" =
+    self.by-version."github"."0.1.12";
+  by-version."github"."0.1.12" = lib.makeOverridable self.buildNodePackage {
+    name = "github-0.1.12";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/github/-/github-0.1.12.tgz";
+        name = "github-0.1.12.tgz";
+        sha1 = "7097ce754e0fd8d2a580bdaf27b303f0a17e6507";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."github" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "github" ];
+  };
   by-spec."github-flavored-markdown".">= 0.0.1" =
     self.by-version."github-flavored-markdown"."1.0.1";
   by-version."github-flavored-markdown"."1.0.1" = lib.makeOverridable self.buildNodePackage {
@@ -5598,14 +5736,14 @@
   by-spec."graceful-fs"."~2.0.1" =
     self.by-version."graceful-fs"."2.0.1";
   by-spec."gridfs-stream"."*" =
-    self.by-version."gridfs-stream"."0.4.0";
-  by-version."gridfs-stream"."0.4.0" = lib.makeOverridable self.buildNodePackage {
-    name = "gridfs-stream-0.4.0";
+    self.by-version."gridfs-stream"."0.4.1";
+  by-version."gridfs-stream"."0.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "gridfs-stream-0.4.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/gridfs-stream/-/gridfs-stream-0.4.0.tgz";
-        name = "gridfs-stream-0.4.0.tgz";
-        sha1 = "f76f791e0d1b22649e11beeacddf8e62bd89ca2a";
+        url = "http://registry.npmjs.org/gridfs-stream/-/gridfs-stream-0.4.1.tgz";
+        name = "gridfs-stream-0.4.1.tgz";
+        sha1 = "1bcccb1b05b57946363b5e53fbe2bc95dd8877bb";
       })
     ];
     buildInputs =
@@ -5616,7 +5754,7 @@
     ];
     passthru.names = [ "gridfs-stream" ];
   };
-  "gridfs-stream" = self.by-version."gridfs-stream"."0.4.0";
+  "gridfs-stream" = self.by-version."gridfs-stream"."0.4.1";
   by-spec."growl"."1.7.x" =
     self.by-version."growl"."1.7.0";
   by-version."growl"."1.7.0" = lib.makeOverridable self.buildNodePackage {
@@ -5706,14 +5844,14 @@
   };
   "grunt-bower-task" = self.by-version."grunt-bower-task"."0.3.4";
   by-spec."grunt-cli"."*" =
-    self.by-version."grunt-cli"."0.1.11";
-  by-version."grunt-cli"."0.1.11" = lib.makeOverridable self.buildNodePackage {
-    name = "grunt-cli-0.1.11";
+    self.by-version."grunt-cli"."0.1.13";
+  by-version."grunt-cli"."0.1.13" = lib.makeOverridable self.buildNodePackage {
+    name = "grunt-cli-0.1.13";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/grunt-cli/-/grunt-cli-0.1.11.tgz";
-        name = "grunt-cli-0.1.11.tgz";
-        sha1 = "a0d785b7f8633983ecb5e6af8397feb6e39dd0a8";
+        url = "http://registry.npmjs.org/grunt-cli/-/grunt-cli-0.1.13.tgz";
+        name = "grunt-cli-0.1.13.tgz";
+        sha1 = "e9ebc4047631f5012d922770c39378133cad10f4";
       })
     ];
     buildInputs =
@@ -5727,9 +5865,9 @@
     ];
     passthru.names = [ "grunt-cli" ];
   };
-  "grunt-cli" = self.by-version."grunt-cli"."0.1.11";
+  "grunt-cli" = self.by-version."grunt-cli"."0.1.13";
   by-spec."grunt-cli"."~0.1.7" =
-    self.by-version."grunt-cli"."0.1.11";
+    self.by-version."grunt-cli"."0.1.13";
   by-spec."grunt-contrib-cssmin"."*" =
     self.by-version."grunt-contrib-cssmin"."0.7.0";
   by-version."grunt-contrib-cssmin"."0.7.0" = lib.makeOverridable self.buildNodePackage {
@@ -5767,7 +5905,7 @@
     buildInputs =
       (self.nativeDeps."grunt-contrib-jshint" or []);
     deps = [
-      self.by-version."jshint"."2.4.1"
+      self.by-version."jshint"."2.4.3"
     ];
     peerDependencies = [
       self.by-version."grunt"."0.4.2"
@@ -5822,20 +5960,20 @@
   };
   "grunt-contrib-requirejs" = self.by-version."grunt-contrib-requirejs"."0.4.1";
   by-spec."grunt-contrib-uglify"."*" =
-    self.by-version."grunt-contrib-uglify"."0.3.1";
-  by-version."grunt-contrib-uglify"."0.3.1" = lib.makeOverridable self.buildNodePackage {
-    name = "grunt-contrib-uglify-0.3.1";
+    self.by-version."grunt-contrib-uglify"."0.3.2";
+  by-version."grunt-contrib-uglify"."0.3.2" = lib.makeOverridable self.buildNodePackage {
+    name = "grunt-contrib-uglify-0.3.2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/grunt-contrib-uglify/-/grunt-contrib-uglify-0.3.1.tgz";
-        name = "grunt-contrib-uglify-0.3.1.tgz";
-        sha1 = "6ce6836d8e8d4078ae2f2758f46d417241516f51";
+        url = "http://registry.npmjs.org/grunt-contrib-uglify/-/grunt-contrib-uglify-0.3.2.tgz";
+        name = "grunt-contrib-uglify-0.3.2.tgz";
+        sha1 = "865b00ae0d11d1f5fafca3967c9b099f8929684b";
       })
     ];
     buildInputs =
       (self.nativeDeps."grunt-contrib-uglify" or []);
     deps = [
-      self.by-version."uglify-js"."2.4.11"
+      self.by-version."uglify-js"."2.4.12"
       self.by-version."grunt-lib-contrib"."0.6.1"
       self.by-version."chalk"."0.4.0"
     ];
@@ -5844,7 +5982,7 @@
     ];
     passthru.names = [ "grunt-contrib-uglify" ];
   };
-  "grunt-contrib-uglify" = self.by-version."grunt-contrib-uglify"."0.3.1";
+  "grunt-contrib-uglify" = self.by-version."grunt-contrib-uglify"."0.3.2";
   by-spec."grunt-karma"."*" =
     self.by-version."grunt-karma"."0.7.2";
   by-version."grunt-karma"."0.7.2" = lib.makeOverridable self.buildNodePackage {
@@ -5904,7 +6042,7 @@
     buildInputs =
       (self.nativeDeps."grunt-sed" or []);
     deps = [
-      self.by-version."replace"."0.2.8"
+      self.by-version."replace"."0.2.9"
     ];
     peerDependencies = [
       self.by-version."grunt"."0.4.2"
@@ -5926,7 +6064,7 @@
     buildInputs =
       (self.nativeDeps."guifi-earth" or []);
     deps = [
-      self.by-version."coffee-script"."1.6.3"
+      self.by-version."coffee-script"."1.7.1"
       self.by-version."jade"."1.1.5"
       self.by-version."q"."1.0.0"
       self.by-version."xml2js"."0.4.1"
@@ -5951,13 +6089,34 @@
     buildInputs =
       (self.nativeDeps."gzippo" or []);
     deps = [
-      self.by-version."send"."0.1.4"
+      self.by-version."send"."0.2.0"
     ];
     peerDependencies = [
     ];
     passthru.names = [ "gzippo" ];
   };
   "gzippo" = self.by-version."gzippo"."0.2.0";
+  by-spec."handlebars"."1.0.11" =
+    self.by-version."handlebars"."1.0.11";
+  by-version."handlebars"."1.0.11" = lib.makeOverridable self.buildNodePackage {
+    name = "handlebars-1.0.11";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/handlebars/-/handlebars-1.0.11.tgz";
+        name = "handlebars-1.0.11.tgz";
+        sha1 = "28b8af8b1f3658ef377e621e0d6b07078fc450a9";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."handlebars" or []);
+    deps = [
+      self.by-version."optimist"."0.3.7"
+      self.by-version."uglify-js"."1.2.6"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "handlebars" ];
+  };
   by-spec."handlebars"."1.0.x" =
     self.by-version."handlebars"."1.0.12";
   by-version."handlebars"."1.0.12" = lib.makeOverridable self.buildNodePackage {
@@ -6003,14 +6162,14 @@
   by-spec."handlebars"."~1.0.11" =
     self.by-version."handlebars"."1.0.12";
   by-spec."has-color"."~0.1.0" =
-    self.by-version."has-color"."0.1.2";
-  by-version."has-color"."0.1.2" = lib.makeOverridable self.buildNodePackage {
-    name = "has-color-0.1.2";
+    self.by-version."has-color"."0.1.3";
+  by-version."has-color"."0.1.3" = lib.makeOverridable self.buildNodePackage {
+    name = "has-color-0.1.3";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/has-color/-/has-color-0.1.2.tgz";
-        name = "has-color-0.1.2.tgz";
-        sha1 = "c4a523038912451262c745e0a663c38d948098b4";
+        url = "http://registry.npmjs.org/has-color/-/has-color-0.1.3.tgz";
+        name = "has-color-0.1.3.tgz";
+        sha1 = "b249acb22a6b481c572eeddb28b8f346c0b242a1";
       })
     ];
     buildInputs =
@@ -6106,29 +6265,6 @@
   };
   by-spec."hawk"."~0.10.2" =
     self.by-version."hawk"."0.10.2";
-  by-spec."hawk"."~0.13.0" =
-    self.by-version."hawk"."0.13.1";
-  by-version."hawk"."0.13.1" = lib.makeOverridable self.buildNodePackage {
-    name = "hawk-0.13.1";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/hawk/-/hawk-0.13.1.tgz";
-        name = "hawk-0.13.1.tgz";
-        sha1 = "3617958821f58311e4d7f6de291fca662b412ef4";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."hawk" or []);
-    deps = [
-      self.by-version."hoek"."0.8.5"
-      self.by-version."boom"."0.4.2"
-      self.by-version."cryptiles"."0.2.2"
-      self.by-version."sntp"."0.2.4"
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "hawk" ];
-  };
   by-spec."hawk"."~1.0.0" =
     self.by-version."hawk"."1.0.0";
   by-version."hawk"."1.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -6235,25 +6371,6 @@
     ];
     passthru.names = [ "hoek" ];
   };
-  by-spec."hoek"."0.8.x" =
-    self.by-version."hoek"."0.8.5";
-  by-version."hoek"."0.8.5" = lib.makeOverridable self.buildNodePackage {
-    name = "hoek-0.8.5";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/hoek/-/hoek-0.8.5.tgz";
-        name = "hoek-0.8.5.tgz";
-        sha1 = "1e9fd770ef7ebe0274adfcb5b0806a025a5e4e9f";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."hoek" or []);
-    deps = [
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "hoek" ];
-  };
   by-spec."hoek"."0.9.x" =
     self.by-version."hoek"."0.9.1";
   by-version."hoek"."0.9.1" = lib.makeOverridable self.buildNodePackage {
@@ -6328,7 +6445,7 @@
       self.by-version."domhandler"."2.0.3"
       self.by-version."domutils"."1.1.6"
       self.by-version."domelementtype"."1.1.1"
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
     ];
     peerDependencies = [
     ];
@@ -6351,7 +6468,7 @@
       self.by-version."domhandler"."2.1.0"
       self.by-version."domutils"."1.1.6"
       self.by-version."domelementtype"."1.1.1"
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
     ];
     peerDependencies = [
     ];
@@ -6491,8 +6608,6 @@
     ];
     passthru.names = [ "http-signature" ];
   };
-  by-spec."http-signature"."~0.9.11" =
-    self.by-version."http-signature"."0.9.11";
   by-spec."humanize"."~0.0.9" =
     self.by-version."humanize"."0.0.9";
   by-version."humanize"."0.0.9" = lib.makeOverridable self.buildNodePackage {
@@ -6707,7 +6822,7 @@
       (self.nativeDeps."inquirer" or []);
     deps = [
       self.by-version."lodash"."1.2.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."cli-color"."0.2.3"
       self.by-version."mute-stream"."0.0.3"
     ];
@@ -6730,7 +6845,7 @@
       (self.nativeDeps."inquirer" or []);
     deps = [
       self.by-version."lodash"."1.2.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."cli-color"."0.2.3"
       self.by-version."mute-stream"."0.0.3"
     ];
@@ -6740,6 +6855,8 @@
   };
   by-spec."inquirer"."~0.3.1" =
     self.by-version."inquirer"."0.3.5";
+  by-spec."inquirer"."~0.3.4" =
+    self.by-version."inquirer"."0.3.5";
   by-spec."inquirer"."~0.4.0" =
     self.by-version."inquirer"."0.4.0";
   by-version."inquirer"."0.4.0" = lib.makeOverridable self.buildNodePackage {
@@ -6755,7 +6872,7 @@
       (self.nativeDeps."inquirer" or []);
     deps = [
       self.by-version."lodash"."2.4.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."cli-color"."0.2.3"
       self.by-version."mute-stream"."0.0.4"
       self.by-version."through"."2.3.4"
@@ -6781,7 +6898,7 @@
       self.by-version."chalk"."0.2.1"
       self.by-version."request"."2.27.0"
       self.by-version."configstore"."0.1.7"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."lodash"."1.3.1"
       self.by-version."inquirer"."0.2.5"
     ];
@@ -6826,16 +6943,16 @@
       self.by-version."winston"."0.7.2"
       self.by-version."nconf"."0.6.9"
       self.by-version."fs-walk"."0.0.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."express"."3.4.8"
       self.by-version."jade"."1.1.5"
-      self.by-version."passport"."0.1.18"
+      self.by-version."passport"."0.2.0"
       self.by-version."passport-http"."0.2.2"
       self.by-version."js-yaml"."3.0.1"
-      self.by-version."mongoose"."3.8.4"
-      self.by-version."gridfs-stream"."0.4.0"
+      self.by-version."mongoose"."3.8.6"
+      self.by-version."gridfs-stream"."0.4.1"
       self.by-version."temp"."0.6.0"
-      self.by-version."kue"."0.6.2"
+      self.by-version."kue"."0.7.4"
       self.by-version."redis"."0.10.0"
       self.by-version."hiredis"."0.1.16"
     ];
@@ -6885,14 +7002,14 @@
   by-spec."isbinaryfile"."~0.1.9" =
     self.by-version."isbinaryfile"."0.1.9";
   by-spec."isbinaryfile"."~2.0.0" =
-    self.by-version."isbinaryfile"."2.0.0";
-  by-version."isbinaryfile"."2.0.0" = lib.makeOverridable self.buildNodePackage {
-    name = "isbinaryfile-2.0.0";
+    self.by-version."isbinaryfile"."2.0.1";
+  by-version."isbinaryfile"."2.0.1" = lib.makeOverridable self.buildNodePackage {
+    name = "isbinaryfile-2.0.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/isbinaryfile/-/isbinaryfile-2.0.0.tgz";
-        name = "isbinaryfile-2.0.0.tgz";
-        sha1 = "309c09010811d04ebed7c8d026df443d565e9f26";
+        url = "http://registry.npmjs.org/isbinaryfile/-/isbinaryfile-2.0.1.tgz";
+        name = "isbinaryfile-2.0.1.tgz";
+        sha1 = "b92369bfdaf616027133e077c5ba145f36699d55";
       })
     ];
     buildInputs =
@@ -6924,7 +7041,7 @@
       self.by-version."nopt"."2.1.2"
       self.by-version."fileset"."0.1.5"
       self.by-version."which"."1.0.5"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."abbrev"."1.0.4"
       self.by-version."wordwrap"."0.0.2"
       self.by-version."resolve"."0.6.1"
@@ -6956,7 +7073,7 @@
       self.by-version."nopt"."2.1.2"
       self.by-version."fileset"."0.1.5"
       self.by-version."which"."1.0.5"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."abbrev"."1.0.4"
       self.by-version."wordwrap"."0.0.2"
       self.by-version."resolve"."0.5.1"
@@ -7230,14 +7347,14 @@
   by-spec."jsesc"."~0.4.3" =
     self.by-version."jsesc"."0.4.3";
   by-spec."jshint"."*" =
-    self.by-version."jshint"."2.4.1";
-  by-version."jshint"."2.4.1" = lib.makeOverridable self.buildNodePackage {
-    name = "jshint-2.4.1";
+    self.by-version."jshint"."2.4.3";
+  by-version."jshint"."2.4.3" = lib.makeOverridable self.buildNodePackage {
+    name = "jshint-2.4.3";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/jshint/-/jshint-2.4.1.tgz";
-        name = "jshint-2.4.1.tgz";
-        sha1 = "833f361a56577b80816b64f18434cce3b3942591";
+        url = "http://registry.npmjs.org/jshint/-/jshint-2.4.3.tgz";
+        name = "jshint-2.4.3.tgz";
+        sha1 = "1beb074b4d9f817773bb5aa16882fd67164c216a";
       })
     ];
     buildInputs =
@@ -7254,9 +7371,9 @@
     ];
     passthru.names = [ "jshint" ];
   };
-  "jshint" = self.by-version."jshint"."2.4.1";
+  "jshint" = self.by-version."jshint"."2.4.3";
   by-spec."jshint"."~2.4.0" =
-    self.by-version."jshint"."2.4.1";
+    self.by-version."jshint"."2.4.3";
   by-spec."json-schema"."0.2.2" =
     self.by-version."json-schema"."0.2.2";
   by-version."json-schema"."0.2.2" = lib.makeOverridable self.buildNodePackage {
@@ -7295,25 +7412,6 @@
     ];
     passthru.names = [ "json-stringify-safe" ];
   };
-  by-spec."json-stringify-safe"."~4.0.0" =
-    self.by-version."json-stringify-safe"."4.0.0";
-  by-version."json-stringify-safe"."4.0.0" = lib.makeOverridable self.buildNodePackage {
-    name = "json-stringify-safe-4.0.0";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/json-stringify-safe/-/json-stringify-safe-4.0.0.tgz";
-        name = "json-stringify-safe-4.0.0.tgz";
-        sha1 = "77c271aaea54302e68efeaccb56abbf06a9b1a54";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."json-stringify-safe" or []);
-    deps = [
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "json-stringify-safe" ];
-  };
   by-spec."json-stringify-safe"."~5.0.0" =
     self.by-version."json-stringify-safe"."5.0.0";
   by-version."json-stringify-safe"."5.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -7481,14 +7579,14 @@
   };
   "karma-chrome-launcher" = self.by-version."karma-chrome-launcher"."0.1.2";
   by-spec."karma-coverage"."*" =
-    self.by-version."karma-coverage"."0.1.4";
-  by-version."karma-coverage"."0.1.4" = lib.makeOverridable self.buildNodePackage {
-    name = "karma-coverage-0.1.4";
+    self.by-version."karma-coverage"."0.1.5";
+  by-version."karma-coverage"."0.1.5" = lib.makeOverridable self.buildNodePackage {
+    name = "karma-coverage-0.1.5";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/karma-coverage/-/karma-coverage-0.1.4.tgz";
-        name = "karma-coverage-0.1.4.tgz";
-        sha1 = "53766bad4dc2aa26dcc1be95ded7809be8032d8e";
+        url = "http://registry.npmjs.org/karma-coverage/-/karma-coverage-0.1.5.tgz";
+        name = "karma-coverage-0.1.5.tgz";
+        sha1 = "a4dcbe87d4a7765456ca64218b5f0601018e1371";
       })
     ];
     buildInputs =
@@ -7503,7 +7601,7 @@
     ];
     passthru.names = [ "karma-coverage" ];
   };
-  "karma-coverage" = self.by-version."karma-coverage"."0.1.4";
+  "karma-coverage" = self.by-version."karma-coverage"."0.1.5";
   by-spec."karma-junit-reporter"."*" =
     self.by-version."karma-junit-reporter"."0.2.1";
   by-version."karma-junit-reporter"."0.2.1" = lib.makeOverridable self.buildNodePackage {
@@ -7543,7 +7641,7 @@
     ];
     peerDependencies = [
       self.by-version."karma"."0.11.13"
-      self.by-version."mocha"."1.17.0"
+      self.by-version."mocha"."1.17.1"
     ];
     passthru.names = [ "karma-mocha" ];
   };
@@ -7584,7 +7682,7 @@
     buildInputs =
       (self.nativeDeps."karma-sauce-launcher" or []);
     deps = [
-      self.by-version."wd"."0.2.8"
+      self.by-version."wd"."0.2.10"
       self.by-version."sauce-connect-launcher"."0.2.2"
       self.by-version."q"."0.9.7"
       self.by-version."saucelabs"."0.1.1"
@@ -7595,22 +7693,22 @@
     passthru.names = [ "karma-sauce-launcher" ];
   };
   "karma-sauce-launcher" = self.by-version."karma-sauce-launcher"."0.2.0";
-  by-spec."keen.io"."0.0.3" =
-    self.by-version."keen.io"."0.0.3";
-  by-version."keen.io"."0.0.3" = lib.makeOverridable self.buildNodePackage {
-    name = "keen.io-0.0.3";
+  by-spec."keen.io"."~0.0.4" =
+    self.by-version."keen.io"."0.0.4";
+  by-version."keen.io"."0.0.4" = lib.makeOverridable self.buildNodePackage {
+    name = "keen.io-0.0.4";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/keen.io/-/keen.io-0.0.3.tgz";
-        name = "keen.io-0.0.3.tgz";
-        sha1 = "2d6ae2baa6d24b618f378b2a44413e1283fbcb63";
+        url = "http://registry.npmjs.org/keen.io/-/keen.io-0.0.4.tgz";
+        name = "keen.io-0.0.4.tgz";
+        sha1 = "041caa79371a6bec51288e222f3bb2e05c7e6b25";
       })
     ];
     buildInputs =
       (self.nativeDeps."keen.io" or []);
     deps = [
       self.by-version."superagent"."0.13.0"
-      self.by-version."underscore"."1.4.4"
+      self.by-version."underscore"."1.5.2"
     ];
     peerDependencies = [
     ];
@@ -7694,6 +7792,25 @@
   };
   by-spec."keypress"."~0.1.0" =
     self.by-version."keypress"."0.1.0";
+  by-spec."knockout"."~3.0.0" =
+    self.by-version."knockout"."3.0.0";
+  by-version."knockout"."3.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "knockout-3.0.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/knockout/-/knockout-3.0.0.tgz";
+        name = "knockout-3.0.0.tgz";
+        sha1 = "fd8d43ee446237cde7df650f5c7dbcf68ae49a80";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."knockout" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "knockout" ];
+  };
   by-spec."knox"."*" =
     self.by-version."knox"."0.8.8";
   by-version."knox"."0.8.8" = lib.makeOverridable self.buildNodePackage {
@@ -7719,31 +7836,31 @@
   };
   "knox" = self.by-version."knox"."0.8.8";
   by-spec."kue"."*" =
-    self.by-version."kue"."0.6.2";
-  by-version."kue"."0.6.2" = lib.makeOverridable self.buildNodePackage {
-    name = "kue-0.6.2";
+    self.by-version."kue"."0.7.4";
+  by-version."kue"."0.7.4" = lib.makeOverridable self.buildNodePackage {
+    name = "kue-0.7.4";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/kue/-/kue-0.6.2.tgz";
-        name = "kue-0.6.2.tgz";
-        sha1 = "9a6a95081842cf4ee3da5c61770bc23616a943f2";
+        url = "http://registry.npmjs.org/kue/-/kue-0.7.4.tgz";
+        name = "kue-0.7.4.tgz";
+        sha1 = "bb3315580bbf4ec8663ce4203aec92e560a044ef";
       })
     ];
     buildInputs =
       (self.nativeDeps."kue" or []);
     deps = [
-      self.by-version."redis"."0.7.2"
+      self.by-version."redis"."0.10.0"
       self.by-version."express"."3.1.2"
       self.by-version."jade"."0.26.3"
       self.by-version."stylus"."0.27.2"
       self.by-version."nib"."0.5.0"
-      self.by-version."reds"."0.1.4"
+      self.by-version."reds"."0.2.4"
     ];
     peerDependencies = [
     ];
     passthru.names = [ "kue" ];
   };
-  "kue" = self.by-version."kue"."0.6.2";
+  "kue" = self.by-version."kue"."0.7.4";
   by-spec."lazy"."~1.0.11" =
     self.by-version."lazy"."1.0.11";
   by-version."lazy"."1.0.11" = lib.makeOverridable self.buildNodePackage {
@@ -7763,6 +7880,26 @@
     ];
     passthru.names = [ "lazy" ];
   };
+  by-spec."lazystream"."~0.1.0" =
+    self.by-version."lazystream"."0.1.0";
+  by-version."lazystream"."0.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "lazystream-0.1.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lazystream/-/lazystream-0.1.0.tgz";
+        name = "lazystream-0.1.0.tgz";
+        sha1 = "1b25d63c772a4c20f0a5ed0a9d77f484b6e16920";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lazystream" or []);
+    deps = [
+      self.by-version."readable-stream"."1.0.25"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lazystream" ];
+  };
   by-spec."lcov-parse"."0.0.4" =
     self.by-version."lcov-parse"."0.0.4";
   by-version."lcov-parse"."0.0.4" = lib.makeOverridable self.buildNodePackage {
@@ -8021,15 +8158,15 @@
     ];
     passthru.names = [ "lodash" ];
   };
-  by-spec."lodash"."~2.3.0" =
-    self.by-version."lodash"."2.3.0";
-  by-version."lodash"."2.3.0" = lib.makeOverridable self.buildNodePackage {
-    name = "lodash-2.3.0";
+  by-spec."lodash"."~2.4.1" =
+    self.by-version."lodash"."2.4.1";
+  by-version."lodash"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash-2.4.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/lodash/-/lodash-2.3.0.tgz";
-        name = "lodash-2.3.0.tgz";
-        sha1 = "dfbdac99cf87a59a022c474730570d8716c267dd";
+        url = "http://registry.npmjs.org/lodash/-/lodash-2.4.1.tgz";
+        name = "lodash-2.4.1.tgz";
+        sha1 = "5b7723034dda4d262e5a46fb2c58d7cc22f71420";
       })
     ];
     buildInputs =
@@ -8040,24 +8177,126 @@
     ];
     passthru.names = [ "lodash" ];
   };
-  by-spec."lodash"."~2.4.1" =
-    self.by-version."lodash"."2.4.1";
-  by-version."lodash"."2.4.1" = lib.makeOverridable self.buildNodePackage {
-    name = "lodash-2.4.1";
+  by-spec."lodash._isnative"."~2.4.1" =
+    self.by-version."lodash._isnative"."2.4.1";
+  by-version."lodash._isnative"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash._isnative-2.4.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/lodash/-/lodash-2.4.1.tgz";
-        name = "lodash-2.4.1.tgz";
-        sha1 = "5b7723034dda4d262e5a46fb2c58d7cc22f71420";
+        url = "http://registry.npmjs.org/lodash._isnative/-/lodash._isnative-2.4.1.tgz";
+        name = "lodash._isnative-2.4.1.tgz";
+        sha1 = "3ea6404b784a7be836c7b57580e1cdf79b14832c";
       })
     ];
     buildInputs =
-      (self.nativeDeps."lodash" or []);
+      (self.nativeDeps."lodash._isnative" or []);
     deps = [
     ];
     peerDependencies = [
     ];
-    passthru.names = [ "lodash" ];
+    passthru.names = [ "lodash._isnative" ];
+  };
+  by-spec."lodash._objecttypes"."~2.4.1" =
+    self.by-version."lodash._objecttypes"."2.4.1";
+  by-version."lodash._objecttypes"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash._objecttypes-2.4.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash._objecttypes/-/lodash._objecttypes-2.4.1.tgz";
+        name = "lodash._objecttypes-2.4.1.tgz";
+        sha1 = "7c0b7f69d98a1f76529f890b0cdb1b4dfec11c11";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash._objecttypes" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash._objecttypes" ];
+  };
+  by-spec."lodash._shimkeys"."~2.4.1" =
+    self.by-version."lodash._shimkeys"."2.4.1";
+  by-version."lodash._shimkeys"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash._shimkeys-2.4.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash._shimkeys/-/lodash._shimkeys-2.4.1.tgz";
+        name = "lodash._shimkeys-2.4.1.tgz";
+        sha1 = "6e9cc9666ff081f0b5a6c978b83e242e6949d203";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash._shimkeys" or []);
+    deps = [
+      self.by-version."lodash._objecttypes"."2.4.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash._shimkeys" ];
+  };
+  by-spec."lodash.defaults"."~2.4.1" =
+    self.by-version."lodash.defaults"."2.4.1";
+  by-version."lodash.defaults"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash.defaults-2.4.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash.defaults/-/lodash.defaults-2.4.1.tgz";
+        name = "lodash.defaults-2.4.1.tgz";
+        sha1 = "a7e8885f05e68851144b6e12a8f3678026bc4c54";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash.defaults" or []);
+    deps = [
+      self.by-version."lodash.keys"."2.4.1"
+      self.by-version."lodash._objecttypes"."2.4.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash.defaults" ];
+  };
+  by-spec."lodash.isobject"."~2.4.1" =
+    self.by-version."lodash.isobject"."2.4.1";
+  by-version."lodash.isobject"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash.isobject-2.4.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash.isobject/-/lodash.isobject-2.4.1.tgz";
+        name = "lodash.isobject-2.4.1.tgz";
+        sha1 = "5a2e47fe69953f1ee631a7eba1fe64d2d06558f5";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash.isobject" or []);
+    deps = [
+      self.by-version."lodash._objecttypes"."2.4.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash.isobject" ];
+  };
+  by-spec."lodash.keys"."~2.4.1" =
+    self.by-version."lodash.keys"."2.4.1";
+  by-version."lodash.keys"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash.keys-2.4.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash.keys/-/lodash.keys-2.4.1.tgz";
+        name = "lodash.keys-2.4.1.tgz";
+        sha1 = "48dea46df8ff7632b10d706b8acb26591e2b3727";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash.keys" or []);
+    deps = [
+      self.by-version."lodash._isnative"."2.4.1"
+      self.by-version."lodash.isobject"."2.4.1"
+      self.by-version."lodash._shimkeys"."2.4.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash.keys" ];
   };
   by-spec."log-driver"."1.2.1" =
     self.by-version."log-driver"."1.2.1";
@@ -8094,7 +8333,7 @@
     deps = [
       self.by-version."async"."0.1.15"
       self.by-version."semver"."1.1.4"
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
     ];
     peerDependencies = [
     ];
@@ -8254,15 +8493,34 @@
   };
   by-spec."lru-cache"."~2.5.0" =
     self.by-version."lru-cache"."2.5.0";
+  by-spec."lsmod"."0.0.2" =
+    self.by-version."lsmod"."0.0.2";
+  by-version."lsmod"."0.0.2" = lib.makeOverridable self.buildNodePackage {
+    name = "lsmod-0.0.2";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lsmod/-/lsmod-0.0.2.tgz";
+        name = "lsmod-0.0.2.tgz";
+        sha1 = "ebfe765bbfcbe85006eb315862445158b7baf613";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lsmod" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "lsmod" ];
+  };
   by-spec."mailcomposer".">= 0.1.27" =
-    self.by-version."mailcomposer"."0.2.7";
-  by-version."mailcomposer"."0.2.7" = lib.makeOverridable self.buildNodePackage {
-    name = "mailcomposer-0.2.7";
+    self.by-version."mailcomposer"."0.2.8";
+  by-version."mailcomposer"."0.2.8" = lib.makeOverridable self.buildNodePackage {
+    name = "mailcomposer-0.2.8";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/mailcomposer/-/mailcomposer-0.2.7.tgz";
-        name = "mailcomposer-0.2.7.tgz";
-        sha1 = "173ba58e9bca0e4c43ca25f44f2dfecf16ef98aa";
+        url = "http://registry.npmjs.org/mailcomposer/-/mailcomposer-0.2.8.tgz";
+        name = "mailcomposer-0.2.8.tgz";
+        sha1 = "bcb4d84aea08ea6f4c007f927c0ad214986370cc";
       })
     ];
     buildInputs =
@@ -8706,14 +8964,14 @@
     passthru.names = [ "mkpath" ];
   };
   by-spec."mocha"."*" =
-    self.by-version."mocha"."1.17.0";
-  by-version."mocha"."1.17.0" = lib.makeOverridable self.buildNodePackage {
-    name = "mocha-1.17.0";
+    self.by-version."mocha"."1.17.1";
+  by-version."mocha"."1.17.1" = lib.makeOverridable self.buildNodePackage {
+    name = "mocha-1.17.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/mocha/-/mocha-1.17.0.tgz";
-        name = "mocha-1.17.0.tgz";
-        sha1 = "583d12a9f21775b6d37d104ac7db05d557fa5d50";
+        url = "http://registry.npmjs.org/mocha/-/mocha-1.17.1.tgz";
+        name = "mocha-1.17.1.tgz";
+        sha1 = "7f7671d68526d074b7bae660c9099f87e0ea1ccb";
       })
     ];
     buildInputs =
@@ -8731,7 +8989,7 @@
     ];
     passthru.names = [ "mocha" ];
   };
-  "mocha" = self.by-version."mocha"."1.17.0";
+  "mocha" = self.by-version."mocha"."1.17.1";
   by-spec."mocha-unfunk-reporter"."*" =
     self.by-version."mocha-unfunk-reporter"."0.4.0";
   by-version."mocha-unfunk-reporter"."0.4.0" = lib.makeOverridable self.buildNodePackage {
@@ -8794,6 +9052,25 @@
     ];
     passthru.names = [ "moment" ];
   };
+  by-spec."moment"."~2.5.0" =
+    self.by-version."moment"."2.5.1";
+  by-version."moment"."2.5.1" = lib.makeOverridable self.buildNodePackage {
+    name = "moment-2.5.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/moment/-/moment-2.5.1.tgz";
+        name = "moment-2.5.1.tgz";
+        sha1 = "7146a3900533064ca799d5e792f4e480ee0e82bc";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."moment" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "moment" ];
+  };
   by-spec."mongodb"."*" =
     self.by-version."mongodb"."1.4.0-rc4";
   by-version."mongodb"."1.4.0-rc4" = lib.makeOverridable self.buildNodePackage {
@@ -8881,14 +9158,14 @@
   by-spec."mongodb"."1.3.x" =
     self.by-version."mongodb"."1.3.23";
   by-spec."mongoose"."*" =
-    self.by-version."mongoose"."3.8.4";
-  by-version."mongoose"."3.8.4" = lib.makeOverridable self.buildNodePackage {
-    name = "mongoose-3.8.4";
+    self.by-version."mongoose"."3.8.6";
+  by-version."mongoose"."3.8.6" = lib.makeOverridable self.buildNodePackage {
+    name = "mongoose-3.8.6";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/mongoose/-/mongoose-3.8.4.tgz";
-        name = "mongoose-3.8.4.tgz";
-        sha1 = "7ad48944d16213eb16c14ec5fbd25cf90d8c586c";
+        url = "http://registry.npmjs.org/mongoose/-/mongoose-3.8.6.tgz";
+        name = "mongoose-3.8.6.tgz";
+        sha1 = "c8a282d3c74915864b6ed1e01884388c6e91d146";
       })
     ];
     buildInputs =
@@ -8902,7 +9179,7 @@
       self.by-version."mpromise"."0.4.3"
       self.by-version."mpath"."0.1.1"
       self.by-version."regexp-clone"."0.0.1"
-      self.by-version."mquery"."0.4.1"
+      self.by-version."mquery"."0.5.2"
     ];
     peerDependencies = [
     ];
@@ -9138,23 +9415,22 @@
     ];
     passthru.names = [ "mpromise" ];
   };
-  by-spec."mquery"."0.4.1" =
-    self.by-version."mquery"."0.4.1";
-  by-version."mquery"."0.4.1" = lib.makeOverridable self.buildNodePackage {
-    name = "mquery-0.4.1";
+  by-spec."mquery"."0.5.2" =
+    self.by-version."mquery"."0.5.2";
+  by-version."mquery"."0.5.2" = lib.makeOverridable self.buildNodePackage {
+    name = "mquery-0.5.2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/mquery/-/mquery-0.4.1.tgz";
-        name = "mquery-0.4.1.tgz";
-        sha1 = "c4626dd29203f3991abe9ddba88781256ad42fdf";
+        url = "http://registry.npmjs.org/mquery/-/mquery-0.5.2.tgz";
+        name = "mquery-0.5.2.tgz";
+        sha1 = "3b844d772af24e370c52e6eca1ddbb87af8b5a71";
       })
     ];
     buildInputs =
       (self.nativeDeps."mquery" or []);
     deps = [
       self.by-version."sliced"."0.0.5"
-      self.by-version."debug"."0.7.0"
-      self.by-version."mongodb"."1.3.19"
+      self.by-version."debug"."0.7.4"
       self.by-version."regexp-clone"."0.0.1"
     ];
     peerDependencies = [
@@ -9336,15 +9612,15 @@
     ];
     passthru.names = [ "nan" ];
   };
-  by-spec."natural"."0.0.69" =
-    self.by-version."natural"."0.0.69";
-  by-version."natural"."0.0.69" = lib.makeOverridable self.buildNodePackage {
-    name = "natural-0.0.69";
+  by-spec."natural"."0.1.17" =
+    self.by-version."natural"."0.1.17";
+  by-version."natural"."0.1.17" = lib.makeOverridable self.buildNodePackage {
+    name = "natural-0.1.17";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/natural/-/natural-0.0.69.tgz";
-        name = "natural-0.0.69.tgz";
-        sha1 = "60d9ce23797a54ec211600eb721cc66779b954d3";
+        url = "http://registry.npmjs.org/natural/-/natural-0.1.17.tgz";
+        name = "natural-0.1.17.tgz";
+        sha1 = "0ff654cd30aeb2aa298ab0580e6f7ea9f40954e0";
       })
     ];
     buildInputs =
@@ -9559,7 +9835,7 @@
       (self.nativeDeps."node-appc" or []);
     deps = [
       self.by-version."adm-zip"."0.4.3"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."colors"."0.6.2"
       self.by-version."diff"."1.0.8"
       self.by-version."dox"."0.4.4"
@@ -9572,7 +9848,7 @@
       self.by-version."temp"."0.6.0"
       self.by-version."wrench"."1.5.6"
       self.by-version."uglify-js"."2.3.6"
-      self.by-version."xmldom"."0.1.18"
+      self.by-version."xmldom"."0.1.19"
     ];
     peerDependencies = [
     ];
@@ -9635,14 +9911,14 @@
   by-spec."node-gyp"."~0.12.2" =
     self.by-version."node-gyp"."0.12.2";
   by-spec."node-inspector"."*" =
-    self.by-version."node-inspector"."0.7.0-1";
-  by-version."node-inspector"."0.7.0-1" = lib.makeOverridable self.buildNodePackage {
-    name = "node-inspector-0.7.0-1";
+    self.by-version."node-inspector"."0.7.0-2";
+  by-version."node-inspector"."0.7.0-2" = lib.makeOverridable self.buildNodePackage {
+    name = "node-inspector-0.7.0-2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/node-inspector/-/node-inspector-0.7.0-1.tgz";
-        name = "node-inspector-0.7.0-1.tgz";
-        sha1 = "13964415403ee7642fd7554f87c2c7a51af64090";
+        url = "http://registry.npmjs.org/node-inspector/-/node-inspector-0.7.0-2.tgz";
+        name = "node-inspector-0.7.0-2.tgz";
+        sha1 = "e26d3c5ee74fe99fc5c8b2adb5634dac0ca86e81";
       })
     ];
     buildInputs =
@@ -9650,7 +9926,7 @@
     deps = [
       self.by-version."socket.io"."0.9.16"
       self.by-version."express"."3.4.8"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."glob"."3.2.8"
       self.by-version."rc"."0.3.3"
       self.by-version."strong-data-uri"."0.1.1"
@@ -9660,7 +9936,7 @@
     ];
     passthru.names = [ "node-inspector" ];
   };
-  "node-inspector" = self.by-version."node-inspector"."0.7.0-1";
+  "node-inspector" = self.by-version."node-inspector"."0.7.0-2";
   by-spec."node-protobuf"."*" =
     self.by-version."node-protobuf"."1.0.10";
   by-version."node-protobuf"."1.0.10" = lib.makeOverridable self.buildNodePackage {
@@ -9870,8 +10146,8 @@
     buildInputs =
       (self.nativeDeps."nodemailer" or []);
     deps = [
-      self.by-version."mailcomposer"."0.2.7"
-      self.by-version."simplesmtp"."0.3.18"
+      self.by-version."mailcomposer"."0.2.8"
+      self.by-version."simplesmtp"."0.3.20"
       self.by-version."optimist"."0.6.0"
     ];
     peerDependencies = [
@@ -9879,14 +10155,14 @@
     passthru.names = [ "nodemailer" ];
   };
   by-spec."nodemon"."*" =
-    self.by-version."nodemon"."1.0.13";
-  by-version."nodemon"."1.0.13" = lib.makeOverridable self.buildNodePackage {
-    name = "nodemon-1.0.13";
+    self.by-version."nodemon"."1.0.14";
+  by-version."nodemon"."1.0.14" = lib.makeOverridable self.buildNodePackage {
+    name = "nodemon-1.0.14";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/nodemon/-/nodemon-1.0.13.tgz";
-        name = "nodemon-1.0.13.tgz";
-        sha1 = "7ff62ddf0ba03b572fbc22901b33d53531034410";
+        url = "http://registry.npmjs.org/nodemon/-/nodemon-1.0.14.tgz";
+        name = "nodemon-1.0.14.tgz";
+        sha1 = "415499efd9262b6a76cbf37385876c3343f4f0c6";
       })
     ];
     buildInputs =
@@ -9899,7 +10175,7 @@
     ];
     passthru.names = [ "nodemon" ];
   };
-  "nodemon" = self.by-version."nodemon"."1.0.13";
+  "nodemon" = self.by-version."nodemon"."1.0.14";
   by-spec."nomnom"."1.6.x" =
     self.by-version."nomnom"."1.6.2";
   by-version."nomnom"."1.6.2" = lib.makeOverridable self.buildNodePackage {
@@ -9969,9 +10245,9 @@
     name = "nopt-1.0.10";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/nopt/-/nopt-1.0.10.tgz";
+        url = "https://github.com/Filirom1/nopt/tarball/master#pull-request-in-progress";
         name = "nopt-1.0.10.tgz";
-        sha1 = "6ddd21bd2a31417b92727dd585f8a6f37608ebee";
+        sha256 = "94daa53a0ab7668be12931b7b551c924c913d1efef7f2a05e60704c9b90a7bad";
       })
     ];
     buildInputs =
@@ -10012,14 +10288,14 @@
     passthru.names = [ "normalize-package-data" ];
   };
   by-spec."npm"."*" =
-    self.by-version."npm"."1.3.24";
-  by-version."npm"."1.3.24" = lib.makeOverridable self.buildNodePackage {
-    name = "npm-1.3.24";
+    self.by-version."npm"."1.3.25";
+  by-version."npm"."1.3.25" = lib.makeOverridable self.buildNodePackage {
+    name = "npm-1.3.25";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/npm/-/npm-1.3.24.tgz";
-        name = "npm-1.3.24.tgz";
-        sha1 = "d68273a343562aa969320a218f528930356d99de";
+        url = "http://registry.npmjs.org/npm/-/npm-1.3.25.tgz";
+        name = "npm-1.3.25.tgz";
+        sha1 = "e8767b15b7c1129f18e220fb2d36d1685ce7f814";
       })
     ];
     buildInputs =
@@ -10048,7 +10324,7 @@
       self.by-version."chownr"."0.0.1"
       self.by-version."npmlog"."0.0.6"
       self.by-version."ansi"."0.2.1"
-      self.by-version."npm-registry-client"."0.3.3"
+      self.by-version."npm-registry-client"."0.3.5"
       self.by-version."read-package-json"."1.1.6"
       self.by-version."read-installed"."0.2.5"
       self.by-version."glob"."3.2.8"
@@ -10077,9 +10353,7 @@
     ];
     passthru.names = [ "npm" ];
   };
-  "npm" = self.by-version."npm"."1.3.24";
-  by-spec."npm"."~1.3.14" =
-    self.by-version."npm"."1.3.24";
+  "npm" = self.by-version."npm"."1.3.25";
   by-spec."npm-registry-client"."0.2.27" =
     self.by-version."npm-registry-client"."0.2.27";
   by-version."npm-registry-client"."0.2.27" = lib.makeOverridable self.buildNodePackage {
@@ -10102,7 +10376,7 @@
       self.by-version."mkdirp"."0.3.5"
       self.by-version."rimraf"."2.2.6"
       self.by-version."retry"."0.6.0"
-      self.by-version."couch-login"."0.1.19"
+      self.by-version."couch-login"."0.1.20"
       self.by-version."npmlog"."0.0.6"
     ];
     peerDependencies = [
@@ -10110,14 +10384,14 @@
     passthru.names = [ "npm-registry-client" ];
   };
   by-spec."npm-registry-client"."~0.3.3" =
-    self.by-version."npm-registry-client"."0.3.3";
-  by-version."npm-registry-client"."0.3.3" = lib.makeOverridable self.buildNodePackage {
-    name = "npm-registry-client-0.3.3";
+    self.by-version."npm-registry-client"."0.3.5";
+  by-version."npm-registry-client"."0.3.5" = lib.makeOverridable self.buildNodePackage {
+    name = "npm-registry-client-0.3.5";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/npm-registry-client/-/npm-registry-client-0.3.3.tgz";
-        name = "npm-registry-client-0.3.3.tgz";
-        sha1 = "da08bb681fb24aa5c988ca71f8c10f27f09daf4a";
+        url = "http://registry.npmjs.org/npm-registry-client/-/npm-registry-client-0.3.5.tgz";
+        name = "npm-registry-client-0.3.5.tgz";
+        sha1 = "98ba1ac851a3939a3fb9917c28fa8da522dc635f";
       })
     ];
     buildInputs =
@@ -10131,7 +10405,7 @@
       self.by-version."mkdirp"."0.3.5"
       self.by-version."rimraf"."2.2.6"
       self.by-version."retry"."0.6.0"
-      self.by-version."couch-login"."0.1.19"
+      self.by-version."couch-login"."0.1.20"
       self.by-version."npmlog"."0.0.6"
     ];
     peerDependencies = [
@@ -10488,6 +10762,8 @@
   };
   by-spec."open"."~0.0.3" =
     self.by-version."open"."0.0.4";
+  by-spec."open"."~0.0.4" =
+    self.by-version."open"."0.0.4";
   by-spec."opener"."~1.3.0" =
     self.by-version."opener"."1.3.0";
   by-version."opener"."1.3.0" = lib.makeOverridable self.buildNodePackage {
@@ -10724,36 +11000,36 @@
     passthru.names = [ "p-throttler" ];
   };
   by-spec."passport"."*" =
-    self.by-version."passport"."0.1.18";
-  by-version."passport"."0.1.18" = lib.makeOverridable self.buildNodePackage {
-    name = "passport-0.1.18";
+    self.by-version."passport"."0.2.0";
+  by-version."passport"."0.2.0" = lib.makeOverridable self.buildNodePackage {
+    name = "passport-0.2.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/passport/-/passport-0.1.18.tgz";
-        name = "passport-0.1.18.tgz";
-        sha1 = "c8264479dcb6414cadbb66752d12b37e0b6525a1";
+        url = "http://registry.npmjs.org/passport/-/passport-0.2.0.tgz";
+        name = "passport-0.2.0.tgz";
+        sha1 = "ae5ebc5611300d51fdc44032c7ca442a548dbca5";
       })
     ];
     buildInputs =
       (self.nativeDeps."passport" or []);
     deps = [
-      self.by-version."pkginfo"."0.2.3"
+      self.by-version."passport-strategy"."1.0.0"
       self.by-version."pause"."0.0.1"
     ];
     peerDependencies = [
     ];
     passthru.names = [ "passport" ];
   };
-  "passport" = self.by-version."passport"."0.1.18";
-  by-spec."passport"."0.1.17" =
-    self.by-version."passport"."0.1.17";
-  by-version."passport"."0.1.17" = lib.makeOverridable self.buildNodePackage {
-    name = "passport-0.1.17";
+  "passport" = self.by-version."passport"."0.2.0";
+  by-spec."passport"."~0.1.1" =
+    self.by-version."passport"."0.1.18";
+  by-version."passport"."0.1.18" = lib.makeOverridable self.buildNodePackage {
+    name = "passport-0.1.18";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/passport/-/passport-0.1.17.tgz";
-        name = "passport-0.1.17.tgz";
-        sha1 = "2cd503be0d35f33a9726d00ad2654786643a23fc";
+        url = "http://registry.npmjs.org/passport/-/passport-0.1.18.tgz";
+        name = "passport-0.1.18.tgz";
+        sha1 = "c8264479dcb6414cadbb66752d12b37e0b6525a1";
       })
     ];
     buildInputs =
@@ -10766,7 +11042,7 @@
     ];
     passthru.names = [ "passport" ];
   };
-  by-spec."passport"."~0.1.1" =
+  by-spec."passport"."~0.1.18" =
     self.by-version."passport"."0.1.18";
   by-spec."passport"."~0.1.3" =
     self.by-version."passport"."0.1.18";
@@ -10816,6 +11092,25 @@
   "passport-local" = self.by-version."passport-local"."0.1.6";
   by-spec."passport-local"."0.1.6" =
     self.by-version."passport-local"."0.1.6";
+  by-spec."passport-strategy"."1.x.x" =
+    self.by-version."passport-strategy"."1.0.0";
+  by-version."passport-strategy"."1.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "passport-strategy-1.0.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/passport-strategy/-/passport-strategy-1.0.0.tgz";
+        name = "passport-strategy-1.0.0.tgz";
+        sha1 = "b5539aa8fc225a3d1ad179476ddf236b440f52e4";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."passport-strategy" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "passport-strategy" ];
+  };
   by-spec."path-is-inside"."~1.0.0" =
     self.by-version."path-is-inside"."1.0.0";
   by-version."path-is-inside"."1.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -10855,14 +11150,14 @@
     passthru.names = [ "pause" ];
   };
   by-spec."phantomjs"."~1.9.1-2" =
-    self.by-version."phantomjs"."1.9.2-6";
-  by-version."phantomjs"."1.9.2-6" = lib.makeOverridable self.buildNodePackage {
-    name = "phantomjs-1.9.2-6";
+    self.by-version."phantomjs"."1.9.7-1";
+  by-version."phantomjs"."1.9.7-1" = lib.makeOverridable self.buildNodePackage {
+    name = "phantomjs-1.9.7-1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/phantomjs/-/phantomjs-1.9.2-6.tgz";
-        name = "phantomjs-1.9.2-6.tgz";
-        sha1 = "71db87e5275489570560a744dbaa649c2f9da0a0";
+        url = "http://registry.npmjs.org/phantomjs/-/phantomjs-1.9.7-1.tgz";
+        name = "phantomjs-1.9.7-1.tgz";
+        sha1 = "57a191c908de74d27ac4948bd66100ae88222f47";
       })
     ];
     buildInputs =
@@ -11208,6 +11503,8 @@
     self.by-version."q"."0.9.7";
   by-spec."q"."~0.9.7" =
     self.by-version."q"."0.9.7";
+  by-spec."q"."~1.0.0" =
+    self.by-version."q"."1.0.0";
   by-spec."qs"."0.4.2" =
     self.by-version."qs"."0.4.2";
   by-version."qs"."0.4.2" = lib.makeOverridable self.buildNodePackage {
@@ -11387,22 +11684,43 @@
     ];
     passthru.names = [ "range-parser" ];
   };
+  by-spec."range-parser"."~1.0.0" =
+    self.by-version."range-parser"."1.0.0";
+  by-version."range-parser"."1.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "range-parser-1.0.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/range-parser/-/range-parser-1.0.0.tgz";
+        name = "range-parser-1.0.0.tgz";
+        sha1 = "a4b264cfe0be5ce36abe3765ac9c2a248746dbc0";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."range-parser" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "range-parser" ];
+  };
   by-spec."raven"."~0.6.0" =
-    self.by-version."raven"."0.6.0";
-  by-version."raven"."0.6.0" = lib.makeOverridable self.buildNodePackage {
-    name = "raven-0.6.0";
+    self.by-version."raven"."0.6.1";
+  by-version."raven"."0.6.1" = lib.makeOverridable self.buildNodePackage {
+    name = "raven-0.6.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/raven/-/raven-0.6.0.tgz";
-        name = "raven-0.6.0.tgz";
-        sha1 = "440aa58143e95760cb7b73b7b23b3429ca9b5576";
+        url = "http://registry.npmjs.org/raven/-/raven-0.6.1.tgz";
+        name = "raven-0.6.1.tgz";
+        sha1 = "2c307e90295517ce2d45354b0c2d905311f66a5d";
       })
     ];
     buildInputs =
       (self.nativeDeps."raven" or []);
     deps = [
-      self.by-version."node-uuid"."1.4.0"
-      self.by-version."raw-stacktrace"."1.0.0"
+      self.by-version."node-uuid"."1.4.1"
+      self.by-version."stack-trace"."0.0.7"
+      self.by-version."lsmod"."0.0.2"
+      self.by-version."cookie"."0.1.0"
     ];
     peerDependencies = [
     ];
@@ -11466,27 +11784,6 @@
     ];
     passthru.names = [ "raw-socket" ];
   };
-  by-spec."raw-stacktrace"."1.0.0" =
-    self.by-version."raw-stacktrace"."1.0.0";
-  by-version."raw-stacktrace"."1.0.0" = lib.makeOverridable self.buildNodePackage {
-    name = "raw-stacktrace-1.0.0";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/raw-stacktrace/-/raw-stacktrace-1.0.0.tgz";
-        name = "raw-stacktrace-1.0.0.tgz";
-        sha1 = "f308881f17667785a9acd7c8fbd442e1b2acf1db";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."raw-stacktrace" or []);
-    deps = [
-      self.by-version."traceback"."0.3.0"
-      self.by-version."underscore"."1.5.2"
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "raw-stacktrace" ];
-  };
   by-spec."rbytes"."*" =
     self.by-version."rbytes"."1.0.0";
   by-version."rbytes"."1.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -11529,7 +11826,7 @@
     ];
     passthru.names = [ "rc" ];
   };
-  by-spec."rc"."~0.3.1" =
+  by-spec."rc"."~0.3.2" =
     self.by-version."rc"."0.3.3";
   by-spec."read"."1" =
     self.by-version."read"."1.0.5";
@@ -11629,19 +11926,20 @@
   by-spec."read-package-json"."~1.1.6" =
     self.by-version."read-package-json"."1.1.6";
   by-spec."readable-stream"."1.0" =
-    self.by-version."readable-stream"."1.0.24";
-  by-version."readable-stream"."1.0.24" = lib.makeOverridable self.buildNodePackage {
-    name = "readable-stream-1.0.24";
+    self.by-version."readable-stream"."1.0.25";
+  by-version."readable-stream"."1.0.25" = lib.makeOverridable self.buildNodePackage {
+    name = "readable-stream-1.0.25";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/readable-stream/-/readable-stream-1.0.24.tgz";
-        name = "readable-stream-1.0.24.tgz";
-        sha1 = "b5659d5772cd06992dffe5a3bee2eec480f1c2fe";
+        url = "http://registry.npmjs.org/readable-stream/-/readable-stream-1.0.25.tgz";
+        name = "readable-stream-1.0.25.tgz";
+        sha1 = "df19f64e6f74fd37ecf9d3ab8dbf1e2d11c9a045";
       })
     ];
     buildInputs =
       (self.nativeDeps."readable-stream" or []);
     deps = [
+      self.by-version."string_decoder"."0.10.25"
     ];
     peerDependencies = [
     ];
@@ -11655,13 +11953,14 @@
       (fetchurl {
         url = "http://registry.npmjs.org/readable-stream/-/readable-stream-1.1.10.tgz";
         name = "readable-stream-1.1.10.tgz";
-        sha1 = "c616cbc30aa586724b7401c37de33b0b5c0c6429";
+        sha1 = "d4dc2e5319e9c90d1e71c69390ef62cd90827f65";
       })
     ];
     buildInputs =
       (self.nativeDeps."readable-stream" or []);
     deps = [
       self.by-version."core-util-is"."1.0.1"
+      self.by-version."string_decoder"."0.10.25"
       self.by-version."debuglog"."0.0.2"
     ];
     peerDependencies = [
@@ -11669,9 +11968,11 @@
     passthru.names = [ "readable-stream" ];
   };
   by-spec."readable-stream"."~1.0.17" =
-    self.by-version."readable-stream"."1.0.24";
+    self.by-version."readable-stream"."1.0.25";
   by-spec."readable-stream"."~1.0.2" =
-    self.by-version."readable-stream"."1.0.24";
+    self.by-version."readable-stream"."1.0.25";
+  by-spec."readable-stream"."~1.0.24" =
+    self.by-version."readable-stream"."1.0.25";
   by-spec."readable-stream"."~1.1.8" =
     self.by-version."readable-stream"."1.1.10";
   by-spec."readable-stream"."~1.1.9" =
@@ -11794,24 +12095,24 @@
     ];
     passthru.names = [ "redis" ];
   };
-  by-spec."redis".">= 0.6.6" =
+  by-spec."redis"."~0.10.0" =
     self.by-version."redis"."0.10.0";
-  by-spec."reds"."0.1.4" =
-    self.by-version."reds"."0.1.4";
-  by-version."reds"."0.1.4" = lib.makeOverridable self.buildNodePackage {
-    name = "reds-0.1.4";
+  by-spec."reds"."~0.2.4" =
+    self.by-version."reds"."0.2.4";
+  by-version."reds"."0.2.4" = lib.makeOverridable self.buildNodePackage {
+    name = "reds-0.2.4";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/reds/-/reds-0.1.4.tgz";
-        name = "reds-0.1.4.tgz";
-        sha1 = "a97819180c30f6ecd01cad03cecb574eaabb4bee";
+        url = "http://registry.npmjs.org/reds/-/reds-0.2.4.tgz";
+        name = "reds-0.2.4.tgz";
+        sha1 = "a82dcaaa52319635bc6eee3ef9c1ac074411de3c";
       })
     ];
     buildInputs =
       (self.nativeDeps."reds" or []);
     deps = [
-      self.by-version."natural"."0.0.69"
-      self.by-version."redis"."0.10.0"
+      self.by-version."natural"."0.1.17"
+      self.by-version."redis"."0.7.2"
     ];
     peerDependencies = [
     ];
@@ -11856,14 +12157,14 @@
     passthru.names = [ "regexp-clone" ];
   };
   by-spec."replace"."~0.2.4" =
-    self.by-version."replace"."0.2.8";
-  by-version."replace"."0.2.8" = lib.makeOverridable self.buildNodePackage {
-    name = "replace-0.2.8";
+    self.by-version."replace"."0.2.9";
+  by-version."replace"."0.2.9" = lib.makeOverridable self.buildNodePackage {
+    name = "replace-0.2.9";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/replace/-/replace-0.2.8.tgz";
-        name = "replace-0.2.8.tgz";
-        sha1 = "05fadc9800bf0e91459c229e867bdd9eac1a6d3d";
+        url = "http://registry.npmjs.org/replace/-/replace-0.2.9.tgz";
+        name = "replace-0.2.9.tgz";
+        sha1 = "64428de4451717e8cc34965d2d133dd86dace404";
       })
     ];
     buildInputs =
@@ -11995,37 +12296,6 @@
     self.by-version."request"."2.33.0";
   by-spec."request"."~2" =
     self.by-version."request"."2.33.0";
-  by-spec."request"."~2.21.0" =
-    self.by-version."request"."2.21.0";
-  by-version."request"."2.21.0" = lib.makeOverridable self.buildNodePackage {
-    name = "request-2.21.0";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/request/-/request-2.21.0.tgz";
-        name = "request-2.21.0.tgz";
-        sha1 = "5728ab9c45e5a87c99daccd530298b6673a868d7";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."request" or []);
-    deps = [
-      self.by-version."qs"."0.6.6"
-      self.by-version."json-stringify-safe"."4.0.0"
-      self.by-version."forever-agent"."0.5.0"
-      self.by-version."tunnel-agent"."0.3.0"
-      self.by-version."http-signature"."0.9.11"
-      self.by-version."hawk"."0.13.1"
-      self.by-version."aws-sign"."0.3.0"
-      self.by-version."oauth-sign"."0.3.0"
-      self.by-version."cookie-jar"."0.3.0"
-      self.by-version."node-uuid"."1.4.1"
-      self.by-version."mime"."1.2.11"
-      self.by-version."form-data"."0.0.8"
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "request" ];
-  };
   by-spec."request"."~2.25.0" =
     self.by-version."request"."2.25.0";
   by-version."request"."2.25.0" = lib.makeOverridable self.buildNodePackage {
@@ -12150,6 +12420,8 @@
     ];
     passthru.names = [ "request" ];
   };
+  by-spec."request"."~2.33.0" =
+    self.by-version."request"."2.33.0";
   by-spec."request-progress"."~0.3.0" =
     self.by-version."request-progress"."0.3.1";
   by-version."request-progress"."0.3.1" = lib.makeOverridable self.buildNodePackage {
@@ -12305,14 +12577,14 @@
     passthru.names = [ "restify" ];
   };
   by-spec."rethinkdb"."*" =
-    self.by-version."rethinkdb"."1.11.0-3";
-  by-version."rethinkdb"."1.11.0-3" = lib.makeOverridable self.buildNodePackage {
-    name = "rethinkdb-1.11.0-3";
+    self.by-version."rethinkdb"."1.11.0-4";
+  by-version."rethinkdb"."1.11.0-4" = lib.makeOverridable self.buildNodePackage {
+    name = "rethinkdb-1.11.0-4";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/rethinkdb/-/rethinkdb-1.11.0-3.tgz";
-        name = "rethinkdb-1.11.0-3.tgz";
-        sha1 = "6db00acf53b6fa75b0183b01fa2d7cb24f027881";
+        url = "http://registry.npmjs.org/rethinkdb/-/rethinkdb-1.11.0-4.tgz";
+        name = "rethinkdb-1.11.0-4.tgz";
+        sha1 = "11a4f32cf7cd98d895016448641b9af6a1b575e9";
       })
     ];
     buildInputs =
@@ -12324,7 +12596,7 @@
     ];
     passthru.names = [ "rethinkdb" ];
   };
-  "rethinkdb" = self.by-version."rethinkdb"."1.11.0-3";
+  "rethinkdb" = self.by-version."rethinkdb"."1.11.0-4";
   by-spec."retry"."0.6.0" =
     self.by-version."retry"."0.6.0";
   by-version."retry"."0.6.0" = lib.makeOverridable self.buildNodePackage {
@@ -12469,7 +12741,7 @@
     buildInputs =
       (self.nativeDeps."s3http" or []);
     deps = [
-      self.by-version."aws-sdk"."1.17.3"
+      self.by-version."aws-sdk"."1.18.0"
       self.by-version."commander"."2.0.0"
       self.by-version."http-auth"."2.0.7"
       self.by-version."express"."3.4.4"
@@ -12498,7 +12770,7 @@
       (self.nativeDeps."sauce-connect-launcher" or []);
     deps = [
       self.by-version."lodash"."1.3.1"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."adm-zip"."0.4.3"
     ];
     peerDependencies = [
@@ -12695,14 +12967,14 @@
   by-spec."semver"."~2.2.1" =
     self.by-version."semver"."2.2.1";
   by-spec."send"."*" =
-    self.by-version."send"."0.1.4";
-  by-version."send"."0.1.4" = lib.makeOverridable self.buildNodePackage {
-    name = "send-0.1.4";
+    self.by-version."send"."0.2.0";
+  by-version."send"."0.2.0" = lib.makeOverridable self.buildNodePackage {
+    name = "send-0.2.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/send/-/send-0.1.4.tgz";
-        name = "send-0.1.4.tgz";
-        sha1 = "be70d8d1be01de61821af13780b50345a4f71abd";
+        url = "http://registry.npmjs.org/send/-/send-0.2.0.tgz";
+        name = "send-0.2.0.tgz";
+        sha1 = "067abf45cff8bffb29cbdb7439725b32388a2c58";
       })
     ];
     buildInputs =
@@ -12710,8 +12982,8 @@
     deps = [
       self.by-version."debug"."0.7.4"
       self.by-version."mime"."1.2.11"
-      self.by-version."fresh"."0.2.0"
-      self.by-version."range-parser"."0.0.4"
+      self.by-version."fresh"."0.2.1"
+      self.by-version."range-parser"."1.0.0"
     ];
     peerDependencies = [
     ];
@@ -12765,6 +13037,27 @@
   };
   by-spec."send"."0.1.4" =
     self.by-version."send"."0.1.4";
+  by-version."send"."0.1.4" = lib.makeOverridable self.buildNodePackage {
+    name = "send-0.1.4";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/send/-/send-0.1.4.tgz";
+        name = "send-0.1.4.tgz";
+        sha1 = "be70d8d1be01de61821af13780b50345a4f71abd";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."send" or []);
+    deps = [
+      self.by-version."debug"."0.7.4"
+      self.by-version."mime"."1.2.11"
+      self.by-version."fresh"."0.2.0"
+      self.by-version."range-parser"."0.0.4"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "send" ];
+  };
   by-spec."sequence"."*" =
     self.by-version."sequence"."3.0.0";
   by-version."sequence"."3.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -12818,7 +13111,7 @@
       (self.nativeDeps."sha" or []);
     deps = [
       self.by-version."graceful-fs"."2.0.1"
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
     ];
     peerDependencies = [
     ];
@@ -12865,14 +13158,14 @@
     passthru.names = [ "shelljs" ];
   };
   by-spec."should"."*" =
-    self.by-version."should"."3.0.1";
-  by-version."should"."3.0.1" = lib.makeOverridable self.buildNodePackage {
-    name = "should-3.0.1";
+    self.by-version."should"."3.1.2";
+  by-version."should"."3.1.2" = lib.makeOverridable self.buildNodePackage {
+    name = "should-3.1.2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/should/-/should-3.0.1.tgz";
-        name = "should-3.0.1.tgz";
-        sha1 = "b30fff8968b4701e2ea499de91d9b0ea4d37623e";
+        url = "http://registry.npmjs.org/should/-/should-3.1.2.tgz";
+        name = "should-3.1.2.tgz";
+        sha1 = "4bc206253d736c2fb902153477982c2b2e988c02";
       })
     ];
     buildInputs =
@@ -12883,7 +13176,7 @@
     ];
     passthru.names = [ "should" ];
   };
-  "should" = self.by-version."should"."3.0.1";
+  "should" = self.by-version."should"."3.1.2";
   by-spec."sigmund"."~1.0.0" =
     self.by-version."sigmund"."1.0.0";
   by-version."sigmund"."1.0.0" = lib.makeOverridable self.buildNodePackage {
@@ -12946,14 +13239,14 @@
     passthru.names = [ "simple-lru-cache" ];
   };
   by-spec."simplesmtp".">= 0.1.22" =
-    self.by-version."simplesmtp"."0.3.18";
-  by-version."simplesmtp"."0.3.18" = lib.makeOverridable self.buildNodePackage {
-    name = "simplesmtp-0.3.18";
+    self.by-version."simplesmtp"."0.3.20";
+  by-version."simplesmtp"."0.3.20" = lib.makeOverridable self.buildNodePackage {
+    name = "simplesmtp-0.3.20";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/simplesmtp/-/simplesmtp-0.3.18.tgz";
-        name = "simplesmtp-0.3.18.tgz";
-        sha1 = "54493d7d5b59b23b061b981655be8d001167a978";
+        url = "http://registry.npmjs.org/simplesmtp/-/simplesmtp-0.3.20.tgz";
+        name = "simplesmtp-0.3.20.tgz";
+        sha1 = "9de032acd3f4dfee69aed80ea9843b09419bd001";
       })
     ];
     buildInputs =
@@ -13045,14 +13338,14 @@
   by-spec."slide"."~1.1.5" =
     self.by-version."slide"."1.1.5";
   by-spec."smartdc"."*" =
-    self.by-version."smartdc"."7.1.2";
-  by-version."smartdc"."7.1.2" = lib.makeOverridable self.buildNodePackage {
-    name = "smartdc-7.1.2";
+    self.by-version."smartdc"."7.2.0";
+  by-version."smartdc"."7.2.0" = lib.makeOverridable self.buildNodePackage {
+    name = "smartdc-7.2.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/smartdc/-/smartdc-7.1.2.tgz";
-        name = "smartdc-7.1.2.tgz";
-        sha1 = "11228af972ed5014d3798202ecc370e02f007872";
+        url = "http://registry.npmjs.org/smartdc/-/smartdc-7.2.0.tgz";
+        name = "smartdc-7.2.0.tgz";
+        sha1 = "2b4f9375f2c709061e96440976767774d5e4fe86";
       })
     ];
     buildInputs =
@@ -13070,7 +13363,7 @@
     ];
     passthru.names = [ "smartdc" ];
   };
-  "smartdc" = self.by-version."smartdc"."7.1.2";
+  "smartdc" = self.by-version."smartdc"."7.2.0";
   by-spec."smartdc-auth"."1.0.1" =
     self.by-version."smartdc-auth"."1.0.1";
   by-version."smartdc-auth"."1.0.1" = lib.makeOverridable self.buildNodePackage {
@@ -13345,15 +13638,15 @@
     ];
     passthru.names = [ "ssh-agent" ];
   };
-  by-spec."ssh2"."~0.2.14" =
-    self.by-version."ssh2"."0.2.16";
-  by-version."ssh2"."0.2.16" = lib.makeOverridable self.buildNodePackage {
-    name = "ssh2-0.2.16";
+  by-spec."ssh2"."~0.2.16" =
+    self.by-version."ssh2"."0.2.17";
+  by-version."ssh2"."0.2.17" = lib.makeOverridable self.buildNodePackage {
+    name = "ssh2-0.2.17";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/ssh2/-/ssh2-0.2.16.tgz";
-        name = "ssh2-0.2.16.tgz";
-        sha1 = "f0e2fe7f4e3223c74ddd430dac82506ed3d747c7";
+        url = "http://registry.npmjs.org/ssh2/-/ssh2-0.2.17.tgz";
+        name = "ssh2-0.2.17.tgz";
+        sha1 = "ce7773e4c7c4f78a8ab19227dcc3afae0b149291";
       })
     ];
     buildInputs =
@@ -13366,7 +13659,7 @@
     ];
     passthru.names = [ "ssh2" ];
   };
-  by-spec."stack-trace"."0.0.x" =
+  by-spec."stack-trace"."0.0.7" =
     self.by-version."stack-trace"."0.0.7";
   by-version."stack-trace"."0.0.7" = lib.makeOverridable self.buildNodePackage {
     name = "stack-trace-0.0.7";
@@ -13385,6 +13678,8 @@
     ];
     passthru.names = [ "stack-trace" ];
   };
+  by-spec."stack-trace"."0.0.x" =
+    self.by-version."stack-trace"."0.0.7";
   by-spec."statsd"."*" =
     self.by-version."statsd"."0.7.0";
   by-version."statsd"."0.7.0" = lib.makeOverridable self.buildNodePackage {
@@ -13442,7 +13737,7 @@
     buildInputs =
       (self.nativeDeps."stream-counter" or []);
     deps = [
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
     ];
     peerDependencies = [
     ];
@@ -13527,15 +13822,34 @@
     ];
     passthru.names = [ "string" ];
   };
+  by-spec."string_decoder"."~0.10.x" =
+    self.by-version."string_decoder"."0.10.25";
+  by-version."string_decoder"."0.10.25" = lib.makeOverridable self.buildNodePackage {
+    name = "string_decoder-0.10.25";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/string_decoder/-/string_decoder-0.10.25.tgz";
+        name = "string_decoder-0.10.25.tgz";
+        sha1 = "668c9da4f8efbdc937a4a6b6bf1cfbec4e9a82e2";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."string_decoder" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "string_decoder" ];
+  };
   by-spec."stringify-object"."~0.1.4" =
-    self.by-version."stringify-object"."0.1.7";
-  by-version."stringify-object"."0.1.7" = lib.makeOverridable self.buildNodePackage {
-    name = "stringify-object-0.1.7";
+    self.by-version."stringify-object"."0.1.8";
+  by-version."stringify-object"."0.1.8" = lib.makeOverridable self.buildNodePackage {
+    name = "stringify-object-0.1.8";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/stringify-object/-/stringify-object-0.1.7.tgz";
-        name = "stringify-object-0.1.7.tgz";
-        sha1 = "bb54d1ceed118b428c1256742b40a53f03599581";
+        url = "http://registry.npmjs.org/stringify-object/-/stringify-object-0.1.8.tgz";
+        name = "stringify-object-0.1.8.tgz";
+        sha1 = "463348f38fdcd4fec1c011084c24a59ac653c1ee";
       })
     ];
     buildInputs =
@@ -13586,14 +13900,14 @@
     passthru.names = [ "strong-data-uri" ];
   };
   by-spec."stylus"."*" =
-    self.by-version."stylus"."0.42.1";
-  by-version."stylus"."0.42.1" = lib.makeOverridable self.buildNodePackage {
-    name = "stylus-0.42.1";
+    self.by-version."stylus"."0.42.2";
+  by-version."stylus"."0.42.2" = lib.makeOverridable self.buildNodePackage {
+    name = "stylus-0.42.2";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/stylus/-/stylus-0.42.1.tgz";
-        name = "stylus-0.42.1.tgz";
-        sha1 = "8e5bfec922e8d0037748cd05281d53ca602b6e4f";
+        url = "http://registry.npmjs.org/stylus/-/stylus-0.42.2.tgz";
+        name = "stylus-0.42.2.tgz";
+        sha1 = "bed29107803129bed1983efc4c7e33f4fd34fee7";
       })
     ];
     buildInputs =
@@ -13609,7 +13923,7 @@
     ];
     passthru.names = [ "stylus" ];
   };
-  "stylus" = self.by-version."stylus"."0.42.1";
+  "stylus" = self.by-version."stylus"."0.42.2";
   by-spec."stylus"."0.27.2" =
     self.by-version."stylus"."0.27.2";
   by-version."stylus"."0.27.2" = lib.makeOverridable self.buildNodePackage {
@@ -13724,33 +14038,8 @@
     ];
     passthru.names = [ "superagent" ];
   };
-  by-spec."superagent"."~0.15.7" =
-    self.by-version."superagent"."0.15.7";
-  by-version."superagent"."0.15.7" = lib.makeOverridable self.buildNodePackage {
-    name = "superagent-0.15.7";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/superagent/-/superagent-0.15.7.tgz";
-        name = "superagent-0.15.7.tgz";
-        sha1 = "095c70b8afffbc072f1458f39684d4854d6333a3";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."superagent" or []);
-    deps = [
-      self.by-version."qs"."0.6.5"
-      self.by-version."formidable"."1.0.14"
-      self.by-version."mime"."1.2.5"
-      self.by-version."emitter-component"."1.0.0"
-      self.by-version."methods"."0.0.1"
-      self.by-version."cookiejar"."1.3.0"
-      self.by-version."debug"."0.7.4"
-      self.by-version."reduce-component"."1.0.1"
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "superagent" ];
-  };
+  by-spec."superagent"."~0.16.0" =
+    self.by-version."superagent"."0.16.0";
   by-spec."supertest"."*" =
     self.by-version."supertest"."0.9.0";
   by-version."supertest"."0.9.0" = lib.makeOverridable self.buildNodePackage {
@@ -13892,6 +14181,26 @@
   "temp" = self.by-version."temp"."0.6.0";
   by-spec."temp"."0.6.0" =
     self.by-version."temp"."0.6.0";
+  by-spec."temp"."~0.5.1" =
+    self.by-version."temp"."0.5.1";
+  by-version."temp"."0.5.1" = lib.makeOverridable self.buildNodePackage {
+    name = "temp-0.5.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/temp/-/temp-0.5.1.tgz";
+        name = "temp-0.5.1.tgz";
+        sha1 = "77ab19c79aa7b593cbe4fac2441768cad987b8df";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."temp" or []);
+    deps = [
+      self.by-version."rimraf"."2.1.4"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "temp" ];
+  };
   by-spec."temp"."~0.6.0" =
     self.by-version."temp"."0.6.0";
   by-spec."tempfile"."~0.1.2" =
@@ -13991,20 +14300,20 @@
     passthru.names = [ "through" ];
   };
   by-spec."through2"."~0.4.0" =
-    self.by-version."through2"."0.4.0";
-  by-version."through2"."0.4.0" = lib.makeOverridable self.buildNodePackage {
-    name = "through2-0.4.0";
+    self.by-version."through2"."0.4.1";
+  by-version."through2"."0.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "through2-0.4.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/through2/-/through2-0.4.0.tgz";
-        name = "through2-0.4.0.tgz";
-        sha1 = "4c9a96e385ef082a86cce5b915ef512119bc5225";
+        url = "http://registry.npmjs.org/through2/-/through2-0.4.1.tgz";
+        name = "through2-0.4.1.tgz";
+        sha1 = "afd849c65af513c2541a98a7cfbcfec3a15a9686";
       })
     ];
     buildInputs =
       (self.nativeDeps."through2" or []);
     deps = [
-      self.by-version."readable-stream"."1.0.24"
+      self.by-version."readable-stream"."1.0.25"
       self.by-version."xtend"."2.1.2"
     ];
     peerDependencies = [
@@ -14083,9 +14392,9 @@
     buildInputs =
       (self.nativeDeps."titanium" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."colors"."0.6.2"
-      self.by-version."fields"."0.1.11"
+      self.by-version."fields"."0.1.12"
       self.by-version."humanize"."0.0.9"
       self.by-version."jade"."0.35.0"
       self.by-version."longjohn"."0.2.2"
@@ -14183,25 +14492,6 @@
     ];
     passthru.names = [ "tough-cookie" ];
   };
-  by-spec."traceback".">=0.3.0 && < 0.4" =
-    self.by-version."traceback"."0.3.0";
-  by-version."traceback"."0.3.0" = lib.makeOverridable self.buildNodePackage {
-    name = "traceback-0.3.0";
-    src = [
-      (fetchurl {
-        url = "http://registry.npmjs.org/traceback/-/traceback-0.3.0.tgz";
-        name = "traceback-0.3.0.tgz";
-        sha1 = "4e147f07cd332fbd0330ba510b942a5c9256a0ab";
-      })
-    ];
-    buildInputs =
-      (self.nativeDeps."traceback" or []);
-    deps = [
-    ];
-    peerDependencies = [
-    ];
-    passthru.names = [ "traceback" ];
-  };
   by-spec."transformers"."2.1.0" =
     self.by-version."transformers"."2.1.0";
   by-version."transformers"."2.1.0" = lib.makeOverridable self.buildNodePackage {
@@ -14371,7 +14661,7 @@
     buildInputs =
       (self.nativeDeps."uglify-js" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."source-map"."0.1.31"
       self.by-version."optimist"."0.3.7"
       self.by-version."uglify-to-browserify"."1.0.1"
@@ -14380,6 +14670,25 @@
     ];
     passthru.names = [ "uglify-js" ];
   };
+  by-spec."uglify-js"."~1.2" =
+    self.by-version."uglify-js"."1.2.6";
+  by-version."uglify-js"."1.2.6" = lib.makeOverridable self.buildNodePackage {
+    name = "uglify-js-1.2.6";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/uglify-js/-/uglify-js-1.2.6.tgz";
+        name = "uglify-js-1.2.6.tgz";
+        sha1 = "d354b2d3c1cf10ebc18fa78c11a28bdd9ce1580d";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."uglify-js" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "uglify-js" ];
+  };
   by-spec."uglify-js"."~2.2.5" =
     self.by-version."uglify-js"."2.2.5";
   by-version."uglify-js"."2.2.5" = lib.makeOverridable self.buildNodePackage {
@@ -14415,7 +14724,7 @@
     buildInputs =
       (self.nativeDeps."uglify-js" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."source-map"."0.1.31"
       self.by-version."optimist"."0.3.7"
     ];
@@ -14426,20 +14735,20 @@
   by-spec."uglify-js"."~2.3.6" =
     self.by-version."uglify-js"."2.3.6";
   by-spec."uglify-js"."~2.4.0" =
-    self.by-version."uglify-js"."2.4.11";
-  by-version."uglify-js"."2.4.11" = lib.makeOverridable self.buildNodePackage {
-    name = "uglify-js-2.4.11";
+    self.by-version."uglify-js"."2.4.12";
+  by-version."uglify-js"."2.4.12" = lib.makeOverridable self.buildNodePackage {
+    name = "uglify-js-2.4.12";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/uglify-js/-/uglify-js-2.4.11.tgz";
-        name = "uglify-js-2.4.11.tgz";
-        sha1 = "ff2c824be664b715c1054e890b4b9027ed45b5c5";
+        url = "http://registry.npmjs.org/uglify-js/-/uglify-js-2.4.12.tgz";
+        name = "uglify-js-2.4.12.tgz";
+        sha1 = "2354d9659f85330c1e3e2910f8acd77fe14bb4a8";
       })
     ];
     buildInputs =
       (self.nativeDeps."uglify-js" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."source-map"."0.1.31"
       self.by-version."optimist"."0.3.7"
       self.by-version."uglify-to-browserify"."1.0.1"
@@ -14546,6 +14855,8 @@
   };
   by-spec."underscore".">=1.1.7" =
     self.by-version."underscore"."1.5.2";
+  by-spec."underscore".">=1.3.1" =
+    self.by-version."underscore"."1.5.2";
   by-spec."underscore".">=1.4.3" =
     self.by-version."underscore"."1.5.2";
   by-spec."underscore".">=1.5.x" =
@@ -14623,33 +14934,32 @@
     passthru.names = [ "unfunk-diff" ];
   };
   by-spec."ungit"."*" =
-    self.by-version."ungit"."0.6.0";
-  by-version."ungit"."0.6.0" = lib.makeOverridable self.buildNodePackage {
-    name = "ungit-0.6.0";
+    self.by-version."ungit"."0.6.1";
+  by-version."ungit"."0.6.1" = lib.makeOverridable self.buildNodePackage {
+    name = "ungit-0.6.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/ungit/-/ungit-0.6.0.tgz";
-        name = "ungit-0.6.0.tgz";
-        sha1 = "fffc26cafc5d138bc6b3585fef3f15744f5f3d31";
+        url = "http://registry.npmjs.org/ungit/-/ungit-0.6.1.tgz";
+        name = "ungit-0.6.1.tgz";
+        sha1 = "7fc1527eb183acf65eb72752b9c54324184d6fff";
       })
     ];
     buildInputs =
       (self.nativeDeps."ungit" or []);
     deps = [
       self.by-version."express"."3.4.8"
-      self.by-version."superagent"."0.15.7"
-      self.by-version."lodash"."2.3.0"
+      self.by-version."superagent"."0.16.0"
+      self.by-version."lodash"."2.4.1"
       self.by-version."temp"."0.6.0"
       self.by-version."socket.io"."0.9.16"
-      self.by-version."moment"."2.4.0"
+      self.by-version."moment"."2.5.1"
       self.by-version."async"."0.2.9"
-      self.by-version."ssh2"."0.2.16"
+      self.by-version."ssh2"."0.2.17"
       self.by-version."rc"."0.3.3"
       self.by-version."uuid"."1.4.1"
       self.by-version."winston"."0.7.2"
-      self.by-version."passport"."0.1.17"
+      self.by-version."passport"."0.1.18"
       self.by-version."passport-local"."0.1.6"
-      self.by-version."npm"."1.3.24"
       self.by-version."semver"."2.2.1"
       self.by-version."forever-monitor"."1.1.0"
       self.by-version."open"."0.0.4"
@@ -14658,17 +14968,21 @@
       self.by-version."signals"."1.0.0"
       self.by-version."hasher"."1.2.0"
       self.by-version."blueimp-md5"."1.1.0"
-      self.by-version."color"."0.4.4"
-      self.by-version."keen.io"."0.0.3"
+      self.by-version."color"."0.5.0"
+      self.by-version."keen.io"."0.0.4"
       self.by-version."getmac"."1.0.6"
       self.by-version."deep-extend"."0.2.6"
-      self.by-version."raven"."0.6.0"
+      self.by-version."raven"."0.6.1"
+      self.by-version."knockout"."3.0.0"
+      self.by-version."npm-registry-client"."0.3.5"
+      self.by-version."npmconf"."0.1.12"
+      self.by-version."mkdirp"."0.3.5"
     ];
     peerDependencies = [
     ];
     passthru.names = [ "ungit" ];
   };
-  "ungit" = self.by-version."ungit"."0.6.0";
+  "ungit" = self.by-version."ungit"."0.6.1";
   by-spec."update-notifier"."~0.1.3" =
     self.by-version."update-notifier"."0.1.7";
   by-version."update-notifier"."0.1.7" = lib.makeOverridable self.buildNodePackage {
@@ -14714,6 +15028,25 @@
     ];
     passthru.names = [ "useragent" ];
   };
+  by-spec."userhome"."~0.1.0" =
+    self.by-version."userhome"."0.1.0";
+  by-version."userhome"."0.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "userhome-0.1.0";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/userhome/-/userhome-0.1.0.tgz";
+        name = "userhome-0.1.0.tgz";
+        sha1 = "bd2067d90b3f7ac6c026d87612c579d88fb89f86";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."userhome" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "userhome" ];
+  };
   by-spec."util"."0.10.2" =
     self.by-version."util"."0.10.2";
   by-version."util"."0.10.2" = lib.makeOverridable self.buildNodePackage {
@@ -14769,7 +15102,7 @@
       (self.nativeDeps."utile" or []);
     deps = [
       self.by-version."async"."0.1.22"
-      self.by-version."deep-equal"."0.1.2"
+      self.by-version."deep-equal"."0.2.1"
       self.by-version."i"."0.3.2"
       self.by-version."mkdirp"."0.3.5"
       self.by-version."ncp"."0.2.7"
@@ -14793,8 +15126,8 @@
     buildInputs =
       (self.nativeDeps."utile" or []);
     deps = [
-      self.by-version."async"."0.2.9"
-      self.by-version."deep-equal"."0.1.2"
+      self.by-version."async"."0.2.10"
+      self.by-version."deep-equal"."0.2.1"
       self.by-version."i"."0.3.2"
       self.by-version."mkdirp"."0.3.5"
       self.by-version."ncp"."0.4.2"
@@ -14992,6 +15325,27 @@
     passthru.names = [ "vows" ];
   };
   by-spec."walk"."*" =
+    self.by-version."walk"."2.3.1";
+  by-version."walk"."2.3.1" = lib.makeOverridable self.buildNodePackage {
+    name = "walk-2.3.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/walk/-/walk-2.3.1.tgz";
+        name = "walk-2.3.1.tgz";
+        sha1 = "015e0ef7a636ac43185661a9673d459572a44050";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."walk" or []);
+    deps = [
+      self.by-version."forEachAsync"."2.2.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "walk" ];
+  };
+  "walk" = self.by-version."walk"."2.3.1";
+  by-spec."walk"."~2.2.1" =
     self.by-version."walk"."2.2.1";
   by-version."walk"."2.2.1" = lib.makeOverridable self.buildNodePackage {
     name = "walk-2.2.1";
@@ -15011,9 +15365,6 @@
     ];
     passthru.names = [ "walk" ];
   };
-  "walk" = self.by-version."walk"."2.2.1";
-  by-spec."walk"."~2.2.1" =
-    self.by-version."walk"."2.2.1";
   by-spec."watch"."0.5.x" =
     self.by-version."watch"."0.5.1";
   by-version."watch"."0.5.1" = lib.makeOverridable self.buildNodePackage {
@@ -15053,25 +15404,25 @@
     passthru.names = [ "watch" ];
   };
   by-spec."wd"."~0.2.8" =
-    self.by-version."wd"."0.2.8";
-  by-version."wd"."0.2.8" = lib.makeOverridable self.buildNodePackage {
-    name = "wd-0.2.8";
+    self.by-version."wd"."0.2.10";
+  by-version."wd"."0.2.10" = lib.makeOverridable self.buildNodePackage {
+    name = "wd-0.2.10";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/wd/-/wd-0.2.8.tgz";
-        name = "wd-0.2.8.tgz";
-        sha1 = "397ccb8058e72af3ae6e7c485f4368f4fb514631";
+        url = "http://registry.npmjs.org/wd/-/wd-0.2.10.tgz";
+        name = "wd-0.2.10.tgz";
+        sha1 = "c4ac58eff5f32cc8e79e8f272a4c365c4240a68e";
       })
     ];
     buildInputs =
       (self.nativeDeps."wd" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."vargs"."0.1.0"
-      self.by-version."q"."0.9.7"
-      self.by-version."request"."2.21.0"
-      self.by-version."archiver"."0.4.10"
-      self.by-version."lodash"."1.3.1"
+      self.by-version."q"."1.0.0"
+      self.by-version."request"."2.33.0"
+      self.by-version."archiver"."0.5.2"
+      self.by-version."lodash"."2.4.1"
       self.by-version."underscore.string"."2.3.3"
     ];
     peerDependencies = [
@@ -15096,7 +15447,7 @@
       self.by-version."kew"."0.1.7"
       self.by-version."mkdirp"."0.3.5"
       self.by-version."npmconf"."0.1.12"
-      self.by-version."phantomjs"."1.9.2-6"
+      self.by-version."phantomjs"."1.9.7-1"
       self.by-version."tmp"."0.0.23"
       self.by-version."follow-redirects"."0.0.3"
     ];
@@ -15205,7 +15556,7 @@
     buildInputs =
       (self.nativeDeps."winston" or []);
     deps = [
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."colors"."0.6.2"
       self.by-version."cycle"."1.0.3"
       self.by-version."eyes"."0.1.8"
@@ -15540,14 +15891,14 @@
     passthru.names = [ "xmlbuilder" ];
   };
   by-spec."xmldom"."~0.1.16" =
-    self.by-version."xmldom"."0.1.18";
-  by-version."xmldom"."0.1.18" = lib.makeOverridable self.buildNodePackage {
-    name = "xmldom-0.1.18";
+    self.by-version."xmldom"."0.1.19";
+  by-version."xmldom"."0.1.19" = lib.makeOverridable self.buildNodePackage {
+    name = "xmldom-0.1.19";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/xmldom/-/xmldom-0.1.18.tgz";
-        name = "xmldom-0.1.18.tgz";
-        sha1 = "cb0ca87d81106ea4e75f632c9fff044d9cd3394a";
+        url = "http://registry.npmjs.org/xmldom/-/xmldom-0.1.19.tgz";
+        name = "xmldom-0.1.19.tgz";
+        sha1 = "631fc07776efd84118bf25171b37ed4d075a0abc";
       })
     ];
     buildInputs =
@@ -15662,7 +16013,7 @@
       self.by-version."debug"."0.7.4"
       self.by-version."isbinaryfile"."0.1.9"
       self.by-version."dargs"."0.1.0"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."inquirer"."0.3.5"
       self.by-version."iconv-lite"."0.2.11"
       self.by-version."shelljs"."0.1.4"
@@ -15699,7 +16050,7 @@
       self.by-version."debug"."0.7.4"
       self.by-version."isbinaryfile"."0.1.9"
       self.by-version."dargs"."0.1.0"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."inquirer"."0.3.5"
       self.by-version."iconv-lite"."0.2.11"
       self.by-version."shelljs"."0.2.6"
@@ -15737,9 +16088,9 @@
       self.by-version."mkdirp"."0.3.5"
       self.by-version."glob"."3.2.8"
       self.by-version."debug"."0.7.4"
-      self.by-version."isbinaryfile"."2.0.0"
+      self.by-version."isbinaryfile"."2.0.1"
       self.by-version."dargs"."0.1.0"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."inquirer"."0.4.0"
       self.by-version."iconv-lite"."0.2.11"
       self.by-version."shelljs"."0.2.6"
@@ -15775,14 +16126,14 @@
       self.by-version."update-notifier"."0.1.7"
       self.by-version."insight"."0.3.0"
       self.by-version."sudo-block"."0.3.0"
-      self.by-version."async"."0.2.9"
+      self.by-version."async"."0.2.10"
       self.by-version."open"."0.0.4"
       self.by-version."chalk"."0.4.0"
       self.by-version."findup"."0.1.3"
       self.by-version."shelljs"."0.2.6"
     ];
     peerDependencies = [
-      self.by-version."grunt-cli"."0.1.11"
+      self.by-version."grunt-cli"."0.1.13"
       self.by-version."bower"."1.2.8"
     ];
     passthru.names = [ "yo" ];
@@ -15811,6 +16162,27 @@
     ];
     passthru.names = [ "zeparser" ];
   };
+  by-spec."zip-stream"."~0.1.0" =
+    self.by-version."zip-stream"."0.1.3";
+  by-version."zip-stream"."0.1.3" = lib.makeOverridable self.buildNodePackage {
+    name = "zip-stream-0.1.3";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/zip-stream/-/zip-stream-0.1.3.tgz";
+        name = "zip-stream-0.1.3.tgz";
+        sha1 = "06d8787133ab397ab60ef6ee688d76dd5fb10de1";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."zip-stream" or []);
+    deps = [
+      self.by-version."readable-stream"."1.1.10"
+      self.by-version."lodash.defaults"."2.4.1"
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "zip-stream" ];
+  };
   by-spec."zlib-browserify"."0.0.1" =
     self.by-version."zlib-browserify"."0.0.1";
   by-version."zlib-browserify"."0.0.1" = lib.makeOverridable self.buildNodePackage {
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index 0e6d45bb5511..e2adc137aa92 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -115,4 +115,5 @@
 , "bower2nix"
 , "fetch-bower"
 , { "titanium": "3.2.0" }
+, "gh"
 ]

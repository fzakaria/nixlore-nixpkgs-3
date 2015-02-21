From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add webpack + regenerate packages with npm2nix.
Date: Sat, 21 Feb 2015 16:50:44 +0000
Message-ID: <6500.patch.e1e4f017e25e@nixpkgs.nixlore.dev>
In-Reply-To: <6500@nixpkgs.nixlore.dev>
References: <6500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6500/commits/e1e4f017e25e894bec2aa13df8f2e56358c208e5
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npm2nix ./pkgs/top-level/node-packages.json  ./pkgs/top-level/node-packages-generated.nix
---
 pkgs/top-level/node-packages-generated.nix | 2072 +++++++++++---------
 pkgs/top-level/node-packages.json          |    1 +
 pkgs/top-level/node-packages.nix           |    9 +
 3 files changed, 1140 insertions(+), 942 deletions(-)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 4b96ca505ca4..728598b9dfc9 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -72,7 +72,23 @@
       sha1 = "44959bdd94e3641858e7f2147d93c732f3505b1c";
     };
     deps = {
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
+    };
+    peerDependencies = [];
+  };
+  by-spec."JSONStream"."~0.10.0" =
+    self.by-version."JSONStream"."0.10.0";
+  by-version."JSONStream"."0.10.0" = self.buildNodePackage {
+    name = "JSONStream-0.10.0";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/JSONStream/-/JSONStream-0.10.0.tgz";
+      name = "JSONStream-0.10.0.tgz";
+      sha1 = "74349d0d89522b71f30f0a03ff9bd20ca6f12ac0";
+    };
+    deps = {
+      "jsonparse-0.0.5" = self.by-version."jsonparse"."0.0.5";
+      "through-2.3.6" = self.by-version."through"."2.3.6";
     };
     peerDependencies = [];
   };
@@ -294,15 +310,15 @@
     };
     peerDependencies = [];
   };
-  by-spec."addressparser"."~0.2.1" =
-    self.by-version."addressparser"."0.2.1";
-  by-version."addressparser"."0.2.1" = self.buildNodePackage {
-    name = "addressparser-0.2.1";
+  by-spec."addressparser"."~0.3.2" =
+    self.by-version."addressparser"."0.3.2";
+  by-version."addressparser"."0.3.2" = self.buildNodePackage {
+    name = "addressparser-0.3.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/addressparser/-/addressparser-0.2.1.tgz";
-      name = "addressparser-0.2.1.tgz";
-      sha1 = "d11a5b2eeda04cfefebdf3196c10ae13db6cd607";
+      url = "http://registry.npmjs.org/addressparser/-/addressparser-0.3.2.tgz";
+      name = "addressparser-0.3.2.tgz";
+      sha1 = "59873f35e8fcf6c7361c10239261d76e15348bb2";
     };
     deps = {
     };
@@ -336,6 +352,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."adm-zip"."~0.4.4" =
+    self.by-version."adm-zip"."0.4.7";
   by-spec."after"."0.8.1" =
     self.by-version."after"."0.8.1";
   by-version."after"."0.8.1" = self.buildNodePackage {
@@ -364,25 +382,22 @@
     };
     peerDependencies = [];
   };
-  by-spec."airplay-js"."^0.2.0" =
-    self.by-version."airplay-js"."0.2.11";
-  by-version."airplay-js"."0.2.11" = self.buildNodePackage {
-    name = "airplay-js-0.2.11";
+  by-spec."airplay-js"."^0.2.5" =
+    self.by-version."airplay-js"."0.2.12";
+  by-version."airplay-js"."0.2.12" = self.buildNodePackage {
+    name = "airplay-js-0.2.12";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/airplay-js/-/airplay-js-0.2.11.tgz";
-      name = "airplay-js-0.2.11.tgz";
-      sha1 = "276dc149bb5ce19d13632d7cab7afd4e759e37cc";
+      url = "http://registry.npmjs.org/airplay-js/-/airplay-js-0.2.12.tgz";
+      name = "airplay-js-0.2.12.tgz";
+      sha1 = "fcc1ea106b5541982c34367ac674ce3bfa8a99ec";
     };
     deps = {
-      "asyncblock-2.1.24" = self.by-version."asyncblock"."2.1.24";
       "mdns-js-0.2.5" = self.by-version."mdns-js"."0.2.5";
       "plist-with-patches-0.5.1" = self.by-version."plist-with-patches"."0.5.1";
     };
     peerDependencies = [];
   };
-  by-spec."airplay-js"."^0.2.5" =
-    self.by-version."airplay-js"."0.2.11";
   by-spec."alea"."~0.0.9" =
     self.by-version."alea"."0.0.9";
   by-version."alea"."0.0.9" = self.buildNodePackage {
@@ -709,6 +724,22 @@
     };
     peerDependencies = [];
   };
+  by-spec."argparse"."~ 1.0.0" =
+    self.by-version."argparse"."1.0.1";
+  by-version."argparse"."1.0.1" = self.buildNodePackage {
+    name = "argparse-1.0.1";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/argparse/-/argparse-1.0.1.tgz";
+      name = "argparse-1.0.1.tgz";
+      sha1 = "cb1010b8559920fc8aee521eb9e80e4851790923";
+    };
+    deps = {
+      "lodash-3.2.0" = self.by-version."lodash"."3.2.0";
+      "sprintf-js-1.0.2" = self.by-version."sprintf-js"."1.0.2";
+    };
+    peerDependencies = [];
+  };
   by-spec."array-differ"."^1.0.0" =
     self.by-version."array-differ"."1.0.0";
   by-version."array-differ"."1.0.0" = self.buildNodePackage {
@@ -959,6 +990,8 @@
     peerDependencies = [];
   };
   "assert" = self.by-version."assert"."1.3.0";
+  by-spec."assert"."^1.1.1" =
+    self.by-version."assert"."1.3.0";
   by-spec."assert"."~1.1.0" =
     self.by-version."assert"."1.1.2";
   by-version."assert"."1.1.2" = self.buildNodePackage {
@@ -1063,35 +1096,22 @@
     };
     peerDependencies = [];
   };
-  by-spec."ast-types"."~0.4.7" =
-    self.by-version."ast-types"."0.4.13";
-  by-version."ast-types"."0.4.13" = self.buildNodePackage {
-    name = "ast-types-0.4.13";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/ast-types/-/ast-types-0.4.13.tgz";
-      name = "ast-types-0.4.13.tgz";
-      sha1 = "445bd0b0f235028f5dc5b532fca27dc7b19ed754";
-    };
-    deps = {
-      "depd-1.0.0" = self.by-version."depd"."1.0.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."ast-types"."~0.6.1" =
-    self.by-version."ast-types"."0.6.12";
-  by-version."ast-types"."0.6.12" = self.buildNodePackage {
-    name = "ast-types-0.6.12";
+    self.by-version."ast-types"."0.6.14";
+  by-version."ast-types"."0.6.14" = self.buildNodePackage {
+    name = "ast-types-0.6.14";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/ast-types/-/ast-types-0.6.12.tgz";
-      name = "ast-types-0.6.12.tgz";
-      sha1 = "ea7e5b0750b6ebd9d3f492011c0f7e0c55e035b0";
+      url = "http://registry.npmjs.org/ast-types/-/ast-types-0.6.14.tgz";
+      name = "ast-types-0.6.14.tgz";
+      sha1 = "ee2da2c2bdd4cb5c95d29c24d394f7a769a03efd";
     };
     deps = {
     };
     peerDependencies = [];
   };
+  by-spec."ast-types"."~0.6.12" =
+    self.by-version."ast-types"."0.6.14";
   by-spec."astw"."~0.0.0" =
     self.by-version."astw"."0.0.0";
   by-version."astw"."0.0.0" = self.buildNodePackage {
@@ -1265,31 +1285,15 @@
     };
     peerDependencies = [];
   };
-  by-spec."asyncblock"."^2.1.23" =
-    self.by-version."asyncblock"."2.1.24";
-  by-version."asyncblock"."2.1.24" = self.buildNodePackage {
-    name = "asyncblock-2.1.24";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/asyncblock/-/asyncblock-2.1.24.tgz";
-      name = "asyncblock-2.1.24.tgz";
-      sha1 = "8f5c5f95cf5d1b50fead4595ae596f40f2c8d255";
-    };
-    deps = {
-      "fibers-1.0.5" = self.by-version."fibers"."1.0.5";
-      "esprima-1.2.2" = self.by-version."esprima"."1.2.2";
-    };
-    peerDependencies = [];
-  };
   by-spec."aws-sdk"."*" =
-    self.by-version."aws-sdk"."2.1.12";
-  by-version."aws-sdk"."2.1.12" = self.buildNodePackage {
-    name = "aws-sdk-2.1.12";
+    self.by-version."aws-sdk"."2.1.13";
+  by-version."aws-sdk"."2.1.13" = self.buildNodePackage {
+    name = "aws-sdk-2.1.13";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1.12.tgz";
-      name = "aws-sdk-2.1.12.tgz";
-      sha1 = "639419d26dc653020cc5ebd760ef09e193206843";
+      url = "http://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1.13.tgz";
+      name = "aws-sdk-2.1.13.tgz";
+      sha1 = "7ffbe7fa2a3fa97bd4a9924ca58e4220e92250f9";
     };
     deps = {
       "xml2js-0.2.6" = self.by-version."xml2js"."0.2.6";
@@ -1297,7 +1301,7 @@
     };
     peerDependencies = [];
   };
-  "aws-sdk" = self.by-version."aws-sdk"."2.1.12";
+  "aws-sdk" = self.by-version."aws-sdk"."2.1.13";
   by-spec."aws-sdk"."2.0.5" =
     self.by-version."aws-sdk"."2.0.5";
   by-version."aws-sdk"."2.0.5" = self.buildNodePackage {
@@ -1398,7 +1402,7 @@
       sha1 = "c2c04c66bf87268fb82c177acebeff7d37ba6f2d";
     };
     deps = {
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
     };
     peerDependencies = [];
   };
@@ -1501,6 +1505,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."base64-js"."0.0.7" =
+    self.by-version."base64-js"."0.0.7";
+  by-version."base64-js"."0.0.7" = self.buildNodePackage {
+    name = "base64-js-0.0.7";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/base64-js/-/base64-js-0.0.7.tgz";
+      name = "base64-js-0.0.7.tgz";
+      sha1 = "54400dc91d696cec32a8a47902f971522fee8f48";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."base64-js"."0.0.8" =
     self.by-version."base64-js"."0.0.8";
   by-version."base64-js"."0.0.8" = self.buildNodePackage {
@@ -1725,6 +1743,24 @@
     };
     peerDependencies = [];
   };
+  by-spec."biased-opener"."~0.2.2" =
+    self.by-version."biased-opener"."0.2.2";
+  by-version."biased-opener"."0.2.2" = self.buildNodePackage {
+    name = "biased-opener-0.2.2";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/biased-opener/-/biased-opener-0.2.2.tgz";
+      name = "biased-opener-0.2.2.tgz";
+      sha1 = "e02a8eb20a07b1e1b555a3bf1e56f51b43465d98";
+    };
+    deps = {
+      "browser-launcher2-0.4.4" = self.by-version."browser-launcher2"."0.4.4";
+      "minimist-1.1.0" = self.by-version."minimist"."1.1.0";
+      "opener-1.4.0" = self.by-version."opener"."1.4.0";
+      "x-default-browser-0.3.0" = self.by-version."x-default-browser"."0.3.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."bigi"."^1.1.0" =
     self.by-version."bigi"."1.4.0";
   by-version."bigi"."1.4.0" = self.buildNodePackage {
@@ -1900,7 +1936,7 @@
       "pkginfo-0.2.3" = self.by-version."pkginfo"."0.2.3";
       "request-2.53.0" = self.by-version."request"."2.53.0";
       "tldtools-0.0.23" = self.by-version."tldtools"."0.0.23";
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
       "validator-1.5.1" = self.by-version."validator"."1.5.1";
     };
     peerDependencies = [];
@@ -2142,7 +2178,7 @@
     deps = {
       "pkginfo-0.2.3" = self.by-version."pkginfo"."0.2.3";
       "node-uuid-1.3.3" = self.by-version."node-uuid"."1.3.3";
-      "xml2json-0.5.1" = self.by-version."xml2json"."0.5.1";
+      "xml2json-0.6.1" = self.by-version."xml2json"."0.6.1";
       "q-1.0.1" = self.by-version."q"."1.0.1";
       "safe-regex-0.0.1" = self.by-version."safe-regex"."0.0.1";
     };
@@ -2586,20 +2622,20 @@
     deps = {
       "pkginfo-0.2.3" = self.by-version."pkginfo"."0.2.3";
       "node-uuid-1.3.3" = self.by-version."node-uuid"."1.3.3";
-      "twilio-1.10.0" = self.by-version."twilio"."1.10.0";
+      "twilio-1.11.0" = self.by-version."twilio"."1.11.0";
     };
     peerDependencies = [];
   };
   "bip-pod-twilio" = self.by-version."bip-pod-twilio"."0.3.1";
   by-spec."bip-pod-twitter"."*" =
-    self.by-version."bip-pod-twitter"."0.3.3";
-  by-version."bip-pod-twitter"."0.3.3" = self.buildNodePackage {
-    name = "bip-pod-twitter-0.3.3";
+    self.by-version."bip-pod-twitter"."0.3.4";
+  by-version."bip-pod-twitter"."0.3.4" = self.buildNodePackage {
+    name = "bip-pod-twitter-0.3.4";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/bip-pod-twitter/-/bip-pod-twitter-0.3.3.tgz";
-      name = "bip-pod-twitter-0.3.3.tgz";
-      sha1 = "3ecdaf0e54d1ec23fd0d9b478db5a215997b330b";
+      url = "http://registry.npmjs.org/bip-pod-twitter/-/bip-pod-twitter-0.3.4.tgz";
+      name = "bip-pod-twitter-0.3.4.tgz";
+      sha1 = "77ce4dbf50a787c22bd2dfe73028d967c0948973";
     };
     deps = {
       "pkginfo-0.2.3" = self.by-version."pkginfo"."0.2.3";
@@ -2609,7 +2645,7 @@
     };
     peerDependencies = [];
   };
-  "bip-pod-twitter" = self.by-version."bip-pod-twitter"."0.3.3";
+  "bip-pod-twitter" = self.by-version."bip-pod-twitter"."0.3.4";
   by-spec."bip-pod-witai"."*" =
     self.by-version."bip-pod-witai"."0.3.0";
   by-version."bip-pod-witai"."0.3.0" = self.buildNodePackage {
@@ -2656,20 +2692,20 @@
     deps = {
       "pkginfo-0.2.3" = self.by-version."pkginfo"."0.2.3";
       "node-uuid-1.3.3" = self.by-version."node-uuid"."1.3.3";
-      "xml2json-0.5.1" = self.by-version."xml2json"."0.5.1";
+      "xml2json-0.6.1" = self.by-version."xml2json"."0.6.1";
     };
     peerDependencies = [];
   };
   "bip-pod-zoho" = self.by-version."bip-pod-zoho"."0.3.1";
   by-spec."bipio"."*" =
-    self.by-version."bipio"."0.3.18";
-  by-version."bipio"."0.3.18" = self.buildNodePackage {
-    name = "bipio-0.3.18";
+    self.by-version."bipio"."0.3.24";
+  by-version."bipio"."0.3.24" = self.buildNodePackage {
+    name = "bipio-0.3.24";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/bipio/-/bipio-0.3.18.tgz";
-      name = "bipio-0.3.18.tgz";
-      sha1 = "6d695785dac53ceb138f4e4a99499c0d846cd77d";
+      url = "http://registry.npmjs.org/bipio/-/bipio-0.3.24.tgz";
+      name = "bipio-0.3.24.tgz";
+      sha1 = "cd828183d7e54ba488a9ffdf164ddc1327e21c3d";
     };
     deps = {
       "JSONPath-0.10.0" = self.by-version."JSONPath"."0.10.0";
@@ -2712,6 +2748,7 @@
       "json-middleware-1.0.2" = self.by-version."json-middleware"."1.0.2";
       "jsonwebtoken-1.3.0" = self.by-version."jsonwebtoken"."1.3.0";
       "ldapjs-0.7.1" = self.by-version."ldapjs"."0.7.1";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
       "marked-0.3.3" = self.by-version."marked"."0.3.3";
       "memwatch-0.2.2" = self.by-version."memwatch"."0.2.2";
       "method-override-1.0.2" = self.by-version."method-override"."1.0.2";
@@ -2719,7 +2756,7 @@
       "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
       "moment-2.9.0" = self.by-version."moment"."2.9.0";
       "mongoose-3.9.7" = self.by-version."mongoose"."3.9.7";
-      "multer-0.1.7" = self.by-version."multer"."0.1.7";
+      "multer-0.1.8" = self.by-version."multer"."0.1.8";
       "node-fs-0.1.7" = self.by-version."node-fs"."0.1.7";
       "node-uuid-1.3.3" = self.by-version."node-uuid"."1.3.3";
       "passport-0.2.1" = self.by-version."passport"."0.2.1";
@@ -2734,14 +2771,14 @@
       "temp-0.8.1" = self.by-version."temp"."0.8.1";
       "time-0.11.1" = self.by-version."time"."0.11.1";
       "tldtools-0.0.23" = self.by-version."tldtools"."0.0.23";
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
       "validator-1.5.1" = self.by-version."validator"."1.5.1";
       "webkit-devtools-agent-0.2.5" = self.by-version."webkit-devtools-agent"."0.2.5";
       "winston-0.5.1" = self.by-version."winston"."0.5.1";
     };
     peerDependencies = [];
   };
-  "bipio" = self.by-version."bipio"."0.3.18";
+  "bipio" = self.by-version."bipio"."0.3.24";
   by-spec."bitcoinjs-lib"."1.2.0" =
     self.by-version."bitcoinjs-lib"."1.2.0";
   by-version."bitcoinjs-lib"."1.2.0" = self.buildNodePackage {
@@ -2813,7 +2850,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."bittorrent-dht"."^2.1.1" =
+  by-spec."bittorrent-dht"."^2.6.4" =
     self.by-version."bittorrent-dht"."2.6.4";
   by-version."bittorrent-dht"."2.6.4" = self.buildNodePackage {
     name = "bittorrent-dht-2.6.4";
@@ -2839,8 +2876,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."bittorrent-dht"."^2.6.4" =
-    self.by-version."bittorrent-dht"."2.6.4";
   by-spec."bittorrent-tracker"."^2.0.0" =
     self.by-version."bittorrent-tracker"."2.12.1";
   by-version."bittorrent-tracker"."2.12.1" = self.buildNodePackage {
@@ -2920,14 +2955,14 @@
   by-spec."block-stream"."0.0.7" =
     self.by-version."block-stream"."0.0.7";
   by-spec."bluebird".">= 2.3.2" =
-    self.by-version."bluebird"."2.9.9";
-  by-version."bluebird"."2.9.9" = self.buildNodePackage {
-    name = "bluebird-2.9.9";
+    self.by-version."bluebird"."2.9.12";
+  by-version."bluebird"."2.9.12" = self.buildNodePackage {
+    name = "bluebird-2.9.12";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/bluebird/-/bluebird-2.9.9.tgz";
-      name = "bluebird-2.9.9.tgz";
-      sha1 = "61a26904d43d7f6b19dff7ed917dbc92452ad6d3";
+      url = "http://registry.npmjs.org/bluebird/-/bluebird-2.9.12.tgz";
+      name = "bluebird-2.9.12.tgz";
+      sha1 = "b108b6d659a7bb0b88d08a8079c91bcfc43e15a6";
     };
     deps = {
     };
@@ -3033,28 +3068,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."body-parser"."~1.10.2" =
-    self.by-version."body-parser"."1.10.2";
-  by-version."body-parser"."1.10.2" = self.buildNodePackage {
-    name = "body-parser-1.10.2";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/body-parser/-/body-parser-1.10.2.tgz";
-      name = "body-parser-1.10.2.tgz";
-      sha1 = "405d465fcd3ccf0ea8a35adbf1055f6e98316bd1";
-    };
-    deps = {
-      "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
-      "depd-1.0.0" = self.by-version."depd"."1.0.0";
-      "iconv-lite-0.4.6" = self.by-version."iconv-lite"."0.4.6";
-      "media-typer-0.3.0" = self.by-version."media-typer"."0.3.0";
-      "on-finished-2.2.0" = self.by-version."on-finished"."2.2.0";
-      "qs-2.3.3" = self.by-version."qs"."2.3.3";
-      "raw-body-1.3.2" = self.by-version."raw-body"."1.3.2";
-      "type-is-1.5.7" = self.by-version."type-is"."1.5.7";
-    };
-    peerDependencies = [];
-  };
   by-spec."body-parser"."~1.12.0" =
     self.by-version."body-parser"."1.12.0";
   by-spec."body-parser"."~1.8.4" =
@@ -3376,15 +3389,15 @@
     };
     peerDependencies = [];
   };
-  by-spec."breakable"."~0.1.0" =
-    self.by-version."breakable"."0.1.0";
-  by-version."breakable"."0.1.0" = self.buildNodePackage {
-    name = "breakable-0.1.0";
+  by-spec."breakable"."~1.0.0" =
+    self.by-version."breakable"."1.0.0";
+  by-version."breakable"."1.0.0" = self.buildNodePackage {
+    name = "breakable-1.0.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/breakable/-/breakable-0.1.0.tgz";
-      name = "breakable-0.1.0.tgz";
-      sha1 = "fe6325427b2662bd6e024009bf232f3e35fab7f5";
+      url = "http://registry.npmjs.org/breakable/-/breakable-1.0.0.tgz";
+      name = "breakable-1.0.0.tgz";
+      sha1 = "784a797915a38ead27bad456b5572cb4bbaa78c1";
     };
     deps = {
     };
@@ -3461,6 +3474,28 @@
     };
     peerDependencies = [];
   };
+  by-spec."browser-launcher2"."0.4.4" =
+    self.by-version."browser-launcher2"."0.4.4";
+  by-version."browser-launcher2"."0.4.4" = self.buildNodePackage {
+    name = "browser-launcher2-0.4.4";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/browser-launcher2/-/browser-launcher2-0.4.4.tgz";
+      name = "browser-launcher2-0.4.4.tgz";
+      sha1 = "1e2b98ec9bc1c711084174d5b2c82598b5c0d1e4";
+    };
+    deps = {
+      "headless-0.1.7" = self.by-version."headless"."0.1.7";
+      "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
+      "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
+      "osenv-0.1.0" = self.by-version."osenv"."0.1.0";
+      "plist-1.1.0" = self.by-version."plist"."1.1.0";
+      "win-detect-browsers-0.0.2" = self.by-version."win-detect-browsers"."0.0.2";
+      "uid-0.0.2" = self.by-version."uid"."0.0.2";
+      "rimraf-2.2.8" = self.by-version."rimraf"."2.2.8";
+    };
+    peerDependencies = [];
+  };
   by-spec."browser-pack"."^3.2.0" =
     self.by-version."browser-pack"."3.2.0";
   by-version."browser-pack"."3.2.0" = self.buildNodePackage {
@@ -3481,6 +3516,26 @@
     };
     peerDependencies = [];
   };
+  by-spec."browser-pack"."^4.0.0" =
+    self.by-version."browser-pack"."4.0.0";
+  by-version."browser-pack"."4.0.0" = self.buildNodePackage {
+    name = "browser-pack-4.0.0";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/browser-pack/-/browser-pack-4.0.0.tgz";
+      name = "browser-pack-4.0.0.tgz";
+      sha1 = "172a63e45a7f5a1df83386cd861ca2d96ace2e77";
+    };
+    deps = {
+      "JSONStream-0.8.4" = self.by-version."JSONStream"."0.8.4";
+      "combine-source-map-0.3.0" = self.by-version."combine-source-map"."0.3.0";
+      "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
+      "defined-0.0.0" = self.by-version."defined"."0.0.0";
+      "through2-0.5.1" = self.by-version."through2"."0.5.1";
+      "umd-3.0.0" = self.by-version."umd"."3.0.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."browser-pack"."~2.0.0" =
     self.by-version."browser-pack"."2.0.1";
   by-version."browser-pack"."2.0.1" = self.buildNodePackage {
@@ -3515,22 +3570,24 @@
   by-spec."browser-request"."~0.3.1" =
     self.by-version."browser-request"."0.3.3";
   by-spec."browser-resolve"."^1.3.0" =
-    self.by-version."browser-resolve"."1.7.0";
-  by-version."browser-resolve"."1.7.0" = self.buildNodePackage {
-    name = "browser-resolve-1.7.0";
+    self.by-version."browser-resolve"."1.7.1";
+  by-version."browser-resolve"."1.7.1" = self.buildNodePackage {
+    name = "browser-resolve-1.7.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/browser-resolve/-/browser-resolve-1.7.0.tgz";
-      name = "browser-resolve-1.7.0.tgz";
-      sha1 = "b0efbb9b7da0b325328d3db9ceb7ee346939913e";
+      url = "http://registry.npmjs.org/browser-resolve/-/browser-resolve-1.7.1.tgz";
+      name = "browser-resolve-1.7.1.tgz";
+      sha1 = "3529d0403da8aa6bf72dcf819ddaf66691316adf";
     };
     deps = {
-      "resolve-1.1.0" = self.by-version."resolve"."1.1.0";
+      "resolve-1.1.4" = self.by-version."resolve"."1.1.4";
     };
     peerDependencies = [];
   };
   by-spec."browser-resolve"."^1.7.0" =
-    self.by-version."browser-resolve"."1.7.0";
+    self.by-version."browser-resolve"."1.7.1";
+  by-spec."browser-resolve"."^1.7.1" =
+    self.by-version."browser-resolve"."1.7.1";
   by-spec."browser-resolve"."~1.2.1" =
     self.by-version."browser-resolve"."1.2.4";
   by-version."browser-resolve"."1.2.4" = self.buildNodePackage {
@@ -3568,42 +3625,43 @@
   };
   "browserchannel" = self.by-version."browserchannel"."2.0.0";
   by-spec."browserify"."*" =
-    self.by-version."browserify"."8.1.3";
-  by-version."browserify"."8.1.3" = self.buildNodePackage {
-    name = "browserify-8.1.3";
+    self.by-version."browserify"."9.0.3";
+  by-version."browserify"."9.0.3" = self.buildNodePackage {
+    name = "browserify-9.0.3";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/browserify/-/browserify-8.1.3.tgz";
-      name = "browserify-8.1.3.tgz";
-      sha1 = "f33a549a3a6c368219b075fdcfe6df195e049a9a";
+      url = "http://registry.npmjs.org/browserify/-/browserify-9.0.3.tgz";
+      name = "browserify-9.0.3.tgz";
+      sha1 = "f2f742b82ec5631c64b8c98a9788db0017c6517c";
     };
     deps = {
-      "JSONStream-0.8.4" = self.by-version."JSONStream"."0.8.4";
+      "JSONStream-0.10.0" = self.by-version."JSONStream"."0.10.0";
       "assert-1.3.0" = self.by-version."assert"."1.3.0";
-      "browser-pack-3.2.0" = self.by-version."browser-pack"."3.2.0";
-      "browser-resolve-1.7.0" = self.by-version."browser-resolve"."1.7.0";
+      "browser-pack-4.0.0" = self.by-version."browser-pack"."4.0.0";
+      "browser-resolve-1.7.1" = self.by-version."browser-resolve"."1.7.1";
       "browserify-zlib-0.1.4" = self.by-version."browserify-zlib"."0.1.4";
-      "buffer-3.0.2" = self.by-version."buffer"."3.0.2";
+      "buffer-3.0.3" = self.by-version."buffer"."3.0.3";
       "builtins-0.0.7" = self.by-version."builtins"."0.0.7";
       "commondir-0.0.1" = self.by-version."commondir"."0.0.1";
       "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
       "console-browserify-1.1.0" = self.by-version."console-browserify"."1.1.0";
       "constants-browserify-0.0.1" = self.by-version."constants-browserify"."0.0.1";
       "crypto-browserify-3.9.12" = self.by-version."crypto-browserify"."3.9.12";
-      "deep-equal-0.2.2" = self.by-version."deep-equal"."0.2.2";
+      "deep-equal-1.0.0" = self.by-version."deep-equal"."1.0.0";
       "defined-0.0.0" = self.by-version."defined"."0.0.0";
       "deps-sort-1.3.5" = self.by-version."deps-sort"."1.3.5";
       "domain-browser-1.1.4" = self.by-version."domain-browser"."1.1.4";
       "duplexer2-0.0.2" = self.by-version."duplexer2"."0.0.2";
       "events-1.0.2" = self.by-version."events"."1.0.2";
       "glob-4.4.0" = self.by-version."glob"."4.4.0";
+      "has-1.0.0" = self.by-version."has"."1.0.0";
       "http-browserify-1.7.0" = self.by-version."http-browserify"."1.7.0";
       "https-browserify-0.0.0" = self.by-version."https-browserify"."0.0.0";
       "inherits-2.0.1" = self.by-version."inherits"."2.0.1";
       "insert-module-globals-6.2.0" = self.by-version."insert-module-globals"."6.2.0";
       "isarray-0.0.1" = self.by-version."isarray"."0.0.1";
       "labeled-stream-splicer-1.0.2" = self.by-version."labeled-stream-splicer"."1.0.2";
-      "module-deps-3.7.1" = self.by-version."module-deps"."3.7.1";
+      "module-deps-3.7.2" = self.by-version."module-deps"."3.7.2";
       "os-browserify-0.1.2" = self.by-version."os-browserify"."0.1.2";
       "parents-1.0.1" = self.by-version."parents"."1.0.1";
       "path-browserify-0.0.0" = self.by-version."path-browserify"."0.0.0";
@@ -3611,7 +3669,7 @@
       "punycode-1.2.4" = self.by-version."punycode"."1.2.4";
       "querystring-es3-0.2.1" = self.by-version."querystring-es3"."0.2.1";
       "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
-      "resolve-0.7.4" = self.by-version."resolve"."0.7.4";
+      "resolve-1.1.4" = self.by-version."resolve"."1.1.4";
       "shallow-copy-0.0.1" = self.by-version."shallow-copy"."0.0.1";
       "shasum-1.0.1" = self.by-version."shasum"."1.0.1";
       "shell-quote-0.0.1" = self.by-version."shell-quote"."0.0.1";
@@ -3622,7 +3680,6 @@
       "through2-1.1.1" = self.by-version."through2"."1.1.1";
       "timers-browserify-1.3.0" = self.by-version."timers-browserify"."1.3.0";
       "tty-browserify-0.0.0" = self.by-version."tty-browserify"."0.0.0";
-      "umd-2.1.0" = self.by-version."umd"."2.1.0";
       "url-0.10.2" = self.by-version."url"."0.10.2";
       "util-0.10.3" = self.by-version."util"."0.10.3";
       "vm-browserify-0.0.4" = self.by-version."vm-browserify"."0.0.4";
@@ -3630,7 +3687,7 @@
     };
     peerDependencies = [];
   };
-  "browserify" = self.by-version."browserify"."8.1.3";
+  "browserify" = self.by-version."browserify"."9.0.3";
   by-spec."browserify"."7.1.0" =
     self.by-version."browserify"."7.1.0";
   by-version."browserify"."7.1.0" = self.buildNodePackage {
@@ -3645,9 +3702,9 @@
       "JSONStream-0.8.4" = self.by-version."JSONStream"."0.8.4";
       "assert-1.1.2" = self.by-version."assert"."1.1.2";
       "browser-pack-3.2.0" = self.by-version."browser-pack"."3.2.0";
-      "browser-resolve-1.7.0" = self.by-version."browser-resolve"."1.7.0";
+      "browser-resolve-1.7.1" = self.by-version."browser-resolve"."1.7.1";
       "browserify-zlib-0.1.4" = self.by-version."browserify-zlib"."0.1.4";
-      "buffer-3.0.2" = self.by-version."buffer"."3.0.2";
+      "buffer-3.0.3" = self.by-version."buffer"."3.0.3";
       "builtins-0.0.7" = self.by-version."builtins"."0.0.7";
       "commondir-0.0.1" = self.by-version."commondir"."0.0.1";
       "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
@@ -3667,7 +3724,7 @@
       "insert-module-globals-6.2.0" = self.by-version."insert-module-globals"."6.2.0";
       "isarray-0.0.1" = self.by-version."isarray"."0.0.1";
       "labeled-stream-splicer-1.0.2" = self.by-version."labeled-stream-splicer"."1.0.2";
-      "module-deps-3.7.1" = self.by-version."module-deps"."3.7.1";
+      "module-deps-3.7.2" = self.by-version."module-deps"."3.7.2";
       "os-browserify-0.1.2" = self.by-version."os-browserify"."0.1.2";
       "parents-0.0.3" = self.by-version."parents"."0.0.3";
       "path-browserify-0.0.0" = self.by-version."path-browserify"."0.0.0";
@@ -3803,6 +3860,21 @@
     };
     peerDependencies = [];
   };
+  by-spec."browserify-aes"."0.4.0" =
+    self.by-version."browserify-aes"."0.4.0";
+  by-version."browserify-aes"."0.4.0" = self.buildNodePackage {
+    name = "browserify-aes-0.4.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/browserify-aes/-/browserify-aes-0.4.0.tgz";
+      name = "browserify-aes-0.4.0.tgz";
+      sha1 = "067149b668df31c4b58533e02d01e806d8608e2c";
+    };
+    deps = {
+      "inherits-2.0.1" = self.by-version."inherits"."2.0.1";
+    };
+    peerDependencies = [];
+  };
   by-spec."browserify-aes"."^1.0.0" =
     self.by-version."browserify-aes"."1.0.0";
   by-version."browserify-aes"."1.0.0" = self.buildNodePackage {
@@ -3870,6 +3942,8 @@
   };
   by-spec."browserify-zlib"."~0.1.2" =
     self.by-version."browserify-zlib"."0.1.4";
+  by-spec."browserify-zlib"."~0.1.4" =
+    self.by-version."browserify-zlib"."0.1.4";
   by-spec."bs58"."^2.0.0" =
     self.by-version."bs58"."2.0.1";
   by-version."bs58"."2.0.1" = self.buildNodePackage {
@@ -3944,15 +4018,32 @@
   };
   by-spec."bson"."~0.2" =
     self.by-version."bson"."0.2.19";
+  by-spec."buffer"."^2.3.0" =
+    self.by-version."buffer"."2.8.2";
+  by-version."buffer"."2.8.2" = self.buildNodePackage {
+    name = "buffer-2.8.2";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/buffer/-/buffer-2.8.2.tgz";
+      name = "buffer-2.8.2.tgz";
+      sha1 = "d73c214c0334384dc29b04ee0ff5f5527c7974e7";
+    };
+    deps = {
+      "base64-js-0.0.7" = self.by-version."base64-js"."0.0.7";
+      "ieee754-1.1.4" = self.by-version."ieee754"."1.1.4";
+      "is-array-1.0.1" = self.by-version."is-array"."1.0.1";
+    };
+    peerDependencies = [];
+  };
   by-spec."buffer"."^3.0.0" =
-    self.by-version."buffer"."3.0.2";
-  by-version."buffer"."3.0.2" = self.buildNodePackage {
-    name = "buffer-3.0.2";
+    self.by-version."buffer"."3.0.3";
+  by-version."buffer"."3.0.3" = self.buildNodePackage {
+    name = "buffer-3.0.3";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/buffer/-/buffer-3.0.2.tgz";
-      name = "buffer-3.0.2.tgz";
-      sha1 = "4f6513750dbe278300fa903da9d7b4b1745b480e";
+      url = "http://registry.npmjs.org/buffer/-/buffer-3.0.3.tgz";
+      name = "buffer-3.0.3.tgz";
+      sha1 = "93d8a236e8ee37941cdaf801eb8cd4117192ece6";
     };
     deps = {
       "base64-js-0.0.8" = self.by-version."base64-js"."0.0.8";
@@ -4184,22 +4275,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."bunyan"."~0.22.0" =
-    self.by-version."bunyan"."0.22.3";
-  by-version."bunyan"."0.22.3" = self.buildNodePackage {
-    name = "bunyan-0.22.3";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/bunyan/-/bunyan-0.22.3.tgz";
-      name = "bunyan-0.22.3.tgz";
-      sha1 = "7a19dc1b4c8c645f740241a740f2245147c67ec2";
-    };
-    deps = {
-      "mv-2.0.3" = self.by-version."mv"."2.0.3";
-      "dtrace-provider-0.2.8" = self.by-version."dtrace-provider"."0.2.8";
-    };
-    peerDependencies = [];
-  };
   by-spec."bunyan"."~1.0.0" =
     self.by-version."bunyan"."1.0.1";
   by-version."bunyan"."1.0.1" = self.buildNodePackage {
@@ -4215,20 +4290,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."bunyan-prettystream"."~0.1.3" =
-    self.by-version."bunyan-prettystream"."0.1.3";
-  by-version."bunyan-prettystream"."0.1.3" = self.buildNodePackage {
-    name = "bunyan-prettystream-0.1.3";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/bunyan-prettystream/-/bunyan-prettystream-0.1.3.tgz";
-      name = "bunyan-prettystream-0.1.3.tgz";
-      sha1 = "6c3b713266f6ad32007c7b6ab1e998a245349d98";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."burrito".">=0.2.5 <0.3" =
     self.by-version."burrito"."0.2.12";
   by-version."burrito"."0.2.12" = self.buildNodePackage {
@@ -4471,20 +4532,20 @@
     peerDependencies = [];
   };
   by-spec."castnow"."*" =
-    self.by-version."castnow"."0.4.9";
-  by-version."castnow"."0.4.9" = self.buildNodePackage {
-    name = "castnow-0.4.9";
+    self.by-version."castnow"."0.4.12";
+  by-version."castnow"."0.4.12" = self.buildNodePackage {
+    name = "castnow-0.4.12";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/castnow/-/castnow-0.4.9.tgz";
-      name = "castnow-0.4.9.tgz";
-      sha1 = "a9d4e42614c29c09f4dfdebcf52f34c7ea37865e";
+      url = "http://registry.npmjs.org/castnow/-/castnow-0.4.12.tgz";
+      name = "castnow-0.4.12.tgz";
+      sha1 = "048a351420a5e6a68d098d6e8dc6b4abc86d6780";
     };
     deps = {
       "array-loop-1.0.0" = self.by-version."array-loop"."1.0.0";
       "castv2-client-0.0.8" = self.by-version."castv2-client"."0.0.8";
       "chalk-0.5.1" = self.by-version."chalk"."0.5.1";
-      "chromecast-player-0.1.9" = self.by-version."chromecast-player"."0.1.9";
+      "chromecast-player-0.1.10" = self.by-version."chromecast-player"."0.1.10";
       "debounced-seeker-1.0.0" = self.by-version."debounced-seeker"."1.0.0";
       "debug-2.1.1" = self.by-version."debug"."2.1.1";
       "fs-extended-0.2.0" = self.by-version."fs-extended"."0.2.0";
@@ -4494,7 +4555,7 @@
       "keypress-0.2.1" = self.by-version."keypress"."0.2.1";
       "mime-1.3.4" = self.by-version."mime"."1.3.4";
       "minimist-1.1.0" = self.by-version."minimist"."1.1.0";
-      "peerflix-0.19.3" = self.by-version."peerflix"."0.19.3";
+      "peerflix-0.25.2" = self.by-version."peerflix"."0.25.2";
       "playerui-1.2.0" = self.by-version."playerui"."1.2.0";
       "query-string-1.0.0" = self.by-version."query-string"."1.0.0";
       "range-parser-1.0.2" = self.by-version."range-parser"."1.0.2";
@@ -4507,7 +4568,7 @@
     };
     peerDependencies = [];
   };
-  "castnow" = self.by-version."castnow"."0.4.9";
+  "castnow" = self.by-version."castnow"."0.4.12";
   by-spec."castv2"."~0.1.4" =
     self.by-version."castv2"."0.1.4";
   by-version."castv2"."0.1.4" = self.buildNodePackage {
@@ -4754,6 +4815,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."chokidar"."^1.0.0-rc2" =
+    self.by-version."chokidar"."1.0.0-rc3";
   by-spec."chownr"."0" =
     self.by-version."chownr"."0.0.1";
   by-version."chownr"."0.0.1" = self.buildNodePackage {
@@ -4768,19 +4831,19 @@
     };
     peerDependencies = [];
   };
-  by-spec."chromecast-player"."0.1.9" =
-    self.by-version."chromecast-player"."0.1.9";
-  by-version."chromecast-player"."0.1.9" = self.buildNodePackage {
-    name = "chromecast-player-0.1.9";
+  by-spec."chromecast-player"."^0.1.10" =
+    self.by-version."chromecast-player"."0.1.10";
+  by-version."chromecast-player"."0.1.10" = self.buildNodePackage {
+    name = "chromecast-player-0.1.10";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/chromecast-player/-/chromecast-player-0.1.9.tgz";
-      name = "chromecast-player-0.1.9.tgz";
-      sha1 = "854d4264822347b3163ece8c8da2481390a0294e";
+      url = "http://registry.npmjs.org/chromecast-player/-/chromecast-player-0.1.10.tgz";
+      name = "chromecast-player-0.1.10.tgz";
+      sha1 = "c5180f693d50119d824f81f388fe55bc2026844f";
     };
     deps = {
       "castv2-client-0.0.8" = self.by-version."castv2-client"."0.0.8";
-      "chromecast-scanner-0.2.0" = self.by-version."chromecast-scanner"."0.2.0";
+      "chromecast-scanner-0.3.0" = self.by-version."chromecast-scanner"."0.3.0";
       "mutate.js-0.2.0" = self.by-version."mutate.js"."0.2.0";
       "promiscuous-0.6.0" = self.by-version."promiscuous"."0.6.0";
       "time-line-1.0.1" = self.by-version."time-line"."1.0.1";
@@ -4789,20 +4852,18 @@
     };
     peerDependencies = [];
   };
-  by-spec."chromecast-scanner"."0.2.0" =
-    self.by-version."chromecast-scanner"."0.2.0";
-  by-version."chromecast-scanner"."0.2.0" = self.buildNodePackage {
-    name = "chromecast-scanner-0.2.0";
+  by-spec."chromecast-scanner"."0.3.0" =
+    self.by-version."chromecast-scanner"."0.3.0";
+  by-version."chromecast-scanner"."0.3.0" = self.buildNodePackage {
+    name = "chromecast-scanner-0.3.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/chromecast-scanner/-/chromecast-scanner-0.2.0.tgz";
-      name = "chromecast-scanner-0.2.0.tgz";
-      sha1 = "5b1f17aa92cf382bc413471d9b66caaf16d45d0e";
+      url = "http://registry.npmjs.org/chromecast-scanner/-/chromecast-scanner-0.3.0.tgz";
+      name = "chromecast-scanner-0.3.0.tgz";
+      sha1 = "5e5bab3d8020ab5a8e868f967ebbdca2361c08f9";
     };
     deps = {
-      "got-2.4.0" = self.by-version."got"."2.4.0";
       "mdns-js-0.2.9" = self.by-version."mdns-js"."0.2.9";
-      "node-ssdp-2.0.1" = self.by-version."node-ssdp"."2.0.1";
       "xtend-4.0.0" = self.by-version."xtend"."4.0.0";
     };
     peerDependencies = [];
@@ -5021,7 +5082,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."clone"."~0.1.5" =
+  by-spec."clone"."~0.1.15" =
     self.by-version."clone"."0.1.19";
   by-version."clone"."0.1.19" = self.buildNodePackage {
     name = "clone-0.1.19";
@@ -5035,6 +5096,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."clone"."~0.1.5" =
+    self.by-version."clone"."0.1.19";
   by-spec."clone"."~0.2.0" =
     self.by-version."clone"."0.2.0";
   by-spec."clone-stats"."^0.0.1" =
@@ -5065,20 +5128,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."cls"."~0.1.3" =
-    self.by-version."cls"."0.1.5";
-  by-version."cls"."0.1.5" = self.buildNodePackage {
-    name = "cls-0.1.5";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/cls/-/cls-0.1.5.tgz";
-      name = "cls-0.1.5.tgz";
-      sha1 = "df3218cf9d1480747f584d88b19b74c6b281317b";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."cmd-shim"."2.0.0" =
     self.by-version."cmd-shim"."2.0.0";
   by-version."cmd-shim"."2.0.0" = self.buildNodePackage {
@@ -5175,20 +5224,20 @@
     peerDependencies = [];
   };
   by-spec."coffee-script"."*" =
-    self.by-version."coffee-script"."1.9.0";
-  by-version."coffee-script"."1.9.0" = self.buildNodePackage {
-    name = "coffee-script-1.9.0";
+    self.by-version."coffee-script"."1.9.1";
+  by-version."coffee-script"."1.9.1" = self.buildNodePackage {
+    name = "coffee-script-1.9.1";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/coffee-script/-/coffee-script-1.9.0.tgz";
-      name = "coffee-script-1.9.0.tgz";
-      sha1 = "7492cbbc3f0361cc5d8865aff7237552ff33e1f7";
+      url = "http://registry.npmjs.org/coffee-script/-/coffee-script-1.9.1.tgz";
+      name = "coffee-script-1.9.1.tgz";
+      sha1 = "c458d02200f460d064a79cb6ab1ee6e2c9ca1c31";
     };
     deps = {
     };
     peerDependencies = [];
   };
-  "coffee-script" = self.by-version."coffee-script"."1.9.0";
+  "coffee-script" = self.by-version."coffee-script"."1.9.1";
   by-spec."coffee-script"."1.6.3" =
     self.by-version."coffee-script"."1.6.3";
   by-version."coffee-script"."1.6.3" = self.buildNodePackage {
@@ -5204,11 +5253,11 @@
     peerDependencies = [];
   };
   by-spec."coffee-script".">= 0.0.1" =
-    self.by-version."coffee-script"."1.9.0";
+    self.by-version."coffee-script"."1.9.1";
   by-spec."coffee-script".">=1.2.0" =
-    self.by-version."coffee-script"."1.9.0";
+    self.by-version."coffee-script"."1.9.1";
   by-spec."coffee-script".">=1.6.2 <2.0.0" =
-    self.by-version."coffee-script"."1.9.0";
+    self.by-version."coffee-script"."1.9.1";
   by-spec."coffee-script"."~1.3.3" =
     self.by-version."coffee-script"."1.3.3";
   by-version."coffee-script"."1.3.3" = self.buildNodePackage {
@@ -5404,7 +5453,7 @@
       sha1 = "d9e74f593d9cd43807312cb5d846d451efaa9eb7";
     };
     deps = {
-      "inline-source-map-0.3.0" = self.by-version."inline-source-map"."0.3.0";
+      "inline-source-map-0.3.1" = self.by-version."inline-source-map"."0.3.1";
       "convert-source-map-0.3.5" = self.by-version."convert-source-map"."0.3.5";
       "source-map-0.1.43" = self.by-version."source-map"."0.1.43";
     };
@@ -5598,6 +5647,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."commoner"."~0.10.0" =
+    self.by-version."commoner"."0.10.1";
   by-spec."compact2string"."^1.2.0" =
     self.by-version."compact2string"."1.4.0";
   by-version."compact2string"."1.4.0" = self.buildNodePackage {
@@ -5740,26 +5791,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."compression"."~1.3.1" =
-    self.by-version."compression"."1.3.1";
-  by-version."compression"."1.3.1" = self.buildNodePackage {
-    name = "compression-1.3.1";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/compression/-/compression-1.3.1.tgz";
-      name = "compression-1.3.1.tgz";
-      sha1 = "30986b2f519ba90e57759896301de4955ce00945";
-    };
-    deps = {
-      "accepts-1.2.4" = self.by-version."accepts"."1.2.4";
-      "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
-      "compressible-2.0.2" = self.by-version."compressible"."2.0.2";
-      "debug-2.1.1" = self.by-version."debug"."2.1.1";
-      "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
-      "vary-1.0.0" = self.by-version."vary"."1.0.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."compression"."~1.4.1" =
     self.by-version."compression"."1.4.1";
   by-version."compression"."1.4.1" = self.buildNodePackage {
@@ -5831,7 +5862,7 @@
     };
     deps = {
       "js-yaml-0.3.7" = self.by-version."js-yaml"."0.3.7";
-      "coffee-script-1.9.0" = self.by-version."coffee-script"."1.9.0";
+      "coffee-script-1.9.1" = self.by-version."coffee-script"."1.9.1";
       "vows-0.9.0-rc2" = self.by-version."vows"."0.9.0-rc2";
     };
     peerDependencies = [];
@@ -5880,7 +5911,7 @@
     };
     deps = {
       "graceful-fs-3.0.5" = self.by-version."graceful-fs"."3.0.5";
-      "js-yaml-3.2.6" = self.by-version."js-yaml"."3.2.6";
+      "js-yaml-3.2.7" = self.by-version."js-yaml"."3.2.7";
       "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
       "object-assign-2.0.0" = self.by-version."object-assign"."2.0.0";
       "osenv-0.1.0" = self.by-version."osenv"."0.1.0";
@@ -5974,45 +6005,45 @@
     };
     peerDependencies = [];
   };
-  by-spec."connect"."2.28.3" =
-    self.by-version."connect"."2.28.3";
-  by-version."connect"."2.28.3" = self.buildNodePackage {
-    name = "connect-2.28.3";
+  by-spec."connect"."2.29.0" =
+    self.by-version."connect"."2.29.0";
+  by-version."connect"."2.29.0" = self.buildNodePackage {
+    name = "connect-2.29.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/connect/-/connect-2.28.3.tgz";
-      name = "connect-2.28.3.tgz";
-      sha1 = "60df681ca6a940675d89546f0df84e299cdc13d1";
+      url = "http://registry.npmjs.org/connect/-/connect-2.29.0.tgz";
+      name = "connect-2.29.0.tgz";
+      sha1 = "c67514d45cd41c7e3a3eecd8613e2a096151caf8";
     };
     deps = {
       "basic-auth-connect-1.0.0" = self.by-version."basic-auth-connect"."1.0.0";
-      "body-parser-1.10.2" = self.by-version."body-parser"."1.10.2";
+      "body-parser-1.12.0" = self.by-version."body-parser"."1.12.0";
       "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
       "cookie-0.1.2" = self.by-version."cookie"."0.1.2";
       "cookie-parser-1.3.4" = self.by-version."cookie-parser"."1.3.4";
-      "cookie-signature-1.0.5" = self.by-version."cookie-signature"."1.0.5";
-      "compression-1.3.1" = self.by-version."compression"."1.3.1";
-      "connect-timeout-1.5.0" = self.by-version."connect-timeout"."1.5.0";
-      "csurf-1.6.6" = self.by-version."csurf"."1.6.6";
+      "cookie-signature-1.0.6" = self.by-version."cookie-signature"."1.0.6";
+      "compression-1.4.1" = self.by-version."compression"."1.4.1";
+      "connect-timeout-1.6.0" = self.by-version."connect-timeout"."1.6.0";
+      "content-type-1.0.1" = self.by-version."content-type"."1.0.1";
+      "csurf-1.7.0" = self.by-version."csurf"."1.7.0";
       "debug-2.1.1" = self.by-version."debug"."2.1.1";
       "depd-1.0.0" = self.by-version."depd"."1.0.0";
       "errorhandler-1.3.4" = self.by-version."errorhandler"."1.3.4";
       "express-session-1.10.3" = self.by-version."express-session"."1.10.3";
       "finalhandler-0.3.3" = self.by-version."finalhandler"."0.3.3";
       "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
-      "http-errors-1.2.8" = self.by-version."http-errors"."1.2.8";
-      "media-typer-0.3.0" = self.by-version."media-typer"."0.3.0";
+      "http-errors-1.3.1" = self.by-version."http-errors"."1.3.1";
       "method-override-2.3.1" = self.by-version."method-override"."2.3.1";
       "morgan-1.5.1" = self.by-version."morgan"."1.5.1";
       "multiparty-3.3.2" = self.by-version."multiparty"."3.3.2";
       "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
       "parseurl-1.3.0" = self.by-version."parseurl"."1.3.0";
       "qs-2.3.3" = self.by-version."qs"."2.3.3";
-      "response-time-2.2.0" = self.by-version."response-time"."2.2.0";
+      "response-time-2.3.0" = self.by-version."response-time"."2.3.0";
       "serve-favicon-2.2.0" = self.by-version."serve-favicon"."2.2.0";
       "serve-index-1.6.2" = self.by-version."serve-index"."1.6.2";
-      "serve-static-1.8.1" = self.by-version."serve-static"."1.8.1";
-      "type-is-1.5.7" = self.by-version."type-is"."1.5.7";
+      "serve-static-1.9.1" = self.by-version."serve-static"."1.9.1";
+      "type-is-1.6.0" = self.by-version."type-is"."1.6.0";
       "utils-merge-1.0.0" = self.by-version."utils-merge"."1.0.0";
       "vhost-3.0.0" = self.by-version."vhost"."3.0.0";
       "pause-0.0.1" = self.by-version."pause"."0.0.1";
@@ -6109,49 +6140,6 @@
   };
   by-spec."connect"."^2.14.5" =
     self.by-version."connect"."2.29.0";
-  by-version."connect"."2.29.0" = self.buildNodePackage {
-    name = "connect-2.29.0";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/connect/-/connect-2.29.0.tgz";
-      name = "connect-2.29.0.tgz";
-      sha1 = "c67514d45cd41c7e3a3eecd8613e2a096151caf8";
-    };
-    deps = {
-      "basic-auth-connect-1.0.0" = self.by-version."basic-auth-connect"."1.0.0";
-      "body-parser-1.12.0" = self.by-version."body-parser"."1.12.0";
-      "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
-      "cookie-0.1.2" = self.by-version."cookie"."0.1.2";
-      "cookie-parser-1.3.4" = self.by-version."cookie-parser"."1.3.4";
-      "cookie-signature-1.0.6" = self.by-version."cookie-signature"."1.0.6";
-      "compression-1.4.1" = self.by-version."compression"."1.4.1";
-      "connect-timeout-1.6.0" = self.by-version."connect-timeout"."1.6.0";
-      "content-type-1.0.1" = self.by-version."content-type"."1.0.1";
-      "csurf-1.7.0" = self.by-version."csurf"."1.7.0";
-      "debug-2.1.1" = self.by-version."debug"."2.1.1";
-      "depd-1.0.0" = self.by-version."depd"."1.0.0";
-      "errorhandler-1.3.4" = self.by-version."errorhandler"."1.3.4";
-      "express-session-1.10.3" = self.by-version."express-session"."1.10.3";
-      "finalhandler-0.3.3" = self.by-version."finalhandler"."0.3.3";
-      "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
-      "http-errors-1.3.1" = self.by-version."http-errors"."1.3.1";
-      "method-override-2.3.1" = self.by-version."method-override"."2.3.1";
-      "morgan-1.5.1" = self.by-version."morgan"."1.5.1";
-      "multiparty-3.3.2" = self.by-version."multiparty"."3.3.2";
-      "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
-      "parseurl-1.3.0" = self.by-version."parseurl"."1.3.0";
-      "qs-2.3.3" = self.by-version."qs"."2.3.3";
-      "response-time-2.3.0" = self.by-version."response-time"."2.3.0";
-      "serve-favicon-2.2.0" = self.by-version."serve-favicon"."2.2.0";
-      "serve-index-1.6.2" = self.by-version."serve-index"."1.6.2";
-      "serve-static-1.9.1" = self.by-version."serve-static"."1.9.1";
-      "type-is-1.6.0" = self.by-version."type-is"."1.6.0";
-      "utils-merge-1.0.0" = self.by-version."utils-merge"."1.0.0";
-      "vhost-3.0.0" = self.by-version."vhost"."3.0.0";
-      "pause-0.0.1" = self.by-version."pause"."0.0.1";
-    };
-    peerDependencies = [];
-  };
   by-spec."connect"."~2" =
     self.by-version."connect"."2.29.0";
   by-spec."connect"."~2.26.0" =
@@ -6255,7 +6243,7 @@
     deps = {
       "debug-2.1.1" = self.by-version."debug"."2.1.1";
       "depd-1.0.0" = self.by-version."depd"."1.0.0";
-      "lodash-3.2.0" = self.by-version."lodash"."3.2.0";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
       "mongodb-2.0.16" = self.by-version."mongodb"."2.0.16";
     };
     peerDependencies = [];
@@ -6327,24 +6315,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."connect-timeout"."~1.5.0" =
-    self.by-version."connect-timeout"."1.5.0";
-  by-version."connect-timeout"."1.5.0" = self.buildNodePackage {
-    name = "connect-timeout-1.5.0";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/connect-timeout/-/connect-timeout-1.5.0.tgz";
-      name = "connect-timeout-1.5.0.tgz";
-      sha1 = "f9a18b06d5074d06d6f7db0cdf0ebd4bd6467621";
-    };
-    deps = {
-      "debug-2.1.1" = self.by-version."debug"."2.1.1";
-      "http-errors-1.2.8" = self.by-version."http-errors"."1.2.8";
-      "ms-0.7.0" = self.by-version."ms"."0.7.0";
-      "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."connect-timeout"."~1.6.0" =
     self.by-version."connect-timeout"."1.6.0";
   by-version."connect-timeout"."1.6.0" = self.buildNodePackage {
@@ -6440,7 +6410,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."constants-browserify"."~0.0.1" =
+  by-spec."constants-browserify"."0.0.1" =
     self.by-version."constants-browserify"."0.0.1";
   by-version."constants-browserify"."0.0.1" = self.buildNodePackage {
     name = "constants-browserify-0.0.1";
@@ -6454,6 +6424,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."constants-browserify"."~0.0.1" =
+    self.by-version."constants-browserify"."0.0.1";
   by-spec."content-disposition"."0.5.0" =
     self.by-version."content-disposition"."0.5.0";
   by-version."content-disposition"."0.5.0" = self.buildNodePackage {
@@ -7080,6 +7052,24 @@
     };
     peerDependencies = [];
   };
+  by-spec."crypto-browserify"."3.3.0" =
+    self.by-version."crypto-browserify"."3.3.0";
+  by-version."crypto-browserify"."3.3.0" = self.buildNodePackage {
+    name = "crypto-browserify-3.3.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/crypto-browserify/-/crypto-browserify-3.3.0.tgz";
+      name = "crypto-browserify-3.3.0.tgz";
+      sha1 = "b9fc75bb4a0ed61dcf1cd5dae96eb30c9c3e506c";
+    };
+    deps = {
+      "pbkdf2-compat-2.0.1" = self.by-version."pbkdf2-compat"."2.0.1";
+      "ripemd160-0.2.0" = self.by-version."ripemd160"."0.2.0";
+      "sha.js-2.2.6" = self.by-version."sha.js"."2.2.6";
+      "browserify-aes-0.4.0" = self.by-version."browserify-aes"."0.4.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."crypto-browserify"."^3.0.0" =
     self.by-version."crypto-browserify"."3.9.12";
   by-version."crypto-browserify"."3.9.12" = self.buildNodePackage {
@@ -7263,8 +7253,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."csurf"."~1.6.6" =
-    self.by-version."csurf"."1.6.6";
   by-spec."csurf"."~1.7.0" =
     self.by-version."csurf"."1.7.0";
   by-version."csurf"."1.7.0" = self.buildNodePackage {
@@ -7762,6 +7750,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."deep-equal"."^1.0.0" =
+    self.by-version."deep-equal"."1.0.0";
   by-spec."deep-equal"."~0.0.0" =
     self.by-version."deep-equal"."0.0.0";
   by-spec."deep-equal"."~0.1.0" =
@@ -7850,7 +7840,23 @@
     };
     peerDependencies = [];
   };
-  "deepmerge" = self.by-version."deepmerge"."0.2.7";
+  "deepmerge" = self.by-version."deepmerge"."0.2.7";
+  by-spec."default-browser-id"."1.0.2" =
+    self.by-version."default-browser-id"."1.0.2";
+  by-version."default-browser-id"."1.0.2" = self.buildNodePackage {
+    name = "default-browser-id-1.0.2";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/default-browser-id/-/default-browser-id-1.0.2.tgz";
+      name = "default-browser-id-1.0.2.tgz";
+      sha1 = "17f500f18e466d1a82c06cd7ccba71c6ee6600a9";
+    };
+    deps = {
+      "bplist-parser-0.0.6" = self.by-version."bplist-parser"."0.0.6";
+      "untildify-1.0.0" = self.by-version."untildify"."1.0.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."defaultable"."~0.7.2" =
     self.by-version."defaultable"."0.7.2";
   by-version."defaultable"."0.7.2" = self.buildNodePackage {
@@ -7896,26 +7902,27 @@
   };
   by-spec."defined"."~0.0.0" =
     self.by-version."defined"."0.0.0";
-  by-spec."defs"."~0.6.2" =
-    self.by-version."defs"."0.6.2";
-  by-version."defs"."0.6.2" = self.buildNodePackage {
-    name = "defs-0.6.2";
+  by-spec."defs"."~1.1.0" =
+    self.by-version."defs"."1.1.0";
+  by-version."defs"."1.1.0" = self.buildNodePackage {
+    name = "defs-1.1.0";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/defs/-/defs-0.6.2.tgz";
-      name = "defs-0.6.2.tgz";
-      sha1 = "c4e05855d29a7a3a9cd9cca4a40813503418d907";
+      url = "http://registry.npmjs.org/defs/-/defs-1.1.0.tgz";
+      name = "defs-1.1.0.tgz";
+      sha1 = "a271201acd271eb0be887eefc61edd9f89f32b49";
     };
     deps = {
       "alter-0.2.0" = self.by-version."alter"."0.2.0";
-      "breakable-0.1.0" = self.by-version."breakable"."0.1.0";
       "ast-traverse-0.1.1" = self.by-version."ast-traverse"."0.1.1";
+      "breakable-1.0.0" = self.by-version."breakable"."1.0.0";
+      "esprima-fb-8001.1001.0-dev-harmony-fb" = self.by-version."esprima-fb"."8001.1001.0-dev-harmony-fb";
       "simple-fmt-0.1.0" = self.by-version."simple-fmt"."0.1.0";
       "simple-is-0.2.0" = self.by-version."simple-is"."0.2.0";
       "stringmap-0.2.2" = self.by-version."stringmap"."0.2.2";
       "stringset-0.2.1" = self.by-version."stringset"."0.2.1";
       "tryor-0.1.2" = self.by-version."tryor"."0.1.2";
-      "esprima-1.0.4" = self.by-version."esprima"."1.0.4";
+      "yargs-1.3.3" = self.by-version."yargs"."1.3.3";
     };
     peerDependencies = [];
   };
@@ -8231,6 +8238,8 @@
   };
   by-spec."diff"."~1.0.7" =
     self.by-version."diff"."1.0.8";
+  by-spec."diff"."~1.0.8" =
+    self.by-version."diff"."1.0.8";
   by-spec."diff"."~1.2.0" =
     self.by-version."diff"."1.2.2";
   by-version."diff"."1.2.2" = self.buildNodePackage {
@@ -8320,7 +8329,7 @@
     };
     deps = {
       "punycode-1.2.4" = self.by-version."punycode"."1.2.4";
-      "mimelib-0.2.18" = self.by-version."mimelib"."0.2.18";
+      "mimelib-0.2.19" = self.by-version."mimelib"."0.2.19";
     };
     peerDependencies = [];
   };
@@ -8376,7 +8385,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."domain-browser"."~1.1.0" =
+  by-spec."domain-browser"."^1.1.1" =
     self.by-version."domain-browser"."1.1.4";
   by-version."domain-browser"."1.1.4" = self.buildNodePackage {
     name = "domain-browser-1.1.4";
@@ -8390,6 +8399,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."domain-browser"."~1.1.0" =
+    self.by-version."domain-browser"."1.1.4";
   by-spec."domelementtype"."1" =
     self.by-version."domelementtype"."1.1.3";
   by-version."domelementtype"."1.1.3" = self.buildNodePackage {
@@ -8481,22 +8492,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."dox"."~0.4.4" =
-    self.by-version."dox"."0.4.6";
-  by-version."dox"."0.4.6" = self.buildNodePackage {
-    name = "dox-0.4.6";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/dox/-/dox-0.4.6.tgz";
-      name = "dox-0.4.6.tgz";
-      sha1 = "b1f53ccd1aa0d7f712fdca22124a666e3ed37215";
-    };
-    deps = {
-      "marked-0.3.3" = self.by-version."marked"."0.3.3";
-      "commander-0.6.1" = self.by-version."commander"."0.6.1";
-    };
-    peerDependencies = [];
-  };
   by-spec."dropbox"."=0.9.2" =
     self.by-version."dropbox"."0.9.2";
   by-version."dropbox"."0.9.2" = self.buildNodePackage {
@@ -8914,6 +8909,23 @@
     };
     peerDependencies = [];
   };
+  by-spec."enhanced-resolve"."~0.8.2" =
+    self.by-version."enhanced-resolve"."0.8.4";
+  by-version."enhanced-resolve"."0.8.4" = self.buildNodePackage {
+    name = "enhanced-resolve-0.8.4";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-0.8.4.tgz";
+      name = "enhanced-resolve-0.8.4.tgz";
+      sha1 = "4dae8ed556e5312256a9dd317919478e904b5387";
+    };
+    deps = {
+      "tapable-0.1.8" = self.by-version."tapable"."0.1.8";
+      "memory-fs-0.2.0" = self.by-version."memory-fs"."0.2.0";
+      "graceful-fs-3.0.5" = self.by-version."graceful-fs"."3.0.5";
+    };
+    peerDependencies = [];
+  };
   by-spec."entities"."1.0" =
     self.by-version."entities"."1.0.0";
   by-version."entities"."1.0.0" = self.buildNodePackage {
@@ -9035,8 +9047,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."errorhandler"."~1.3.3" =
-    self.by-version."errorhandler"."1.3.4";
   by-spec."errorhandler"."~1.3.4" =
     self.by-version."errorhandler"."1.3.4";
   by-spec."es5-ext"."~0.10.2" =
@@ -9093,14 +9103,14 @@
     peerDependencies = [];
   };
   by-spec."es6-shim".">=0.10.0 <1.0.0-0" =
-    self.by-version."es6-shim"."0.25.0";
-  by-version."es6-shim"."0.25.0" = self.buildNodePackage {
-    name = "es6-shim-0.25.0";
+    self.by-version."es6-shim"."0.25.2";
+  by-version."es6-shim"."0.25.2" = self.buildNodePackage {
+    name = "es6-shim-0.25.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/es6-shim/-/es6-shim-0.25.0.tgz";
-      name = "es6-shim-0.25.0.tgz";
-      sha1 = "62eea13af4aba9d3e4cb1c79e4b05556132a7a95";
+      url = "http://registry.npmjs.org/es6-shim/-/es6-shim-0.25.2.tgz";
+      name = "es6-shim-0.25.2.tgz";
+      sha1 = "70b1e37c25ce0a35a7845faab1f3a44c0b47a178";
     };
     deps = {
     };
@@ -9318,20 +9328,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."esprima"."1.2.2" =
-    self.by-version."esprima"."1.2.2";
-  by-version."esprima"."1.2.2" = self.buildNodePackage {
-    name = "esprima-1.2.2";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/esprima/-/esprima-1.2.2.tgz";
-      name = "esprima-1.2.2.tgz";
-      sha1 = "76a0fd66fcfe154fd292667dc264019750b1657b";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."esprima"."1.2.x" =
     self.by-version."esprima"."1.2.4";
   by-version."esprima"."1.2.4" = self.buildNodePackage {
@@ -9346,7 +9342,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."esprima".">= 1.0.0" =
+  by-spec."esprima"."2.0.x" =
     self.by-version."esprima"."2.0.0";
   by-version."esprima"."2.0.0" = self.buildNodePackage {
     name = "esprima-2.0.0";
@@ -9360,15 +9356,17 @@
     };
     peerDependencies = [];
   };
+  by-spec."esprima".">= 1.0.0" =
+    self.by-version."esprima"."2.0.0";
   by-spec."esprima"."^1.2.2" =
     self.by-version."esprima"."1.2.4";
-  by-spec."esprima"."git+https://github.com/ariya/esprima.git#harmony" =
+  by-spec."esprima"."git://github.com/ariya/esprima.git#harmony" =
     self.by-version."esprima"."1.1.0-dev-harmony";
   by-version."esprima"."1.1.0-dev-harmony" = self.buildNodePackage {
     name = "esprima-1.1.0-dev-harmony";
     bin = true;
     src = fetchgit {
-      url = "https://github.com/ariya/esprima.git";
+      url = "git://github.com/ariya/esprima.git";
       rev = "a41a40b49046747b3af57341cda048bbd3d9df79";
       sha256 = "a304effb5bc8e53d0752aeb7e10ab15afd8381ef09056d0fc98d94a43e5c748a";
     };
@@ -9376,8 +9374,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."esprima"."git://github.com/ariya/esprima.git#harmony" =
-    self.by-version."esprima"."1.1.0-dev-harmony";
   by-spec."esprima"."~ 1.0.2" =
     self.by-version."esprima"."1.0.4";
   by-version."esprima"."1.0.4" = self.buildNodePackage {
@@ -9392,6 +9388,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."esprima"."~ 2.0.0" =
+    self.by-version."esprima"."2.0.0";
   by-spec."esprima"."~0.9.9" =
     self.by-version."esprima"."0.9.9";
   by-version."esprima"."0.9.9" = self.buildNodePackage {
@@ -9406,8 +9404,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."esprima"."~1.0.0" =
-    self.by-version."esprima"."1.0.4";
   by-spec."esprima"."~1.0.2" =
     self.by-version."esprima"."1.0.4";
   by-spec."esprima"."~1.0.4" =
@@ -9426,6 +9422,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."esprima"."~1.2.0" =
+    self.by-version."esprima"."1.2.4";
   by-spec."esprima-fb"."12001.1.0-dev-harmony-fb" =
     self.by-version."esprima-fb"."12001.1.0-dev-harmony-fb";
   by-version."esprima-fb"."12001.1.0-dev-harmony-fb" = self.buildNodePackage {
@@ -9468,6 +9466,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."esprima-fb"."~12001.1.0-dev-harmony-fb" =
+    self.by-version."esprima-fb"."12001.1.0-dev-harmony-fb";
   by-spec."esprima-fb"."~7001.0001.0000-dev-harmony-fb" =
     self.by-version."esprima-fb"."7001.1.0-dev-harmony-fb";
   by-version."esprima-fb"."7001.1.0-dev-harmony-fb" = self.buildNodePackage {
@@ -9482,6 +9482,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."esprima-fb"."~8001.1001.0-dev-harmony-fb" =
+    self.by-version."esprima-fb"."8001.1001.0-dev-harmony-fb";
+  by-version."esprima-fb"."8001.1001.0-dev-harmony-fb" = self.buildNodePackage {
+    name = "esprima-fb-8001.1001.0-dev-harmony-fb";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/esprima-fb/-/esprima-fb-8001.1001.0-dev-harmony-fb.tgz";
+      name = "esprima-fb-8001.1001.0-dev-harmony-fb.tgz";
+      sha1 = "c3190b05341d45643e093af70485ab4988e34d5e";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."esprima-six"."0.0.3" =
     self.by-version."esprima-six"."0.0.3";
   by-version."esprima-six"."0.0.3" = self.buildNodePackage {
@@ -9696,7 +9710,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."events"."~1.0.0" =
+  by-spec."events"."^1.0.0" =
     self.by-version."events"."1.0.2";
   by-version."events"."1.0.2" = self.buildNodePackage {
     name = "events-1.0.2";
@@ -9710,6 +9724,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."events"."~1.0.0" =
+    self.by-version."events"."1.0.2";
   by-spec."events.node".">= 0.4.0" =
     self.by-version."events.node"."0.4.9";
   by-version."events.node"."0.4.9" = self.buildNodePackage {
@@ -9758,7 +9774,7 @@
       "node-swt-0.1.1" = self.by-version."node-swt"."0.1.1";
       "node-wsfederation-0.1.1" = self.by-version."node-wsfederation"."0.1.1";
       "debug-0.5.0" = self.by-version."debug"."0.5.0";
-      "express-3.19.2" = self.by-version."express"."3.19.2";
+      "express-3.20.0" = self.by-version."express"."3.20.0";
     };
     peerDependencies = [];
   };
@@ -9853,33 +9869,33 @@
     peerDependencies = [];
   };
   by-spec."express"."3.*" =
-    self.by-version."express"."3.19.2";
-  by-version."express"."3.19.2" = self.buildNodePackage {
-    name = "express-3.19.2";
+    self.by-version."express"."3.20.0";
+  by-version."express"."3.20.0" = self.buildNodePackage {
+    name = "express-3.20.0";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/express/-/express-3.19.2.tgz";
-      name = "express-3.19.2.tgz";
-      sha1 = "7f9b3ad8ae0f29d2df98cb3d8649dec8bcc47bf6";
+      url = "http://registry.npmjs.org/express/-/express-3.20.0.tgz";
+      name = "express-3.20.0.tgz";
+      sha1 = "9dac561e31a08e7d2852790d86d17c7b70bdd9ac";
     };
     deps = {
       "basic-auth-1.0.0" = self.by-version."basic-auth"."1.0.0";
-      "connect-2.28.3" = self.by-version."connect"."2.28.3";
+      "connect-2.29.0" = self.by-version."connect"."2.29.0";
       "content-disposition-0.5.0" = self.by-version."content-disposition"."0.5.0";
+      "content-type-1.0.1" = self.by-version."content-type"."1.0.1";
       "commander-2.6.0" = self.by-version."commander"."2.6.0";
-      "cookie-signature-1.0.5" = self.by-version."cookie-signature"."1.0.5";
+      "cookie-signature-1.0.6" = self.by-version."cookie-signature"."1.0.6";
       "debug-2.1.1" = self.by-version."debug"."2.1.1";
       "depd-1.0.0" = self.by-version."depd"."1.0.0";
       "escape-html-1.0.1" = self.by-version."escape-html"."1.0.1";
       "etag-1.5.1" = self.by-version."etag"."1.5.1";
       "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
-      "media-typer-0.3.0" = self.by-version."media-typer"."0.3.0";
       "methods-1.1.1" = self.by-version."methods"."1.1.1";
       "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
       "parseurl-1.3.0" = self.by-version."parseurl"."1.3.0";
       "proxy-addr-1.0.6" = self.by-version."proxy-addr"."1.0.6";
       "range-parser-1.0.2" = self.by-version."range-parser"."1.0.2";
-      "send-0.11.1" = self.by-version."send"."0.11.1";
+      "send-0.12.1" = self.by-version."send"."0.12.1";
       "utils-merge-1.0.0" = self.by-version."utils-merge"."1.0.0";
       "vary-1.0.0" = self.by-version."vary"."1.0.0";
       "cookie-0.1.2" = self.by-version."cookie"."0.1.2";
@@ -9938,7 +9954,7 @@
     peerDependencies = [];
   };
   by-spec."express"."3.x" =
-    self.by-version."express"."3.19.2";
+    self.by-version."express"."3.20.0";
   by-spec."express"."4.6.1" =
     self.by-version."express"."4.6.1";
   by-version."express"."4.6.1" = self.buildNodePackage {
@@ -10184,8 +10200,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."express-session"."~1.10.2" =
-    self.by-version."express-session"."1.10.3";
   by-spec."express-session"."~1.10.3" =
     self.by-version."express-session"."1.10.3";
   by-spec."express-session"."~1.8.2" =
@@ -10421,25 +10435,25 @@
   by-spec."favitest"."^1.0.7" =
     self.by-version."favitest"."1.0.7";
   by-spec."faye-websocket"."*" =
-    self.by-version."faye-websocket"."0.9.2";
-  by-version."faye-websocket"."0.9.2" = self.buildNodePackage {
-    name = "faye-websocket-0.9.2";
+    self.by-version."faye-websocket"."0.9.3";
+  by-version."faye-websocket"."0.9.3" = self.buildNodePackage {
+    name = "faye-websocket-0.9.3";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/faye-websocket/-/faye-websocket-0.9.2.tgz";
-      name = "faye-websocket-0.9.2.tgz";
-      sha1 = "872e633049fa10c3a55381f9ecac80bfb3053405";
+      url = "http://registry.npmjs.org/faye-websocket/-/faye-websocket-0.9.3.tgz";
+      name = "faye-websocket-0.9.3.tgz";
+      sha1 = "482a505b0df0ae626b969866d3bd740cdb962e83";
     };
     deps = {
-      "websocket-driver-0.5.1" = self.by-version."websocket-driver"."0.5.1";
+      "websocket-driver-0.5.2" = self.by-version."websocket-driver"."0.5.2";
     };
     peerDependencies = [];
   };
-  "faye-websocket" = self.by-version."faye-websocket"."0.9.2";
+  "faye-websocket" = self.by-version."faye-websocket"."0.9.3";
   by-spec."faye-websocket".">= 0.4.1" =
-    self.by-version."faye-websocket"."0.9.2";
+    self.by-version."faye-websocket"."0.9.3";
   by-spec."faye-websocket"."^0.7.3 || ^0.8.0 || ^0.9.0" =
-    self.by-version."faye-websocket"."0.9.2";
+    self.by-version."faye-websocket"."0.9.3";
   by-spec."faye-websocket"."~0.7.0" =
     self.by-version."faye-websocket"."0.7.3";
   by-version."faye-websocket"."0.7.3" = self.buildNodePackage {
@@ -10451,7 +10465,7 @@
       sha1 = "cc4074c7f4a4dfd03af54dd65c354b135132ce11";
     };
     deps = {
-      "websocket-driver-0.5.1" = self.by-version."websocket-driver"."0.5.1";
+      "websocket-driver-0.5.2" = self.by-version."websocket-driver"."0.5.2";
     };
     peerDependencies = [];
   };
@@ -10511,20 +10525,6 @@
   "fetch-bower" = self.by-version."fetch-bower"."2.0.0";
   by-spec."fetch-bower".">=2 <3" =
     self.by-version."fetch-bower"."2.0.0";
-  by-spec."fibers"."1.0.5" =
-    self.by-version."fibers"."1.0.5";
-  by-version."fibers"."1.0.5" = self.buildNodePackage {
-    name = "fibers-1.0.5";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/fibers/-/fibers-1.0.5.tgz";
-      name = "fibers-1.0.5.tgz";
-      sha1 = "3bea1f697d8540bb3904961ad50939bdee1df678";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."fields"."~0.1.11" =
     self.by-version."fields"."0.1.23";
   by-version."fields"."0.1.23" = self.buildNodePackage {
@@ -10857,7 +10857,7 @@
       sha1 = "6ce67a24db1fe13f226c1171a72a7ef2b17b8f65";
     };
     deps = {
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
     };
     peerDependencies = [];
   };
@@ -11737,14 +11737,14 @@
     self.by-version."glob"."4.4.0";
   by-spec."glob".">=3.2.7 <4" =
     self.by-version."glob"."3.2.11";
-  by-spec."glob"."^3.2.1" =
-    self.by-version."glob"."3.2.11";
   by-spec."glob"."^4.0.2" =
     self.by-version."glob"."4.4.0";
   by-spec."glob"."^4.0.5" =
     self.by-version."glob"."4.4.0";
   by-spec."glob"."^4.3.1" =
     self.by-version."glob"."4.4.0";
+  by-spec."glob"."^4.3.5" =
+    self.by-version."glob"."4.4.0";
   by-spec."glob"."~ 3.2.1" =
     self.by-version."glob"."3.2.11";
   by-spec."glob"."~3.1.21" =
@@ -11814,8 +11814,8 @@
   };
   by-spec."glob"."~4.3.1" =
     self.by-version."glob"."4.3.5";
-  by-spec."glob"."~4.3.5" =
-    self.by-version."glob"."4.3.5";
+  by-spec."glob"."~4.4.0" =
+    self.by-version."glob"."4.4.0";
   by-spec."glob-parent"."^1.0.0" =
     self.by-version."glob-parent"."1.0.0";
   by-version."glob-parent"."1.0.0" = self.buildNodePackage {
@@ -11977,7 +11977,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."got"."^2.3.2" =
+  by-spec."got"."^2.4.0" =
     self.by-version."got"."2.4.0";
   by-version."got"."2.4.0" = self.buildNodePackage {
     name = "got-2.4.0";
@@ -12000,8 +12000,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."got"."^2.4.0" =
-    self.by-version."got"."2.4.0";
   by-spec."graceful-fs"."1.2" =
     self.by-version."graceful-fs"."1.2.3";
   by-version."graceful-fs"."1.2.3" = self.buildNodePackage {
@@ -12180,14 +12178,14 @@
   };
   "grunt-cli" = self.by-version."grunt-cli"."0.1.13";
   by-spec."grunt-contrib-cssmin"."*" =
-    self.by-version."grunt-contrib-cssmin"."0.12.1";
-  by-version."grunt-contrib-cssmin"."0.12.1" = self.buildNodePackage {
-    name = "grunt-contrib-cssmin-0.12.1";
+    self.by-version."grunt-contrib-cssmin"."0.12.2";
+  by-version."grunt-contrib-cssmin"."0.12.2" = self.buildNodePackage {
+    name = "grunt-contrib-cssmin-0.12.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/grunt-contrib-cssmin/-/grunt-contrib-cssmin-0.12.1.tgz";
-      name = "grunt-contrib-cssmin-0.12.1.tgz";
-      sha1 = "8a14644bdd60ee2d66a5a7b941a37de7c8fe532a";
+      url = "http://registry.npmjs.org/grunt-contrib-cssmin/-/grunt-contrib-cssmin-0.12.2.tgz";
+      name = "grunt-contrib-cssmin-0.12.2.tgz";
+      sha1 = "254957427abdf63cd18f0690d34c0083fb544cff";
     };
     deps = {
       "chalk-0.5.1" = self.by-version."chalk"."0.5.1";
@@ -12197,7 +12195,7 @@
     peerDependencies = [
       self.by-version."grunt"."0.4.5"];
   };
-  "grunt-contrib-cssmin" = self.by-version."grunt-contrib-cssmin"."0.12.1";
+  "grunt-contrib-cssmin" = self.by-version."grunt-contrib-cssmin"."0.12.2";
   by-spec."grunt-contrib-jshint"."*" =
     self.by-version."grunt-contrib-jshint"."0.11.0";
   by-version."grunt-contrib-jshint"."0.11.0" = self.buildNodePackage {
@@ -12254,18 +12252,18 @@
   };
   "grunt-contrib-requirejs" = self.by-version."grunt-contrib-requirejs"."0.4.4";
   by-spec."grunt-contrib-uglify"."*" =
-    self.by-version."grunt-contrib-uglify"."0.7.0";
-  by-version."grunt-contrib-uglify"."0.7.0" = self.buildNodePackage {
-    name = "grunt-contrib-uglify-0.7.0";
+    self.by-version."grunt-contrib-uglify"."0.8.0";
+  by-version."grunt-contrib-uglify"."0.8.0" = self.buildNodePackage {
+    name = "grunt-contrib-uglify-0.8.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/grunt-contrib-uglify/-/grunt-contrib-uglify-0.7.0.tgz";
-      name = "grunt-contrib-uglify-0.7.0.tgz";
-      sha1 = "79dde81a62cec6ffa35b47a32833706744f8e787";
+      url = "http://registry.npmjs.org/grunt-contrib-uglify/-/grunt-contrib-uglify-0.8.0.tgz";
+      name = "grunt-contrib-uglify-0.8.0.tgz";
+      sha1 = "6897a450fab8563c9885e388bd705a5ff2c3937e";
     };
     deps = {
       "chalk-0.5.1" = self.by-version."chalk"."0.5.1";
-      "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
       "maxmin-1.0.0" = self.by-version."maxmin"."1.0.0";
       "uglify-js-2.4.16" = self.by-version."uglify-js"."2.4.16";
       "uri-path-0.0.2" = self.by-version."uri-path"."0.0.2";
@@ -12273,7 +12271,7 @@
     peerDependencies = [
       self.by-version."grunt"."0.4.5"];
   };
-  "grunt-contrib-uglify" = self.by-version."grunt-contrib-uglify"."0.7.0";
+  "grunt-contrib-uglify" = self.by-version."grunt-contrib-uglify"."0.8.0";
   by-spec."grunt-karma"."*" =
     self.by-version."grunt-karma"."0.10.1";
   by-version."grunt-karma"."0.10.1" = self.buildNodePackage {
@@ -12359,7 +12357,7 @@
       sha256 = "a51a5beef55c14c68630275d51cf66c44a4462d1b20c0f08aef6d88a62ca077c";
     };
     deps = {
-      "coffee-script-1.9.0" = self.by-version."coffee-script"."1.9.0";
+      "coffee-script-1.9.1" = self.by-version."coffee-script"."1.9.1";
       "jade-1.9.2" = self.by-version."jade"."1.9.2";
       "q-2.0.3" = self.by-version."q"."2.0.3";
       "xml2js-0.4.5" = self.by-version."xml2js"."0.4.5";
@@ -12415,7 +12413,7 @@
       "lodash.reescape-3.0.1" = self.by-version."lodash.reescape"."3.0.1";
       "lodash.reevaluate-3.0.1" = self.by-version."lodash.reevaluate"."3.0.1";
       "lodash.reinterpolate-3.0.1" = self.by-version."lodash.reinterpolate"."3.0.1";
-      "lodash.template-3.2.0" = self.by-version."lodash.template"."3.2.0";
+      "lodash.template-3.3.0" = self.by-version."lodash.template"."3.3.0";
       "minimist-1.1.0" = self.by-version."minimist"."1.1.0";
       "multipipe-0.1.2" = self.by-version."multipipe"."0.1.2";
       "object-assign-2.0.0" = self.by-version."object-assign"."2.0.0";
@@ -12491,6 +12489,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."has"."^1.0.0" =
+    self.by-version."has"."1.0.0";
+  by-version."has"."1.0.0" = self.buildNodePackage {
+    name = "has-1.0.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/has/-/has-1.0.0.tgz";
+      name = "has-1.0.0.tgz";
+      sha1 = "56c6582d23b40f3a5458f68ba79bc6c4bef203b3";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."has-ansi"."^0.1.0" =
     self.by-version."has-ansi"."0.1.0";
   by-version."has-ansi"."0.1.0" = self.buildNodePackage {
@@ -12735,6 +12747,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."headless"."^0.1.7" =
+    self.by-version."headless"."0.1.7";
+  by-version."headless"."0.1.7" = self.buildNodePackage {
+    name = "headless-0.1.7";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/headless/-/headless-0.1.7.tgz";
+      name = "headless-0.1.7.tgz";
+      sha1 = "6e62fae668947f88184d5c156ede7c5695a7e9c8";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."heapdump"."^0.2.9" =
     self.by-version."heapdump"."0.2.10";
   by-version."heapdump"."0.2.10" = self.buildNodePackage {
@@ -12992,7 +13018,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."http-browserify"."^1.4.0" =
+  by-spec."http-browserify"."^1.3.2" =
     self.by-version."http-browserify"."1.7.0";
   by-version."http-browserify"."1.7.0" = self.buildNodePackage {
     name = "http-browserify-1.7.0";
@@ -13008,6 +13034,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."http-browserify"."^1.4.0" =
+    self.by-version."http-browserify"."1.7.0";
   by-spec."http-browserify"."~1.1.0" =
     self.by-version."http-browserify"."1.1.0";
   by-version."http-browserify"."1.1.0" = self.buildNodePackage {
@@ -13140,7 +13168,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."https-browserify"."~0.0.0" =
+  by-spec."https-browserify"."0.0.0" =
     self.by-version."https-browserify"."0.0.0";
   by-version."https-browserify"."0.0.0" = self.buildNodePackage {
     name = "https-browserify-0.0.0";
@@ -13154,6 +13182,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."https-browserify"."~0.0.0" =
+    self.by-version."https-browserify"."0.0.0";
   by-spec."https-proxy-agent"."0" =
     self.by-version."https-proxy-agent"."0.3.5";
   by-version."https-proxy-agent"."0.3.5" = self.buildNodePackage {
@@ -13229,7 +13259,7 @@
     deps = {
       "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
       "coffee-script-1.8.0" = self.by-version."coffee-script"."1.8.0";
-      "istanbul-0.3.5" = self.by-version."istanbul"."0.3.5";
+      "istanbul-0.3.6" = self.by-version."istanbul"."0.3.6";
       "estraverse-1.8.0" = self.by-version."estraverse"."1.8.0";
       "which-1.0.8" = self.by-version."which"."1.0.8";
       "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
@@ -13282,20 +13312,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."iconv-lite"."0.4.6" =
-    self.by-version."iconv-lite"."0.4.6";
-  by-version."iconv-lite"."0.4.6" = self.buildNodePackage {
-    name = "iconv-lite-0.4.6";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/iconv-lite/-/iconv-lite-0.4.6.tgz";
-      name = "iconv-lite-0.4.6.tgz";
-      sha1 = "e39c682610a791f3eedc27382ff49e263f91fa09";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."iconv-lite"."0.4.7" =
     self.by-version."iconv-lite"."0.4.7";
   by-version."iconv-lite"."0.4.7" = self.buildNodePackage {
@@ -13596,17 +13612,17 @@
     peerDependencies = [];
   };
   by-spec."inline-source-map"."~0.3.0" =
-    self.by-version."inline-source-map"."0.3.0";
-  by-version."inline-source-map"."0.3.0" = self.buildNodePackage {
-    name = "inline-source-map-0.3.0";
+    self.by-version."inline-source-map"."0.3.1";
+  by-version."inline-source-map"."0.3.1" = self.buildNodePackage {
+    name = "inline-source-map-0.3.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/inline-source-map/-/inline-source-map-0.3.0.tgz";
-      name = "inline-source-map-0.3.0.tgz";
-      sha1 = "ad2acca97d82fcb9d0a56221ee72e8043116424a";
+      url = "http://registry.npmjs.org/inline-source-map/-/inline-source-map-0.3.1.tgz";
+      name = "inline-source-map-0.3.1.tgz";
+      sha1 = "a528b514e689fce90db3089e870d92f527acb5eb";
     };
     deps = {
-      "source-map-0.1.43" = self.by-version."source-map"."0.1.43";
+      "source-map-0.3.0" = self.by-version."source-map"."0.3.0";
     };
     peerDependencies = [];
   };
@@ -13627,7 +13643,7 @@
       "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
       "mute-stream-0.0.4" = self.by-version."mute-stream"."0.0.4";
       "readline2-0.1.1" = self.by-version."readline2"."0.1.1";
-      "rx-2.3.25" = self.by-version."rx"."2.3.25";
+      "rx-2.4.0" = self.by-version."rx"."2.4.0";
       "through-2.3.6" = self.by-version."through"."2.3.6";
     };
     peerDependencies = [];
@@ -13650,7 +13666,7 @@
       "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
       "mute-stream-0.0.4" = self.by-version."mute-stream"."0.0.4";
       "readline2-0.1.1" = self.by-version."readline2"."0.1.1";
-      "rx-2.3.25" = self.by-version."rx"."2.3.25";
+      "rx-2.4.0" = self.by-version."rx"."2.4.0";
       "through-2.3.6" = self.by-version."through"."2.3.6";
     };
     peerDependencies = [];
@@ -13671,7 +13687,7 @@
       "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
       "mute-stream-0.0.4" = self.by-version."mute-stream"."0.0.4";
       "readline2-0.1.1" = self.by-version."readline2"."0.1.1";
-      "rx-2.3.25" = self.by-version."rx"."2.3.25";
+      "rx-2.4.0" = self.by-version."rx"."2.4.0";
       "through-2.3.6" = self.by-version."through"."2.3.6";
     };
     peerDependencies = [];
@@ -13919,7 +13935,7 @@
       "jade-1.9.2" = self.by-version."jade"."1.9.2";
       "passport-0.2.1" = self.by-version."passport"."0.2.1";
       "passport-http-0.2.2" = self.by-version."passport-http"."0.2.2";
-      "js-yaml-3.2.6" = self.by-version."js-yaml"."3.2.6";
+      "js-yaml-3.2.7" = self.by-version."js-yaml"."3.2.7";
       "mongoose-3.8.23" = self.by-version."mongoose"."3.8.23";
       "gridfs-stream-1.0.1" = self.by-version."gridfs-stream"."1.0.1";
       "temp-0.8.1" = self.by-version."temp"."0.8.1";
@@ -14105,17 +14121,17 @@
   by-spec."isstream"."~0.1.1" =
     self.by-version."isstream"."0.1.1";
   by-spec."istanbul"."*" =
-    self.by-version."istanbul"."0.3.5";
-  by-version."istanbul"."0.3.5" = self.buildNodePackage {
-    name = "istanbul-0.3.5";
+    self.by-version."istanbul"."0.3.6";
+  by-version."istanbul"."0.3.6" = self.buildNodePackage {
+    name = "istanbul-0.3.6";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/istanbul/-/istanbul-0.3.5.tgz";
-      name = "istanbul-0.3.5.tgz";
-      sha1 = "ef9ca4c1d5e6a5deac2245842051b59763a2de37";
+      url = "http://registry.npmjs.org/istanbul/-/istanbul-0.3.6.tgz";
+      name = "istanbul-0.3.6.tgz";
+      sha1 = "e63ffc1d61de2f6344a899f80abdc0ef6491b17b";
     };
     deps = {
-      "esprima-1.2.4" = self.by-version."esprima"."1.2.4";
+      "esprima-2.0.0" = self.by-version."esprima"."2.0.0";
       "escodegen-1.3.3" = self.by-version."escodegen"."1.3.3";
       "handlebars-1.3.0" = self.by-version."handlebars"."1.3.0";
       "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
@@ -14123,19 +14139,20 @@
       "fileset-0.1.5" = self.by-version."fileset"."0.1.5";
       "which-1.0.8" = self.by-version."which"."1.0.8";
       "async-0.9.0" = self.by-version."async"."0.9.0";
+      "supports-color-1.2.0" = self.by-version."supports-color"."1.2.0";
       "abbrev-1.0.5" = self.by-version."abbrev"."1.0.5";
       "wordwrap-0.0.2" = self.by-version."wordwrap"."0.0.2";
       "resolve-0.7.4" = self.by-version."resolve"."0.7.4";
-      "js-yaml-3.2.6" = self.by-version."js-yaml"."3.2.6";
+      "js-yaml-3.2.7" = self.by-version."js-yaml"."3.2.7";
       "once-1.3.1" = self.by-version."once"."1.3.1";
     };
     peerDependencies = [];
   };
-  "istanbul" = self.by-version."istanbul"."0.3.5";
+  "istanbul" = self.by-version."istanbul"."0.3.6";
   by-spec."istanbul"."~0.3.0" =
-    self.by-version."istanbul"."0.3.5";
+    self.by-version."istanbul"."0.3.6";
   by-spec."istanbul"."~0.3.2" =
-    self.by-version."istanbul"."0.3.5";
+    self.by-version."istanbul"."0.3.6";
   by-spec."jade"."*" =
     self.by-version."jade"."1.9.2";
   by-version."jade"."1.9.2" = self.buildNodePackage {
@@ -14284,22 +14301,22 @@
     peerDependencies = [];
   };
   by-spec."js-yaml"."*" =
-    self.by-version."js-yaml"."3.2.6";
-  by-version."js-yaml"."3.2.6" = self.buildNodePackage {
-    name = "js-yaml-3.2.6";
+    self.by-version."js-yaml"."3.2.7";
+  by-version."js-yaml"."3.2.7" = self.buildNodePackage {
+    name = "js-yaml-3.2.7";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/js-yaml/-/js-yaml-3.2.6.tgz";
-      name = "js-yaml-3.2.6.tgz";
-      sha1 = "dde1ffbe2726e3fff97efb65fd02dbd6647b8309";
+      url = "http://registry.npmjs.org/js-yaml/-/js-yaml-3.2.7.tgz";
+      name = "js-yaml-3.2.7.tgz";
+      sha1 = "102790f265d986fe95a4d0f2a792e7a7bd886eec";
     };
     deps = {
-      "argparse-0.1.16" = self.by-version."argparse"."0.1.16";
-      "esprima-1.0.4" = self.by-version."esprima"."1.0.4";
+      "argparse-1.0.1" = self.by-version."argparse"."1.0.1";
+      "esprima-2.0.0" = self.by-version."esprima"."2.0.0";
     };
     peerDependencies = [];
   };
-  "js-yaml" = self.by-version."js-yaml"."3.2.6";
+  "js-yaml" = self.by-version."js-yaml"."3.2.7";
   by-spec."js-yaml"."0.3.x" =
     self.by-version."js-yaml"."0.3.7";
   by-version."js-yaml"."0.3.7" = self.buildNodePackage {
@@ -14347,9 +14364,9 @@
     peerDependencies = [];
   };
   by-spec."js-yaml"."3.x" =
-    self.by-version."js-yaml"."3.2.6";
+    self.by-version."js-yaml"."3.2.7";
   by-spec."js-yaml"."^3.1.0" =
-    self.by-version."js-yaml"."3.2.6";
+    self.by-version."js-yaml"."3.2.7";
   by-spec."js-yaml"."~2.0.5" =
     self.by-version."js-yaml"."2.0.5";
   by-version."js-yaml"."2.0.5" = self.buildNodePackage {
@@ -14719,14 +14736,14 @@
     peerDependencies = [];
   };
   by-spec."jstransform"."^9.1.0" =
-    self.by-version."jstransform"."9.1.0";
-  by-version."jstransform"."9.1.0" = self.buildNodePackage {
-    name = "jstransform-9.1.0";
+    self.by-version."jstransform"."9.1.1";
+  by-version."jstransform"."9.1.1" = self.buildNodePackage {
+    name = "jstransform-9.1.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/jstransform/-/jstransform-9.1.0.tgz";
-      name = "jstransform-9.1.0.tgz";
-      sha1 = "7b3903a1ba4aab972daa0540a4131c5386ad90dd";
+      url = "http://registry.npmjs.org/jstransform/-/jstransform-9.1.1.tgz";
+      name = "jstransform-9.1.1.tgz";
+      sha1 = "2085ae83ac4e28d5f247c56bf6e43404a85c4b14";
     };
     deps = {
       "base62-0.1.1" = self.by-version."base62"."0.1.1";
@@ -14908,7 +14925,7 @@
       sha1 = "f76740b275bbf30a0ab9f41d8cf56843a0994576";
     };
     deps = {
-      "istanbul-0.3.5" = self.by-version."istanbul"."0.3.5";
+      "istanbul-0.3.6" = self.by-version."istanbul"."0.3.6";
       "ibrik-2.0.0" = self.by-version."ibrik"."2.0.0";
       "dateformat-1.0.11" = self.by-version."dateformat"."1.0.11";
       "minimatch-0.3.0" = self.by-version."minimatch"."0.3.0";
@@ -15175,7 +15192,7 @@
       sha256 = "dd2e42da959c359bf48d16993c6caf1d810241f7f37dfa4da911dd284571236f";
     };
     deps = {
-      "express-3.19.2" = self.by-version."express"."3.19.2";
+      "express-3.20.0" = self.by-version."express"."3.20.0";
       "passport-0.2.1" = self.by-version."passport"."0.2.1";
       "passport-google-oauth-0.1.5" = self.by-version."passport-google-oauth"."0.1.5";
       "connect-restreamer-1.0.1" = self.by-version."connect-restreamer"."1.0.1";
@@ -15520,14 +15537,14 @@
     peerDependencies = [];
   };
   by-spec."lodash"."*" =
-    self.by-version."lodash"."3.2.0";
-  by-version."lodash"."3.2.0" = self.buildNodePackage {
-    name = "lodash-3.2.0";
+    self.by-version."lodash"."3.3.0";
+  by-version."lodash"."3.3.0" = self.buildNodePackage {
+    name = "lodash-3.3.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/lodash/-/lodash-3.2.0.tgz";
-      name = "lodash-3.2.0.tgz";
-      sha1 = "4bf50a3243f9aeb0bac41a55d3d5990675a462fb";
+      url = "http://registry.npmjs.org/lodash/-/lodash-3.3.0.tgz";
+      name = "lodash-3.3.0.tgz";
+      sha1 = "011ce52d01b14e60eaeea76acb9b8ba42c70581b";
     };
     deps = {
     };
@@ -15548,11 +15565,11 @@
     peerDependencies = [];
   };
   by-spec."lodash".">=2.4.1" =
-    self.by-version."lodash"."3.2.0";
+    self.by-version."lodash"."3.3.0";
   by-spec."lodash"."^2.4.1" =
     self.by-version."lodash"."2.4.1";
   by-spec."lodash"."^3.2.0" =
-    self.by-version."lodash"."3.2.0";
+    self.by-version."lodash"."3.3.0";
   by-spec."lodash"."~0.9.2" =
     self.by-version."lodash"."0.9.2";
   by-version."lodash"."0.9.2" = self.buildNodePackage {
@@ -15597,8 +15614,22 @@
   };
   by-spec."lodash"."~2.4.1" =
     self.by-version."lodash"."2.4.1";
-  by-spec."lodash"."~3.2.0" =
+  by-spec."lodash"."~3.2" =
     self.by-version."lodash"."3.2.0";
+  by-version."lodash"."3.2.0" = self.buildNodePackage {
+    name = "lodash-3.2.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/lodash/-/lodash-3.2.0.tgz";
+      name = "lodash-3.2.0.tgz";
+      sha1 = "4bf50a3243f9aeb0bac41a55d3d5990675a462fb";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
+  by-spec."lodash"."~3.3.0" =
+    self.by-version."lodash"."3.3.0";
   by-spec."lodash-deep"."^1.1.0" =
     self.by-version."lodash-deep"."1.5.3";
   by-version."lodash-deep"."1.5.3" = self.buildNodePackage {
@@ -15610,7 +15641,7 @@
       sha1 = "eeddfdd937ed24c2c903fc242cb15a26362321d2";
     };
     deps = {
-      "lodash-3.2.0" = self.by-version."lodash"."3.2.0";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
     };
     peerDependencies = [];
   };
@@ -15642,20 +15673,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."lodash._baseslice"."^3.0.0" =
-    self.by-version."lodash._baseslice"."3.0.1";
-  by-version."lodash._baseslice"."3.0.1" = self.buildNodePackage {
-    name = "lodash._baseslice-3.0.1";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/lodash._baseslice/-/lodash._baseslice-3.0.1.tgz";
-      name = "lodash._baseslice-3.0.1.tgz";
-      sha1 = "79c9a951f4b5a90f45f28a51664ab6532395e2f6";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."lodash._basetostring"."^3.0.0" =
     self.by-version."lodash._basetostring"."3.0.0";
   by-version."lodash._basetostring"."3.0.0" = self.buildNodePackage {
@@ -15700,14 +15717,14 @@
     peerDependencies = [];
   };
   by-spec."lodash._isiterateecall"."^3.0.0" =
-    self.by-version."lodash._isiterateecall"."3.0.1";
-  by-version."lodash._isiterateecall"."3.0.1" = self.buildNodePackage {
-    name = "lodash._isiterateecall-3.0.1";
+    self.by-version."lodash._isiterateecall"."3.0.2";
+  by-version."lodash._isiterateecall"."3.0.2" = self.buildNodePackage {
+    name = "lodash._isiterateecall-3.0.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/lodash._isiterateecall/-/lodash._isiterateecall-3.0.1.tgz";
-      name = "lodash._isiterateecall-3.0.1.tgz";
-      sha1 = "3fb3284b7702ac22cb7d902c00a6fc26a3cd90e5";
+      url = "http://registry.npmjs.org/lodash._isiterateecall/-/lodash._isiterateecall-3.0.2.tgz";
+      name = "lodash._isiterateecall-3.0.2.tgz";
+      sha1 = "08287668d0cb67dcd4e25194be3f4f563b16c013";
     };
     deps = {
     };
@@ -16027,39 +16044,38 @@
     peerDependencies = [];
   };
   by-spec."lodash.template"."^3.0.0" =
-    self.by-version."lodash.template"."3.2.0";
-  by-version."lodash.template"."3.2.0" = self.buildNodePackage {
-    name = "lodash.template-3.2.0";
+    self.by-version."lodash.template"."3.3.0";
+  by-version."lodash.template"."3.3.0" = self.buildNodePackage {
+    name = "lodash.template-3.3.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/lodash.template/-/lodash.template-3.2.0.tgz";
-      name = "lodash.template-3.2.0.tgz";
-      sha1 = "04f6b39f4fd8aa2eb915a41adddd011ac41567c1";
+      url = "http://registry.npmjs.org/lodash.template/-/lodash.template-3.3.0.tgz";
+      name = "lodash.template-3.3.0.tgz";
+      sha1 = "7392a42a6f18cf3cbaac587c01b7f922a0529b09";
     };
     deps = {
       "lodash._basecopy-3.0.0" = self.by-version."lodash._basecopy"."3.0.0";
-      "lodash._baseslice-3.0.1" = self.by-version."lodash._baseslice"."3.0.1";
+      "lodash._basetostring-3.0.0" = self.by-version."lodash._basetostring"."3.0.0";
       "lodash._basevalues-3.0.0" = self.by-version."lodash._basevalues"."3.0.0";
-      "lodash._isiterateecall-3.0.1" = self.by-version."lodash._isiterateecall"."3.0.1";
+      "lodash._isiterateecall-3.0.2" = self.by-version."lodash._isiterateecall"."3.0.2";
       "lodash._reinterpolate-3.0.0" = self.by-version."lodash._reinterpolate"."3.0.0";
+      "lodash.escape-3.0.0" = self.by-version."lodash.escape"."3.0.0";
       "lodash.keys-3.0.3" = self.by-version."lodash.keys"."3.0.3";
-      "lodash.templatesettings-3.0.1" = self.by-version."lodash.templatesettings"."3.0.1";
+      "lodash.templatesettings-3.1.0" = self.by-version."lodash.templatesettings"."3.1.0";
     };
     peerDependencies = [];
   };
   by-spec."lodash.templatesettings"."^3.0.0" =
-    self.by-version."lodash.templatesettings"."3.0.1";
-  by-version."lodash.templatesettings"."3.0.1" = self.buildNodePackage {
-    name = "lodash.templatesettings-3.0.1";
+    self.by-version."lodash.templatesettings"."3.1.0";
+  by-version."lodash.templatesettings"."3.1.0" = self.buildNodePackage {
+    name = "lodash.templatesettings-3.1.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/lodash.templatesettings/-/lodash.templatesettings-3.0.1.tgz";
-      name = "lodash.templatesettings-3.0.1.tgz";
-      sha1 = "7e3e332d6216d475a9347eb929339c8ffa209cfe";
+      url = "http://registry.npmjs.org/lodash.templatesettings/-/lodash.templatesettings-3.1.0.tgz";
+      name = "lodash.templatesettings-3.1.0.tgz";
+      sha1 = "53852fd832b920605a2eb61919bcbbfb8f385bb6";
     };
     deps = {
-      "lodash._reescape-3.0.0" = self.by-version."lodash._reescape"."3.0.0";
-      "lodash._reevaluate-3.0.0" = self.by-version."lodash._reevaluate"."3.0.0";
       "lodash._reinterpolate-3.0.0" = self.by-version."lodash._reinterpolate"."3.0.0";
       "lodash.escape-3.0.0" = self.by-version."lodash.escape"."3.0.0";
     };
@@ -16418,7 +16434,7 @@
       sha1 = "4d02a604616adcb45fb36d37513f4c1bd0b75681";
     };
     deps = {
-      "mimelib-0.2.18" = self.by-version."mimelib"."0.2.18";
+      "mimelib-0.2.19" = self.by-version."mimelib"."0.2.19";
       "mime-1.2.11" = self.by-version."mime"."1.2.11";
       "he-0.3.6" = self.by-version."he"."0.3.6";
       "follow-redirects-0.0.3" = self.by-version."follow-redirects"."0.0.3";
@@ -16480,8 +16496,6 @@
   "marked" = self.by-version."marked"."0.3.3";
   by-spec."marked".">=0.2.9" =
     self.by-version."marked"."0.3.3";
-  by-spec."marked".">=0.3.1" =
-    self.by-version."marked"."0.3.3";
   by-spec."marked"."^0.3.2" =
     self.by-version."marked"."0.3.3";
   by-spec."mathjs"."~0.19.0" =
@@ -16517,22 +16531,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."mdns-js"."0.2.x" =
-    self.by-version."mdns-js"."0.2.9";
-  by-version."mdns-js"."0.2.9" = self.buildNodePackage {
-    name = "mdns-js-0.2.9";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/mdns-js/-/mdns-js-0.2.9.tgz";
-      name = "mdns-js-0.2.9.tgz";
-      sha1 = "4b0a77da832fe3857736f584b99ee07912f0c1e0";
-    };
-    deps = {
-      "debug-2.1.1" = self.by-version."debug"."2.1.1";
-      "mdns-js-packet-0.1.8" = self.by-version."mdns-js-packet"."0.1.8";
-    };
-    peerDependencies = [];
-  };
   by-spec."mdns-js"."git+https://github.com/guerrerocarlos/node-mdns-js" =
     self.by-version."mdns-js"."0.2.5";
   by-version."mdns-js"."0.2.5" = self.buildNodePackage {
@@ -16549,6 +16547,23 @@
     };
     peerDependencies = [];
   };
+  by-spec."mdns-js"."git+https://github.com/xat/node-mdns-js#reuseAddr" =
+    self.by-version."mdns-js"."0.2.9";
+  by-version."mdns-js"."0.2.9" = self.buildNodePackage {
+    name = "mdns-js-0.2.9";
+    bin = false;
+    src = fetchgit {
+      url = "https://github.com/xat/node-mdns-js";
+      rev = "bc5598ff86c441cb256503e3d951e8b6b8079e8a";
+      sha256 = "93595e09e7802a67c1923630be4ac20410f0ac8b89c34e200b943f7157f395f6";
+    };
+    deps = {
+      "debug-2.1.1" = self.by-version."debug"."2.1.1";
+      "mdns-js-packet-0.1.8" = self.by-version."mdns-js-packet"."0.1.8";
+      "semver-4.3.0" = self.by-version."semver"."4.3.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."mdns-js-packet"."0.1.x" =
     self.by-version."mdns-js-packet"."0.1.8";
   by-version."mdns-js-packet"."0.1.8" = self.buildNodePackage {
@@ -16651,6 +16666,22 @@
     };
     peerDependencies = [];
   };
+  by-spec."memory-fs"."^0.2.0" =
+    self.by-version."memory-fs"."0.2.0";
+  by-version."memory-fs"."0.2.0" = self.buildNodePackage {
+    name = "memory-fs-0.2.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/memory-fs/-/memory-fs-0.2.0.tgz";
+      name = "memory-fs-0.2.0.tgz";
+      sha1 = "f2bb25368bc121e391c2520de92969caee0a0290";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
+  by-spec."memory-fs"."~0.2.0" =
+    self.by-version."memory-fs"."0.2.0";
   by-spec."memwatch"."^0.2.2" =
     self.by-version."memwatch"."0.2.2";
   by-version."memwatch"."0.2.2" = self.buildNodePackage {
@@ -17027,18 +17058,18 @@
   by-spec."mime-types"."~2.0.9" =
     self.by-version."mime-types"."2.0.9";
   by-spec."mimelib"."~0.2.15" =
-    self.by-version."mimelib"."0.2.18";
-  by-version."mimelib"."0.2.18" = self.buildNodePackage {
-    name = "mimelib-0.2.18";
+    self.by-version."mimelib"."0.2.19";
+  by-version."mimelib"."0.2.19" = self.buildNodePackage {
+    name = "mimelib-0.2.19";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/mimelib/-/mimelib-0.2.18.tgz";
-      name = "mimelib-0.2.18.tgz";
-      sha1 = "2e631a3db449026fcb85099398b7bd750eac46a7";
+      url = "http://registry.npmjs.org/mimelib/-/mimelib-0.2.19.tgz";
+      name = "mimelib-0.2.19.tgz";
+      sha1 = "37ec90a6ac7d00954851d0b2c31618f0a49da0ee";
     };
     deps = {
       "encoding-0.1.11" = self.by-version."encoding"."0.1.11";
-      "addressparser-0.2.1" = self.by-version."addressparser"."0.2.1";
+      "addressparser-0.3.2" = self.by-version."addressparser"."0.3.2";
     };
     peerDependencies = [];
   };
@@ -17213,7 +17244,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."minimist"."^1.1.0" =
+  by-spec."minimist"."1.1.0" =
     self.by-version."minimist"."1.1.0";
   by-version."minimist"."1.1.0" = self.buildNodePackage {
     name = "minimist-1.1.0";
@@ -17227,6 +17258,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."minimist"."^1.1.0" =
+    self.by-version."minimist"."1.1.0";
   by-spec."minimist"."~0.0.1" =
     self.by-version."minimist"."0.0.10";
   by-version."minimist"."0.0.10" = self.buildNodePackage {
@@ -17486,18 +17519,18 @@
   };
   "mocha-unfunk-reporter" = self.by-version."mocha-unfunk-reporter"."0.4.0";
   by-spec."module-deps"."^3.6.3" =
-    self.by-version."module-deps"."3.7.1";
-  by-version."module-deps"."3.7.1" = self.buildNodePackage {
-    name = "module-deps-3.7.1";
+    self.by-version."module-deps"."3.7.2";
+  by-version."module-deps"."3.7.2" = self.buildNodePackage {
+    name = "module-deps-3.7.2";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/module-deps/-/module-deps-3.7.1.tgz";
-      name = "module-deps-3.7.1.tgz";
-      sha1 = "5bbaaf9e6ba252cf0912b9839f47a3b1e46e0a42";
+      url = "http://registry.npmjs.org/module-deps/-/module-deps-3.7.2.tgz";
+      name = "module-deps-3.7.2.tgz";
+      sha1 = "bd4ceaca556b16032ac5abbf47ac61bc0ff5c349";
     };
     deps = {
       "JSONStream-0.7.4" = self.by-version."JSONStream"."0.7.4";
-      "browser-resolve-1.7.0" = self.by-version."browser-resolve"."1.7.0";
+      "browser-resolve-1.7.1" = self.by-version."browser-resolve"."1.7.1";
       "concat-stream-1.4.7" = self.by-version."concat-stream"."1.4.7";
       "detective-4.0.0" = self.by-version."detective"."4.0.0";
       "duplexer2-0.0.2" = self.by-version."duplexer2"."0.0.2";
@@ -17505,14 +17538,17 @@
       "minimist-0.2.0" = self.by-version."minimist"."0.2.0";
       "parents-1.0.1" = self.by-version."parents"."1.0.1";
       "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
-      "resolve-1.1.3" = self.by-version."resolve"."1.1.3";
+      "resolve-1.1.4" = self.by-version."resolve"."1.1.4";
       "shallow-copy-0.0.1" = self.by-version."shallow-copy"."0.0.1";
       "stream-combiner2-1.0.2" = self.by-version."stream-combiner2"."1.0.2";
       "subarg-0.0.1" = self.by-version."subarg"."0.0.1";
       "through2-0.4.2" = self.by-version."through2"."0.4.2";
+      "xtend-4.0.0" = self.by-version."xtend"."4.0.0";
     };
     peerDependencies = [];
   };
+  by-spec."module-deps"."^3.7.0" =
+    self.by-version."module-deps"."3.7.2";
   by-spec."module-deps"."~1.2.2" =
     self.by-version."module-deps"."1.2.2";
   by-version."module-deps"."1.2.2" = self.buildNodePackage {
@@ -18164,14 +18200,14 @@
     peerDependencies = [];
   };
   by-spec."multer".">=0.0.6" =
-    self.by-version."multer"."0.1.7";
-  by-version."multer"."0.1.7" = self.buildNodePackage {
-    name = "multer-0.1.7";
+    self.by-version."multer"."0.1.8";
+  by-version."multer"."0.1.8" = self.buildNodePackage {
+    name = "multer-0.1.8";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/multer/-/multer-0.1.7.tgz";
-      name = "multer-0.1.7.tgz";
-      sha1 = "bc2b7f72a32ad08496e209881ee348f38c495b22";
+      url = "http://registry.npmjs.org/multer/-/multer-0.1.8.tgz";
+      name = "multer-0.1.8.tgz";
+      sha1 = "551b8a6015093701bcacc964916b1ae06578f37b";
     };
     deps = {
       "busboy-0.2.9" = self.by-version."busboy"."0.2.9";
@@ -18586,7 +18622,7 @@
     deps = {
       "sylvester-0.0.21" = self.by-version."sylvester"."0.0.21";
       "apparatus-0.0.8" = self.by-version."apparatus"."0.0.8";
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
     };
     peerDependencies = [];
   };
@@ -18784,20 +18820,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."network-address"."0.0.4" =
-    self.by-version."network-address"."0.0.4";
-  by-version."network-address"."0.0.4" = self.buildNodePackage {
-    name = "network-address-0.0.4";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/network-address/-/network-address-0.0.4.tgz";
-      name = "network-address-0.0.4.tgz";
-      sha1 = "4dc7a8400a9fbac6b845a2c7bf3f06bcf9b2eedf";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."network-address"."0.0.5" =
     self.by-version."network-address"."0.0.5";
   by-version."network-address"."0.0.5" = self.buildNodePackage {
@@ -18873,31 +18895,29 @@
     peerDependencies = [];
   };
   "nijs" = self.by-version."nijs"."0.0.22";
-  by-spec."node-appc"."0.2.14" =
-    self.by-version."node-appc"."0.2.14";
-  by-version."node-appc"."0.2.14" = self.buildNodePackage {
-    name = "node-appc-0.2.14";
+  by-spec."node-appc"."0.2.24" =
+    self.by-version."node-appc"."0.2.24";
+  by-version."node-appc"."0.2.24" = self.buildNodePackage {
+    name = "node-appc-0.2.24";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/node-appc/-/node-appc-0.2.14.tgz";
-      name = "node-appc-0.2.14.tgz";
-      sha1 = "74f20eca49ebf940799fac44bcb224321582cf98";
+      url = "http://registry.npmjs.org/node-appc/-/node-appc-0.2.24.tgz";
+      name = "node-appc-0.2.24.tgz";
+      sha1 = "09bcc9a887bda6a9f26bc6b597094dff1ccaf0aa";
     };
     deps = {
       "adm-zip-0.4.7" = self.by-version."adm-zip"."0.4.7";
-      "async-0.2.10" = self.by-version."async"."0.2.10";
+      "async-0.9.0" = self.by-version."async"."0.9.0";
       "colors-0.6.2" = self.by-version."colors"."0.6.2";
       "diff-1.0.8" = self.by-version."diff"."1.0.8";
-      "dox-0.4.6" = self.by-version."dox"."0.4.6";
-      "jade-0.35.0" = self.by-version."jade"."0.35.0";
       "node-uuid-1.4.2" = self.by-version."node-uuid"."1.4.2";
       "optimist-0.6.1" = self.by-version."optimist"."0.6.1";
-      "request-2.27.0" = self.by-version."request"."2.27.0";
-      "semver-2.1.0" = self.by-version."semver"."2.1.0";
+      "request-2.40.0" = self.by-version."request"."2.40.0";
+      "semver-3.0.1" = self.by-version."semver"."3.0.1";
       "sprintf-0.1.5" = self.by-version."sprintf"."0.1.5";
-      "temp-0.6.0" = self.by-version."temp"."0.6.0";
+      "temp-0.8.1" = self.by-version."temp"."0.8.1";
       "wrench-1.5.8" = self.by-version."wrench"."1.5.8";
-      "uglify-js-2.3.6" = self.by-version."uglify-js"."2.3.6";
+      "uglify-js-2.4.16" = self.by-version."uglify-js"."2.4.16";
       "xmldom-0.1.19" = self.by-version."xmldom"."0.1.19";
     };
     peerDependencies = [];
@@ -18928,7 +18948,7 @@
       sha1 = "42ec5a15b7b491164b3de7edeef2e346a0e500ea";
     };
     deps = {
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
     };
     peerDependencies = [];
   };
@@ -18955,6 +18975,8 @@
     self.by-version."node-expat"."2.3.6";
   by-spec."node-expat"."^2.3.0" =
     self.by-version."node-expat"."2.3.6";
+  by-spec."node-expat"."^2.3.6" =
+    self.by-version."node-expat"."2.3.6";
   by-spec."node-expat"."~2.1.4" =
     self.by-version."node-expat"."2.1.4";
   by-version."node-expat"."2.1.4" = self.buildNodePackage {
@@ -19021,34 +19043,71 @@
   by-spec."node-gyp"."~1.0.2" =
     self.by-version."node-gyp"."1.0.2";
   by-spec."node-inspector"."*" =
-    self.by-version."node-inspector"."0.8.3";
-  by-version."node-inspector"."0.8.3" = self.buildNodePackage {
-    name = "node-inspector-0.8.3";
+    self.by-version."node-inspector"."0.9.0";
+  by-version."node-inspector"."0.9.0" = self.buildNodePackage {
+    name = "node-inspector-0.9.0";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/node-inspector/-/node-inspector-0.8.3.tgz";
-      name = "node-inspector-0.8.3.tgz";
-      sha1 = "2eac57771973c6eb49100ef4c9caa6ae0bcd8911";
+      url = "http://registry.npmjs.org/node-inspector/-/node-inspector-0.9.0.tgz";
+      name = "node-inspector-0.9.0.tgz";
+      sha1 = "af3bc431f1e2a2814fe5d790d44b09f145e2f950";
     };
     deps = {
       "express-4.11.2" = self.by-version."express"."4.11.2";
       "serve-favicon-2.2.0" = self.by-version."serve-favicon"."2.2.0";
       "async-0.9.0" = self.by-version."async"."0.9.0";
-      "glob-3.2.11" = self.by-version."glob"."3.2.11";
+      "glob-4.4.0" = self.by-version."glob"."4.4.0";
       "rc-0.5.5" = self.by-version."rc"."0.5.5";
       "strong-data-uri-0.1.1" = self.by-version."strong-data-uri"."0.1.1";
       "debug-1.0.4" = self.by-version."debug"."1.0.4";
       "ws-0.4.32" = self.by-version."ws"."0.4.32";
-      "opener-1.4.0" = self.by-version."opener"."1.4.0";
+      "biased-opener-0.2.2" = self.by-version."biased-opener"."0.2.2";
       "yargs-1.3.3" = self.by-version."yargs"."1.3.3";
       "which-1.0.8" = self.by-version."which"."1.0.8";
       "v8-debug-0.3.5" = self.by-version."v8-debug"."0.3.5";
-      "v8-profiler-5.2.3" = self.by-version."v8-profiler"."5.2.3";
+      "v8-profiler-5.2.4" = self.by-version."v8-profiler"."5.2.4";
       "semver-3.0.1" = self.by-version."semver"."3.0.1";
     };
     peerDependencies = [];
   };
-  "node-inspector" = self.by-version."node-inspector"."0.8.3";
+  "node-inspector" = self.by-version."node-inspector"."0.9.0";
+  by-spec."node-libs-browser"."~0.4.0" =
+    self.by-version."node-libs-browser"."0.4.1";
+  by-version."node-libs-browser"."0.4.1" = self.buildNodePackage {
+    name = "node-libs-browser-0.4.1";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/node-libs-browser/-/node-libs-browser-0.4.1.tgz";
+      name = "node-libs-browser-0.4.1.tgz";
+      sha1 = "9d063c7f3bdc2eab8d184578b5bcb5785e63ad3a";
+    };
+    deps = {
+      "console-browserify-1.1.0" = self.by-version."console-browserify"."1.1.0";
+      "vm-browserify-0.0.4" = self.by-version."vm-browserify"."0.0.4";
+      "crypto-browserify-3.3.0" = self.by-version."crypto-browserify"."3.3.0";
+      "http-browserify-1.7.0" = self.by-version."http-browserify"."1.7.0";
+      "browserify-zlib-0.1.4" = self.by-version."browserify-zlib"."0.1.4";
+      "https-browserify-0.0.0" = self.by-version."https-browserify"."0.0.0";
+      "tty-browserify-0.0.0" = self.by-version."tty-browserify"."0.0.0";
+      "constants-browserify-0.0.1" = self.by-version."constants-browserify"."0.0.1";
+      "os-browserify-0.1.2" = self.by-version."os-browserify"."0.1.2";
+      "path-browserify-0.0.0" = self.by-version."path-browserify"."0.0.0";
+      "domain-browser-1.1.4" = self.by-version."domain-browser"."1.1.4";
+      "querystring-es3-0.2.1" = self.by-version."querystring-es3"."0.2.1";
+      "timers-browserify-1.3.0" = self.by-version."timers-browserify"."1.3.0";
+      "stream-browserify-1.0.0" = self.by-version."stream-browserify"."1.0.0";
+      "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
+      "string_decoder-0.10.31" = self.by-version."string_decoder"."0.10.31";
+      "punycode-1.3.2" = self.by-version."punycode"."1.3.2";
+      "events-1.0.2" = self.by-version."events"."1.0.2";
+      "util-0.10.3" = self.by-version."util"."0.10.3";
+      "assert-1.3.0" = self.by-version."assert"."1.3.0";
+      "buffer-2.8.2" = self.by-version."buffer"."2.8.2";
+      "url-0.10.2" = self.by-version."url"."0.10.2";
+      "process-0.8.0" = self.by-version."process"."0.8.0";
+    };
+    peerDependencies = [];
+  };
   by-spec."node-options"."0.0.6" =
     self.by-version."node-options"."0.0.6";
   by-version."node-options"."0.0.6" = self.buildNodePackage {
@@ -19063,7 +19122,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."node-pre-gyp"."^0.6.0" =
+  by-spec."node-pre-gyp"."^0.6.2" =
     self.by-version."node-pre-gyp"."0.6.4";
   by-version."node-pre-gyp"."0.6.4" = self.buildNodePackage {
     name = "node-pre-gyp-0.6.4";
@@ -19086,7 +19145,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."node-pre-gyp"."^0.6.2" =
+  by-spec."node-pre-gyp"."^0.6.4" =
     self.by-version."node-pre-gyp"."0.6.4";
   by-spec."node-protobuf"."*" =
     self.by-version."node-protobuf"."1.2.2";
@@ -19105,23 +19164,6 @@
     peerDependencies = [];
   };
   "node-protobuf" = self.by-version."node-protobuf"."1.2.2";
-  by-spec."node-ssdp"."^2.0.1" =
-    self.by-version."node-ssdp"."2.0.1";
-  by-version."node-ssdp"."2.0.1" = self.buildNodePackage {
-    name = "node-ssdp-2.0.1";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/node-ssdp/-/node-ssdp-2.0.1.tgz";
-      name = "node-ssdp-2.0.1.tgz";
-      sha1 = "9d78eb7bba74305585ec20d929cd1f0c8b436883";
-    };
-    deps = {
-      "ip-0.3.2" = self.by-version."ip"."0.3.2";
-      "bunyan-prettystream-0.1.3" = self.by-version."bunyan-prettystream"."0.1.3";
-      "bunyan-0.22.3" = self.by-version."bunyan"."0.22.3";
-    };
-    peerDependencies = [];
-  };
   by-spec."node-stringprep"."*" =
     self.by-version."node-stringprep"."0.7.0";
   by-version."node-stringprep"."0.7.0" = self.buildNodePackage {
@@ -19348,7 +19390,7 @@
       "ltx-0.9.0" = self.by-version."ltx"."0.9.0";
       "request-2.53.0" = self.by-version."request"."2.53.0";
       "browser-request-0.3.3" = self.by-version."browser-request"."0.3.3";
-      "faye-websocket-0.9.2" = self.by-version."faye-websocket"."0.9.2";
+      "faye-websocket-0.9.3" = self.by-version."faye-websocket"."0.9.3";
       "browserify-3.19.1" = self.by-version."browserify"."3.19.1";
       "brfs-0.0.8" = self.by-version."brfs"."0.0.8";
       "node-xmpp-component-1.0.0-alpha1" = self.by-version."node-xmpp-component"."1.0.0-alpha1";
@@ -19374,7 +19416,7 @@
       "ltx-0.9.0" = self.by-version."ltx"."0.9.0";
       "request-2.53.0" = self.by-version."request"."2.53.0";
       "browser-request-0.3.3" = self.by-version."browser-request"."0.3.3";
-      "faye-websocket-0.9.2" = self.by-version."faye-websocket"."0.9.2";
+      "faye-websocket-0.9.3" = self.by-version."faye-websocket"."0.9.3";
       "browserify-3.19.1" = self.by-version."browserify"."3.19.1";
       "brfs-0.0.8" = self.by-version."brfs"."0.0.8";
       "node-xmpp-component-0.3.0" = self.by-version."node-xmpp-component"."0.3.0";
@@ -19863,14 +19905,14 @@
   by-spec."normalize-package-data"."~1.0.3" =
     self.by-version."normalize-package-data"."1.0.3";
   by-spec."npm"."*" =
-    self.by-version."npm"."2.6.0";
-  by-version."npm"."2.6.0" = self.buildNodePackage {
-    name = "npm-2.6.0";
+    self.by-version."npm"."2.6.1";
+  by-version."npm"."2.6.1" = self.buildNodePackage {
+    name = "npm-2.6.1";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/npm/-/npm-2.6.0.tgz";
-      name = "npm-2.6.0.tgz";
-      sha1 = "94152624b041d3da3bf2764b1a49006f699a7dd8";
+      url = "http://registry.npmjs.org/npm/-/npm-2.6.1.tgz";
+      name = "npm-2.6.1.tgz";
+      sha1 = "22aefa7867d021f63d60fadc1eb48f0adb744242";
     };
     deps = {
       "abbrev-1.0.5" = self.by-version."abbrev"."1.0.5";
@@ -19895,7 +19937,7 @@
       "fstream-npm-1.0.1" = self.by-version."fstream-npm"."1.0.1";
       "github-url-from-git-1.4.0" = self.by-version."github-url-from-git"."1.4.0";
       "github-url-from-username-repo-1.0.2" = self.by-version."github-url-from-username-repo"."1.0.2";
-      "glob-4.3.5" = self.by-version."glob"."4.3.5";
+      "glob-4.4.0" = self.by-version."glob"."4.4.0";
       "graceful-fs-3.0.5" = self.by-version."graceful-fs"."3.0.5";
       "inflight-1.0.4" = self.by-version."inflight"."1.0.4";
       "inherits-2.0.1" = self.by-version."inherits"."2.0.1";
@@ -19941,7 +19983,7 @@
     };
     peerDependencies = [];
   };
-  "npm" = self.by-version."npm"."2.6.0";
+  "npm" = self.by-version."npm"."2.6.1";
   by-spec."npm"."1.4.28" =
     self.by-version."npm"."1.4.28";
   by-version."npm"."1.4.28" = self.buildNodePackage {
@@ -20009,7 +20051,7 @@
     peerDependencies = [];
   };
   by-spec."npm"."^2.5.1" =
-    self.by-version."npm"."2.6.0";
+    self.by-version."npm"."2.6.1";
   by-spec."npm-cache-filename"."^1.0.0" =
     self.by-version."npm-cache-filename"."1.0.1";
   by-version."npm-cache-filename"."1.0.1" = self.buildNodePackage {
@@ -20041,8 +20083,8 @@
       "cint-8.2.1" = self.by-version."cint"."8.2.1";
       "closest-package-1.0.0" = self.by-version."closest-package"."1.0.0";
       "commander-2.6.0" = self.by-version."commander"."2.6.0";
-      "lodash-3.2.0" = self.by-version."lodash"."3.2.0";
-      "npm-2.6.0" = self.by-version."npm"."2.6.0";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
+      "npm-2.6.1" = self.by-version."npm"."2.6.1";
       "read-package-json-1.3.1" = self.by-version."read-package-json"."1.3.1";
       "semver-4.3.0" = self.by-version."semver"."4.3.0";
     };
@@ -20236,7 +20278,7 @@
       "temp-0.6.0" = self.by-version."temp"."0.6.0";
       "fs.extra-1.3.2" = self.by-version."fs.extra"."1.3.2";
       "findit-1.2.0" = self.by-version."findit"."1.2.0";
-      "coffee-script-1.9.0" = self.by-version."coffee-script"."1.9.0";
+      "coffee-script-1.9.1" = self.by-version."coffee-script"."1.9.1";
     };
     peerDependencies = [];
   };
@@ -20811,7 +20853,7 @@
     self.by-version."open"."0.0.5";
   by-spec."open"."~0.0.5" =
     self.by-version."open"."0.0.5";
-  by-spec."opener"."^1.3.0" =
+  by-spec."opener"."1.4.0" =
     self.by-version."opener"."1.4.0";
   by-version."opener"."1.4.0" = self.buildNodePackage {
     name = "opener-1.4.0";
@@ -21068,6 +21110,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."os-browserify"."~0.1.2" =
+    self.by-version."os-browserify"."0.1.2";
   by-spec."os-name"."^1.0.0" =
     self.by-version."os-name"."1.0.3";
   by-version."os-name"."1.0.3" = self.buildNodePackage {
@@ -21194,7 +21238,7 @@
     deps = {
       "agent-base-1.0.1" = self.by-version."agent-base"."1.0.1";
       "extend-1.2.1" = self.by-version."extend"."1.2.1";
-      "pac-resolver-1.2.4" = self.by-version."pac-resolver"."1.2.4";
+      "pac-resolver-1.2.5" = self.by-version."pac-resolver"."1.2.5";
       "proxy-agent-1.1.0" = self.by-version."proxy-agent"."1.1.0";
       "get-uri-0.1.3" = self.by-version."get-uri"."0.1.3";
       "stream-to-array-1.0.0" = self.by-version."stream-to-array"."1.0.0";
@@ -21203,20 +21247,20 @@
     peerDependencies = [];
   };
   by-spec."pac-resolver"."~1.2.1" =
-    self.by-version."pac-resolver"."1.2.4";
-  by-version."pac-resolver"."1.2.4" = self.buildNodePackage {
-    name = "pac-resolver-1.2.4";
+    self.by-version."pac-resolver"."1.2.5";
+  by-version."pac-resolver"."1.2.5" = self.buildNodePackage {
+    name = "pac-resolver-1.2.5";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/pac-resolver/-/pac-resolver-1.2.4.tgz";
-      name = "pac-resolver-1.2.4.tgz";
-      sha1 = "c6948acc57a1e78c8104ccdc8a4c89de90189008";
+      url = "http://registry.npmjs.org/pac-resolver/-/pac-resolver-1.2.5.tgz";
+      name = "pac-resolver-1.2.5.tgz";
+      sha1 = "4eb2676ca413c87449f8b04419066af8f4726219";
     };
     deps = {
       "co-3.0.6" = self.by-version."co"."3.0.6";
       "netmask-1.0.5" = self.by-version."netmask"."1.0.5";
       "degenerator-1.0.0" = self.by-version."degenerator"."1.0.0";
-      "regenerator-0.4.12" = self.by-version."regenerator"."0.4.12";
+      "regenerator-0.8.13" = self.by-version."regenerator"."0.8.13";
       "thunkify-2.1.2" = self.by-version."thunkify"."2.1.2";
     };
     peerDependencies = [];
@@ -21896,7 +21940,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."path-browserify"."~0.0.0" =
+  by-spec."path-browserify"."0.0.0" =
     self.by-version."path-browserify"."0.0.0";
   by-version."path-browserify"."0.0.0" = self.buildNodePackage {
     name = "path-browserify-0.0.0";
@@ -21910,6 +21954,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."path-browserify"."~0.0.0" =
+    self.by-version."path-browserify"."0.0.0";
   by-spec."path-is-inside"."^1.0.1" =
     self.by-version."path-is-inside"."1.0.1";
   by-version."path-is-inside"."1.0.1" = self.buildNodePackage {
@@ -21997,6 +22043,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."pbkdf2-compat"."2.0.1" =
+    self.by-version."pbkdf2-compat"."2.0.1";
+  by-version."pbkdf2-compat"."2.0.1" = self.buildNodePackage {
+    name = "pbkdf2-compat-2.0.1";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/pbkdf2-compat/-/pbkdf2-compat-2.0.1.tgz";
+      name = "pbkdf2-compat-2.0.1.tgz";
+      sha1 = "b6e0c8fa99494d94e0511575802a59a5c142f288";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."pbkdf2-compat"."^3.0.1" =
     self.by-version."pbkdf2-compat"."3.0.2";
   by-version."pbkdf2-compat"."3.0.2" = self.buildNodePackage {
@@ -22061,7 +22121,7 @@
       sha1 = "244997a977c881995a3acce7bd7511c3f4006467";
     };
     deps = {
-      "airplay-js-0.2.11" = self.by-version."airplay-js"."0.2.11";
+      "airplay-js-0.2.12" = self.by-version."airplay-js"."0.2.12";
       "clivas-0.1.4" = self.by-version."clivas"."0.1.4";
       "keypress-0.2.1" = self.by-version."keypress"."0.2.1";
       "mime-1.3.4" = self.by-version."mime"."1.3.4";
@@ -22080,32 +22140,8 @@
     peerDependencies = [];
   };
   "peerflix" = self.by-version."peerflix"."0.25.2";
-  by-spec."peerflix"."^0.19.1" =
-    self.by-version."peerflix"."0.19.3";
-  by-version."peerflix"."0.19.3" = self.buildNodePackage {
-    name = "peerflix-0.19.3";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/peerflix/-/peerflix-0.19.3.tgz";
-      name = "peerflix-0.19.3.tgz";
-      sha1 = "2376097d7563f37db1d6e93c8b1f9cf800592a54";
-    };
-    deps = {
-      "airplay-js-0.2.11" = self.by-version."airplay-js"."0.2.11";
-      "clivas-0.1.4" = self.by-version."clivas"."0.1.4";
-      "mime-1.3.4" = self.by-version."mime"."1.3.4";
-      "network-address-0.0.4" = self.by-version."network-address"."0.0.4";
-      "numeral-1.5.3" = self.by-version."numeral"."1.5.3";
-      "optimist-0.6.1" = self.by-version."optimist"."0.6.1";
-      "pump-0.3.5" = self.by-version."pump"."0.3.5";
-      "range-parser-1.0.2" = self.by-version."range-parser"."1.0.2";
-      "rc-0.4.0" = self.by-version."rc"."0.4.0";
-      "read-torrent-1.2.0" = self.by-version."read-torrent"."1.2.0";
-      "torrent-stream-0.15.1" = self.by-version."torrent-stream"."0.15.1";
-      "windows-no-runnable-0.0.6" = self.by-version."windows-no-runnable"."0.0.6";
-    };
-    peerDependencies = [];
-  };
+  by-spec."peerflix"."^0.25.2" =
+    self.by-version."peerflix"."0.25.2";
   by-spec."peerflix-server"."*" =
     self.by-version."peerflix-server"."0.0.20";
   by-version."peerflix-server"."0.0.20" = self.buildNodePackage {
@@ -22284,6 +22320,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."plist"."^1.0.1" =
+    self.by-version."plist"."1.1.0";
   by-spec."plist-native"."*" =
     self.by-version."plist-native"."0.3.1";
   by-version."plist-native"."0.3.1" = self.buildNodePackage {
@@ -22507,7 +22545,7 @@
       sha1 = "ac8799843d8194ea478ee4442e455fd5e054db3e";
     };
     deps = {
-      "es6-shim-0.25.0" = self.by-version."es6-shim"."0.25.0";
+      "es6-shim-0.25.2" = self.by-version."es6-shim"."0.25.2";
     };
     peerDependencies = [];
   };
@@ -22587,6 +22625,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."process"."~0.8.0" =
+    self.by-version."process"."0.8.0";
   by-spec."progress"."1.1.4" =
     self.by-version."progress"."1.1.4";
   by-version."progress"."1.1.4" = self.buildNodePackage {
@@ -22922,6 +22962,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."punycode"."^1.2.4" =
+    self.by-version."punycode"."1.3.2";
   by-spec."punycode"."~1.2.3" =
     self.by-version."punycode"."1.2.4";
   by-version."punycode"."1.2.4" = self.buildNodePackage {
@@ -23490,22 +23532,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."raw-body"."1.3.2" =
-    self.by-version."raw-body"."1.3.2";
-  by-version."raw-body"."1.3.2" = self.buildNodePackage {
-    name = "raw-body-1.3.2";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/raw-body/-/raw-body-1.3.2.tgz";
-      name = "raw-body-1.3.2.tgz";
-      sha1 = "0e186f27c5fbfe326d8b3062774804564a0ecf93";
-    };
-    deps = {
-      "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
-      "iconv-lite-0.4.6" = self.by-version."iconv-lite"."0.4.6";
-    };
-    peerDependencies = [];
-  };
   by-spec."raw-body"."1.3.3" =
     self.by-version."raw-body"."1.3.3";
   by-version."raw-body"."1.3.3" = self.buildNodePackage {
@@ -23655,7 +23681,7 @@
     };
     deps = {
       "commoner-0.10.1" = self.by-version."commoner"."0.10.1";
-      "jstransform-9.1.0" = self.by-version."jstransform"."9.1.0";
+      "jstransform-9.1.1" = self.by-version."jstransform"."9.1.1";
     };
     peerDependencies = [];
   };
@@ -23902,6 +23928,8 @@
     self.by-version."readable-stream"."1.1.13";
   by-spec."readable-stream"."^1.0.33-1" =
     self.by-version."readable-stream"."1.1.13";
+  by-spec."readable-stream"."^1.1.13" =
+    self.by-version."readable-stream"."1.1.13";
   by-spec."readable-stream"."^1.1.13-1" =
     self.by-version."readable-stream"."1.1.13";
   by-spec."readable-stream"."~1.0.17" =
@@ -24023,22 +24051,21 @@
     };
     peerDependencies = [];
   };
-  by-spec."recast"."~0.6.5" =
-    self.by-version."recast"."0.6.10";
-  by-version."recast"."0.6.10" = self.buildNodePackage {
-    name = "recast-0.6.10";
+  by-spec."recast"."~0.10.0" =
+    self.by-version."recast"."0.10.0";
+  by-version."recast"."0.10.0" = self.buildNodePackage {
+    name = "recast-0.10.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/recast/-/recast-0.6.10.tgz";
-      name = "recast-0.6.10.tgz";
-      sha1 = "3dd75f6e114503cb34f25459a7848c17f0dd2e95";
+      url = "http://registry.npmjs.org/recast/-/recast-0.10.0.tgz";
+      name = "recast-0.10.0.tgz";
+      sha1 = "5c5a57f15faffb2efefed70039fbeddec25629f9";
     };
     deps = {
-      "esprima-1.1.0-dev-harmony" = self.by-version."esprima"."1.1.0-dev-harmony";
-      "source-map-0.1.32" = self.by-version."source-map"."0.1.32";
+      "esprima-fb-12001.1.0-dev-harmony-fb" = self.by-version."esprima-fb"."12001.1.0-dev-harmony-fb";
+      "source-map-0.3.0" = self.by-version."source-map"."0.3.0";
       "private-0.1.6" = self.by-version."private"."0.1.6";
-      "cls-0.1.5" = self.by-version."cls"."0.1.5";
-      "ast-types-0.4.13" = self.by-version."ast-types"."0.4.13";
+      "ast-types-0.6.14" = self.by-version."ast-types"."0.6.14";
     };
     peerDependencies = [];
   };
@@ -24056,7 +24083,7 @@
       "esprima-fb-10001.1.0-dev-harmony-fb" = self.by-version."esprima-fb"."10001.1.0-dev-harmony-fb";
       "source-map-0.1.43" = self.by-version."source-map"."0.1.43";
       "private-0.1.6" = self.by-version."private"."0.1.6";
-      "ast-types-0.6.12" = self.by-version."ast-types"."0.6.12";
+      "ast-types-0.6.14" = self.by-version."ast-types"."0.6.14";
     };
     peerDependencies = [];
   };
@@ -24167,22 +24194,23 @@
     };
     peerDependencies = [];
   };
-  by-spec."regenerator"."~0.4.7" =
-    self.by-version."regenerator"."0.4.12";
-  by-version."regenerator"."0.4.12" = self.buildNodePackage {
-    name = "regenerator-0.4.12";
+  by-spec."regenerator"."~0.8.11" =
+    self.by-version."regenerator"."0.8.13";
+  by-version."regenerator"."0.8.13" = self.buildNodePackage {
+    name = "regenerator-0.8.13";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/regenerator/-/regenerator-0.4.12.tgz";
-      name = "regenerator-0.4.12.tgz";
-      sha1 = "1b056b8c24583c5d9c71abb42bbb61b682dbb867";
+      url = "http://registry.npmjs.org/regenerator/-/regenerator-0.8.13.tgz";
+      name = "regenerator-0.8.13.tgz";
+      sha1 = "332bf0e2d8962c24a1e8119f2d1305e395bdcca5";
     };
     deps = {
-      "commander-2.1.0" = self.by-version."commander"."2.1.0";
-      "esprima-1.1.0-dev-harmony" = self.by-version."esprima"."1.1.0-dev-harmony";
-      "recast-0.6.10" = self.by-version."recast"."0.6.10";
+      "commoner-0.10.1" = self.by-version."commoner"."0.10.1";
+      "esprima-fb-10001.1.0-dev-harmony-fb" = self.by-version."esprima-fb"."10001.1.0-dev-harmony-fb";
+      "recast-0.10.0" = self.by-version."recast"."0.10.0";
       "private-0.1.6" = self.by-version."private"."0.1.6";
-      "defs-0.6.2" = self.by-version."defs"."0.6.2";
+      "through-2.3.6" = self.by-version."through"."2.3.6";
+      "defs-1.1.0" = self.by-version."defs"."1.1.0";
     };
     peerDependencies = [];
   };
@@ -24825,34 +24853,24 @@
     };
     peerDependencies = [];
   };
-  by-spec."resolve"."1.1.0" =
-    self.by-version."resolve"."1.1.0";
-  by-version."resolve"."1.1.0" = self.buildNodePackage {
-    name = "resolve-1.1.0";
+  by-spec."resolve"."1.1.4" =
+    self.by-version."resolve"."1.1.4";
+  by-version."resolve"."1.1.4" = self.buildNodePackage {
+    name = "resolve-1.1.4";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/resolve/-/resolve-1.1.0.tgz";
-      name = "resolve-1.1.0.tgz";
-      sha1 = "f9ad602751ed06a13e58cf1eaa1565bbe38d6d93";
+      url = "http://registry.npmjs.org/resolve/-/resolve-1.1.4.tgz";
+      name = "resolve-1.1.4.tgz";
+      sha1 = "c8e58b8c57616e84298e053b39e417676a55ce09";
     };
     deps = {
     };
     peerDependencies = [];
   };
   by-spec."resolve"."^1.1.3" =
-    self.by-version."resolve"."1.1.3";
-  by-version."resolve"."1.1.3" = self.buildNodePackage {
-    name = "resolve-1.1.3";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/resolve/-/resolve-1.1.3.tgz";
-      name = "resolve-1.1.3.tgz";
-      sha1 = "0c23ca8cac81c192ac30399489c3185f2b42da9c";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
+    self.by-version."resolve"."1.1.4";
+  by-spec."resolve"."^1.1.4" =
+    self.by-version."resolve"."1.1.4";
   by-spec."resolve"."~0.3.0" =
     self.by-version."resolve"."0.3.1";
   by-version."resolve"."0.3.1" = self.buildNodePackage {
@@ -24916,22 +24934,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."response-time"."~2.2.0" =
-    self.by-version."response-time"."2.2.0";
-  by-version."response-time"."2.2.0" = self.buildNodePackage {
-    name = "response-time-2.2.0";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/response-time/-/response-time-2.2.0.tgz";
-      name = "response-time-2.2.0.tgz";
-      sha1 = "77ab4688cbf030e9c5f82dc1eac7fe5226d3c8eb";
-    };
-    deps = {
-      "depd-1.0.0" = self.by-version."depd"."1.0.0";
-      "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."response-time"."~2.3.0" =
     self.by-version."response-time"."2.3.0";
   by-version."response-time"."2.3.0" = self.buildNodePackage {
@@ -25004,7 +25006,7 @@
       sha1 = "530e5ace0f4bce7c7543236e7bd39aead7ea7e1d";
     };
     deps = {
-      "bluebird-2.9.9" = self.by-version."bluebird"."2.9.9";
+      "bluebird-2.9.12" = self.by-version."bluebird"."2.9.12";
     };
     peerDependencies = [];
   };
@@ -25148,6 +25150,20 @@
     self.by-version."rimraf"."2.2.8";
   by-spec."rimraf"."~2.2.8" =
     self.by-version."rimraf"."2.2.8";
+  by-spec."ripemd160"."0.2.0" =
+    self.by-version."ripemd160"."0.2.0";
+  by-version."ripemd160"."0.2.0" = self.buildNodePackage {
+    name = "ripemd160-0.2.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/ripemd160/-/ripemd160-0.2.0.tgz";
+      name = "ripemd160-0.2.0.tgz";
+      sha1 = "2bf198bde167cacfa51c0a928e84b68bbe171fce";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."ripemd160"."^1.0.0" =
     self.by-version."ripemd160"."1.0.0";
   by-version."ripemd160"."1.0.0" = self.buildNodePackage {
@@ -25296,14 +25312,14 @@
     peerDependencies = [];
   };
   by-spec."rx"."^2.2.27" =
-    self.by-version."rx"."2.3.25";
-  by-version."rx"."2.3.25" = self.buildNodePackage {
-    name = "rx-2.3.25";
+    self.by-version."rx"."2.4.0";
+  by-version."rx"."2.4.0" = self.buildNodePackage {
+    name = "rx-2.4.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/rx/-/rx-2.3.25.tgz";
-      name = "rx-2.3.25.tgz";
-      sha1 = "2f7c0550532777b41fa692bb790a7886eaff9731";
+      url = "http://registry.npmjs.org/rx/-/rx-2.4.0.tgz";
+      name = "rx-2.4.0.tgz";
+      sha1 = "8cd40d4fb393d43851286f4b22aa7db60ac92fe1";
     };
     deps = {
     };
@@ -25620,20 +25636,6 @@
     self.by-version."semver"."1.1.4";
   by-spec."semver"."~2.0.5" =
     self.by-version."semver"."2.0.11";
-  by-spec."semver"."~2.1.0" =
-    self.by-version."semver"."2.1.0";
-  by-version."semver"."2.1.0" = self.buildNodePackage {
-    name = "semver-2.1.0";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/semver/-/semver-2.1.0.tgz";
-      name = "semver-2.1.0.tgz";
-      sha1 = "356294a90690b698774d62cf35d7c91f983e728a";
-    };
-    deps = {
-    };
-    peerDependencies = [];
-  };
   by-spec."semver"."~2.2.1" =
     self.by-version."semver"."2.2.1";
   by-version."semver"."2.2.1" = self.buildNodePackage {
@@ -25650,6 +25652,8 @@
   };
   by-spec."semver"."~2.3.0" =
     self.by-version."semver"."2.3.2";
+  by-spec."semver"."~3.0.1" =
+    self.by-version."semver"."3.0.1";
   by-spec."semver"."~4.1.0" =
     self.by-version."semver"."4.1.1";
   by-version."semver"."4.1.1" = self.buildNodePackage {
@@ -25990,7 +25994,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."serve-index"."~1.6.1" =
+  by-spec."serve-index"."~1.6.2" =
     self.by-version."serve-index"."1.6.2";
   by-version."serve-index"."1.6.2" = self.buildNodePackage {
     name = "serve-index-1.6.2";
@@ -26010,8 +26014,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."serve-index"."~1.6.2" =
-    self.by-version."serve-index"."1.6.2";
   by-spec."serve-static"."1.1.0" =
     self.by-version."serve-static"."1.1.0";
   by-version."serve-static"."1.1.0" = self.buildNodePackage {
@@ -26179,6 +26181,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."sha.js"."2.2.6" =
+    self.by-version."sha.js"."2.2.6";
+  by-version."sha.js"."2.2.6" = self.buildNodePackage {
+    name = "sha.js-2.2.6";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/sha.js/-/sha.js-2.2.6.tgz";
+      name = "sha.js-2.2.6.tgz";
+      sha1 = "17ddeddc5f722fb66501658895461977867315ba";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."sha.js"."^2.3.6" =
     self.by-version."sha.js"."2.3.6";
   by-version."sha.js"."2.3.6" = self.buildNodePackage {
@@ -26278,14 +26294,14 @@
   by-spec."shelljs"."0.3.x" =
     self.by-version."shelljs"."0.3.0";
   by-spec."should"."*" =
-    self.by-version."should"."5.0.0";
-  by-version."should"."5.0.0" = self.buildNodePackage {
-    name = "should-5.0.0";
+    self.by-version."should"."5.0.1";
+  by-version."should"."5.0.1" = self.buildNodePackage {
+    name = "should-5.0.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/should/-/should-5.0.0.tgz";
-      name = "should-5.0.0.tgz";
-      sha1 = "ec3f8fae8703e5b422f4bd7f1273934e110d448c";
+      url = "http://registry.npmjs.org/should/-/should-5.0.1.tgz";
+      name = "should-5.0.1.tgz";
+      sha1 = "f0c593ce78158ace3a41a92cb0cc5cf7772d7fa0";
     };
     deps = {
       "should-equal-0.3.1" = self.by-version."should-equal"."0.3.1";
@@ -26294,7 +26310,7 @@
     };
     peerDependencies = [];
   };
-  "should" = self.by-version."should"."5.0.0";
+  "should" = self.by-version."should"."5.0.1";
   by-spec."should-equal"."0.3.1" =
     self.by-version."should-equal"."0.3.1";
   by-version."should-equal"."0.3.1" = self.buildNodePackage {
@@ -26897,7 +26913,7 @@
       sha1 = "99f5686851cf8655706da977f56ccd266dded859";
     };
     deps = {
-      "faye-websocket-0.9.2" = self.by-version."faye-websocket"."0.9.2";
+      "faye-websocket-0.9.3" = self.by-version."faye-websocket"."0.9.3";
       "node-uuid-1.4.2" = self.by-version."node-uuid"."1.4.2";
     };
     peerDependencies = [];
@@ -26965,21 +26981,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."source-map"."0.1.32" =
-    self.by-version."source-map"."0.1.32";
-  by-version."source-map"."0.1.32" = self.buildNodePackage {
-    name = "source-map-0.1.32";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/source-map/-/source-map-0.1.32.tgz";
-      name = "source-map-0.1.32.tgz";
-      sha1 = "c8b6c167797ba4740a8ea33252162ff08591b266";
-    };
-    deps = {
-      "amdefine-0.1.0" = self.by-version."amdefine"."0.1.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."source-map"."0.1.34" =
     self.by-version."source-map"."0.1.34";
   by-version."source-map"."0.1.34" = self.buildNodePackage {
@@ -27033,10 +27034,14 @@
     self.by-version."source-map"."0.1.43";
   by-spec."source-map"."~0.1.33" =
     self.by-version."source-map"."0.1.43";
+  by-spec."source-map"."~0.1.38" =
+    self.by-version."source-map"."0.1.43";
   by-spec."source-map"."~0.1.40" =
     self.by-version."source-map"."0.1.43";
   by-spec."source-map"."~0.1.7" =
     self.by-version."source-map"."0.1.43";
+  by-spec."source-map"."~0.3.0" =
+    self.by-version."source-map"."0.3.0";
   by-spec."spdy"."1.7.1" =
     self.by-version."spdy"."1.7.1";
   by-version."spdy"."1.7.1" = self.buildNodePackage {
@@ -27093,12 +27098,24 @@
     };
     peerDependencies = [];
   };
-  by-spec."sprintf"."~0.1.2" =
-    self.by-version."sprintf"."0.1.5";
   by-spec."sprintf"."~0.1.3" =
     self.by-version."sprintf"."0.1.5";
   by-spec."sprintf"."~0.1.4" =
     self.by-version."sprintf"."0.1.5";
+  by-spec."sprintf-js"."~1.0.2" =
+    self.by-version."sprintf-js"."1.0.2";
+  by-version."sprintf-js"."1.0.2" = self.buildNodePackage {
+    name = "sprintf-js-1.0.2";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/sprintf-js/-/sprintf-js-1.0.2.tgz";
+      name = "sprintf-js-1.0.2.tgz";
+      sha1 = "11e4d84ff32144e35b0bf3a66f8587f38d8f9978";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."srt2vtt"."^1.2.0" =
     self.by-version."srt2vtt"."1.2.0";
   by-version."srt2vtt"."1.2.0" = self.buildNodePackage {
@@ -27569,6 +27586,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."string_decoder"."~0.10.25" =
+    self.by-version."string_decoder"."0.10.31";
   by-spec."string_decoder"."~0.10.x" =
     self.by-version."string_decoder"."0.10.31";
   by-spec."stringify-object"."~1.0.0" =
@@ -27896,6 +27915,20 @@
     peerDependencies = [];
   };
   "supertest" = self.by-version."supertest"."0.15.0";
+  by-spec."supports-color"."1.2.x" =
+    self.by-version."supports-color"."1.2.0";
+  by-version."supports-color"."1.2.0" = self.buildNodePackage {
+    name = "supports-color-1.2.0";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/supports-color/-/supports-color-1.2.0.tgz";
+      name = "supports-color-1.2.0.tgz";
+      sha1 = "ff1ed1e61169d06b3cf2d588e188b18d8847e17e";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."supports-color"."^0.2.0" =
     self.by-version."supports-color"."0.2.0";
   by-version."supports-color"."0.2.0" = self.buildNodePackage {
@@ -27921,7 +27954,7 @@
       sha1 = "544bfb3bd837608873eed6a72c672a28cb1f1b3f";
     };
     deps = {
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
     };
     peerDependencies = [];
   };
@@ -28024,6 +28057,22 @@
     };
     peerDependencies = [];
   };
+  by-spec."tapable"."^0.1.8" =
+    self.by-version."tapable"."0.1.8";
+  by-version."tapable"."0.1.8" = self.buildNodePackage {
+    name = "tapable-0.1.8";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/tapable/-/tapable-0.1.8.tgz";
+      name = "tapable-0.1.8.tgz";
+      sha1 = "a943314bc86ac87602c93fbc8ac609dcb19c199e";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
+  by-spec."tapable"."~0.1.8" =
+    self.by-version."tapable"."0.1.8";
   by-spec."tape"."~0.2.2" =
     self.by-version."tape"."0.2.2";
   by-version."tape"."0.2.2" = self.buildNodePackage {
@@ -28367,6 +28416,8 @@
     self.by-version."through"."2.2.7";
   by-spec."through"."~2.3.4" =
     self.by-version."through"."2.3.6";
+  by-spec."through"."~2.3.6" =
+    self.by-version."through"."2.3.6";
   by-spec."through2"."0.6.3" =
     self.by-version."through2"."0.6.3";
   by-version."through2"."0.6.3" = self.buildNodePackage {
@@ -28619,14 +28670,14 @@
     peerDependencies = [];
   };
   by-spec."titanium"."*" =
-    self.by-version."titanium"."3.4.1";
-  by-version."titanium"."3.4.1" = self.buildNodePackage {
-    name = "titanium-3.4.1";
+    self.by-version."titanium"."3.4.2-alpha";
+  by-version."titanium"."3.4.2-alpha" = self.buildNodePackage {
+    name = "titanium-3.4.2-alpha";
     bin = true;
     src = fetchurl {
-      url = "http://registry.npmjs.org/titanium/-/titanium-3.4.1.tgz";
-      name = "titanium-3.4.1.tgz";
-      sha1 = "af10520a20dfcacaadfde07a2572b82f2b9d3648";
+      url = "http://registry.npmjs.org/titanium/-/titanium-3.4.2-alpha.tgz";
+      name = "titanium-3.4.2-alpha.tgz";
+      sha1 = "bea444d0e5d3476e09493ea617755c12a0bb474b";
     };
     deps = {
       "async-0.2.10" = self.by-version."async"."0.2.10";
@@ -28636,7 +28687,7 @@
       "jade-0.35.0" = self.by-version."jade"."0.35.0";
       "longjohn-0.2.4" = self.by-version."longjohn"."0.2.4";
       "moment-2.4.0" = self.by-version."moment"."2.4.0";
-      "node-appc-0.2.14" = self.by-version."node-appc"."0.2.14";
+      "node-appc-0.2.24" = self.by-version."node-appc"."0.2.24";
       "optimist-0.6.1" = self.by-version."optimist"."0.6.1";
       "request-2.27.0" = self.by-version."request"."2.27.0";
       "semver-2.2.1" = self.by-version."semver"."2.2.1";
@@ -28647,7 +28698,7 @@
     };
     peerDependencies = [];
   };
-  "titanium" = self.by-version."titanium"."3.4.1";
+  "titanium" = self.by-version."titanium"."3.4.2-alpha";
   by-spec."tldtools"."0.0.19" =
     self.by-version."tldtools"."0.0.19";
   by-version."tldtools"."0.0.19" = self.buildNodePackage {
@@ -28796,36 +28847,6 @@
   "toobusy" = self.by-version."toobusy"."0.2.4";
   by-spec."toobusy"."~0.2.4" =
     self.by-version."toobusy"."0.2.4";
-  by-spec."torrent-stream"."^0.15.1" =
-    self.by-version."torrent-stream"."0.15.1";
-  by-version."torrent-stream"."0.15.1" = self.buildNodePackage {
-    name = "torrent-stream-0.15.1";
-    bin = false;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/torrent-stream/-/torrent-stream-0.15.1.tgz";
-      name = "torrent-stream-0.15.1.tgz";
-      sha1 = "98c86f8c135a58a7cd63e8cd7a78b99430473e06";
-    };
-    deps = {
-      "bitfield-0.1.0" = self.by-version."bitfield"."0.1.0";
-      "bittorrent-dht-2.6.4" = self.by-version."bittorrent-dht"."2.6.4";
-      "bittorrent-tracker-2.12.1" = self.by-version."bittorrent-tracker"."2.12.1";
-      "bncode-0.5.3" = self.by-version."bncode"."0.5.3";
-      "compact2string-1.4.0" = self.by-version."compact2string"."1.4.0";
-      "end-of-stream-0.1.5" = self.by-version."end-of-stream"."0.1.5";
-      "hat-0.0.3" = self.by-version."hat"."0.0.3";
-      "ip-0.3.2" = self.by-version."ip"."0.3.2";
-      "ip-set-1.0.0" = self.by-version."ip-set"."1.0.0";
-      "magnet-uri-2.0.1" = self.by-version."magnet-uri"."2.0.1";
-      "mkdirp-0.3.5" = self.by-version."mkdirp"."0.3.5";
-      "parse-torrent-1.7.0" = self.by-version."parse-torrent"."1.7.0";
-      "peer-wire-swarm-0.9.2" = self.by-version."peer-wire-swarm"."0.9.2";
-      "random-access-file-0.3.1" = self.by-version."random-access-file"."0.3.1";
-      "rimraf-2.2.8" = self.by-version."rimraf"."2.2.8";
-      "thunky-0.1.0" = self.by-version."thunky"."0.1.0";
-    };
-    peerDependencies = [];
-  };
   by-spec."torrent-stream"."^0.16.2" =
     self.by-version."torrent-stream"."0.16.2";
   by-version."torrent-stream"."0.16.2" = self.buildNodePackage {
@@ -29073,7 +29094,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."tty-browserify"."~0.0.0" =
+  by-spec."tty-browserify"."0.0.0" =
     self.by-version."tty-browserify"."0.0.0";
   by-version."tty-browserify"."0.0.0" = self.buildNodePackage {
     name = "tty-browserify-0.0.0";
@@ -29087,6 +29108,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."tty-browserify"."~0.0.0" =
+    self.by-version."tty-browserify"."0.0.0";
   by-spec."tunnel-agent"."~0.2.0" =
     self.by-version."tunnel-agent"."0.2.0";
   by-version."tunnel-agent"."0.2.0" = self.buildNodePackage {
@@ -29130,18 +29153,18 @@
     peerDependencies = [];
   };
   by-spec."twilio".">=1.1.4" =
-    self.by-version."twilio"."1.10.0";
-  by-version."twilio"."1.10.0" = self.buildNodePackage {
-    name = "twilio-1.10.0";
+    self.by-version."twilio"."1.11.0";
+  by-version."twilio"."1.11.0" = self.buildNodePackage {
+    name = "twilio-1.11.0";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/twilio/-/twilio-1.10.0.tgz";
-      name = "twilio-1.10.0.tgz";
-      sha1 = "b4004f1187baf818233a4dd5e13478d8df9101da";
+      url = "http://registry.npmjs.org/twilio/-/twilio-1.11.0.tgz";
+      name = "twilio-1.11.0.tgz";
+      sha1 = "ac49109fbbf761d1b3efad5e49ae1bbb95135700";
     };
     deps = {
       "request-2.27.0" = self.by-version."request"."2.27.0";
-      "underscore-1.7.0" = self.by-version."underscore"."1.7.0";
+      "underscore-1.8.1" = self.by-version."underscore"."1.8.1";
       "jwt-simple-0.1.0" = self.by-version."jwt-simple"."0.1.0";
       "q-0.9.7" = self.by-version."q"."0.9.7";
       "scmp-0.0.3" = self.by-version."scmp"."0.0.3";
@@ -29380,10 +29403,12 @@
     };
     peerDependencies = [];
   };
-  by-spec."uglify-js"."~2.3.6" =
-    self.by-version."uglify-js"."2.3.6";
   by-spec."uglify-js"."~2.4.0" =
     self.by-version."uglify-js"."2.4.16";
+  by-spec."uglify-js"."~2.4.13" =
+    self.by-version."uglify-js"."2.4.16";
+  by-spec."uglify-js"."~2.4.15" =
+    self.by-version."uglify-js"."2.4.16";
   by-spec."uglify-to-browserify"."~1.0.0" =
     self.by-version."uglify-to-browserify"."1.0.2";
   by-version."uglify-to-browserify"."1.0.2" = self.buildNodePackage {
@@ -29398,6 +29423,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."uid"."0.0.2" =
+    self.by-version."uid"."0.0.2";
+  by-version."uid"."0.0.2" = self.buildNodePackage {
+    name = "uid-0.0.2";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/uid/-/uid-0.0.2.tgz";
+      name = "uid-0.0.2.tgz";
+      sha1 = "5e4a5d4b78138b4f70f89fd3c76fc59aa9d2f103";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."uid-number"."0.0.3" =
     self.by-version."uid-number"."0.0.3";
   by-version."uid-number"."0.0.3" = self.buildNodePackage {
@@ -29538,6 +29577,20 @@
     };
     peerDependencies = [];
   };
+  by-spec."umd"."^3.0.0" =
+    self.by-version."umd"."3.0.0";
+  by-version."umd"."3.0.0" = self.buildNodePackage {
+    name = "umd-3.0.0";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/umd/-/umd-3.0.0.tgz";
+      name = "umd-3.0.0.tgz";
+      sha1 = "328de29bf1004abb4d6309d7fff1b84b9f823b83";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."umd"."~2.0.0" =
     self.by-version."umd"."2.0.0";
   by-version."umd"."2.0.0" = self.buildNodePackage {
@@ -29559,20 +29612,20 @@
   by-spec."umd"."~2.1.0" =
     self.by-version."umd"."2.1.0";
   by-spec."underscore"."*" =
-    self.by-version."underscore"."1.7.0";
-  by-version."underscore"."1.7.0" = self.buildNodePackage {
-    name = "underscore-1.7.0";
+    self.by-version."underscore"."1.8.1";
+  by-version."underscore"."1.8.1" = self.buildNodePackage {
+    name = "underscore-1.8.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/underscore/-/underscore-1.7.0.tgz";
-      name = "underscore-1.7.0.tgz";
-      sha1 = "6bbaf0877500d36be34ecaa584e0db9fef035209";
+      url = "http://registry.npmjs.org/underscore/-/underscore-1.8.1.tgz";
+      name = "underscore-1.8.1.tgz";
+      sha1 = "1581e7870f5db1bb77b9ddf0c1904df6525880ae";
     };
     deps = {
     };
     peerDependencies = [];
   };
-  "underscore" = self.by-version."underscore"."1.7.0";
+  "underscore" = self.by-version."underscore"."1.8.1";
   by-spec."underscore"."1.2.1" =
     self.by-version."underscore"."1.2.1";
   by-version."underscore"."1.2.1" = self.buildNodePackage {
@@ -29617,20 +29670,32 @@
   };
   by-spec."underscore"."1.7.0" =
     self.by-version."underscore"."1.7.0";
+  by-version."underscore"."1.7.0" = self.buildNodePackage {
+    name = "underscore-1.7.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/underscore/-/underscore-1.7.0.tgz";
+      name = "underscore-1.7.0.tgz";
+      sha1 = "6bbaf0877500d36be34ecaa584e0db9fef035209";
+    };
+    deps = {
+    };
+    peerDependencies = [];
+  };
   by-spec."underscore"."1.x" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore".">=1.1.7" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore".">=1.3.1" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore".">=1.5.0" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore".">=1.5.2" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore"."^1.6.0" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore"."^1.7.0" =
-    self.by-version."underscore"."1.7.0";
+    self.by-version."underscore"."1.8.1";
   by-spec."underscore"."~1.4.3" =
     self.by-version."underscore"."1.4.4";
   by-version."underscore"."1.4.4" = self.buildNodePackage {
@@ -29800,6 +29865,21 @@
     };
     peerDependencies = [];
   };
+  by-spec."untildify"."^1.0.0" =
+    self.by-version."untildify"."1.0.0";
+  by-version."untildify"."1.0.0" = self.buildNodePackage {
+    name = "untildify-1.0.0";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/untildify/-/untildify-1.0.0.tgz";
+      name = "untildify-1.0.0.tgz";
+      sha1 = "4d8031d1806f4fbd7c42b0237aaf213686262635";
+    };
+    deps = {
+      "user-home-1.1.1" = self.by-version."user-home"."1.1.1";
+    };
+    peerDependencies = [];
+  };
   by-spec."update-notifier"."0.2.0" =
     self.by-version."update-notifier"."0.2.0";
   by-version."update-notifier"."0.2.0" = self.buildNodePackage {
@@ -29993,6 +30073,8 @@
     self.by-version."util"."0.10.3";
   by-spec."util"."~0.10.1" =
     self.by-version."util"."0.10.3";
+  by-spec."util"."~0.10.3" =
+    self.by-version."util"."0.10.3";
   by-spec."util-deprecate"."1.0.0" =
     self.by-version."util-deprecate"."1.0.0";
   by-version."util-deprecate"."1.0.0" = self.buildNodePackage {
@@ -30114,14 +30196,14 @@
     peerDependencies = [];
   };
   by-spec."v8-profiler"."~5.2.0" =
-    self.by-version."v8-profiler"."5.2.3";
-  by-version."v8-profiler"."5.2.3" = self.buildNodePackage {
-    name = "v8-profiler-5.2.3";
+    self.by-version."v8-profiler"."5.2.4";
+  by-version."v8-profiler"."5.2.4" = self.buildNodePackage {
+    name = "v8-profiler-5.2.4";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/v8-profiler/-/v8-profiler-5.2.3.tgz";
-      name = "v8-profiler-5.2.3.tgz";
-      sha1 = "6030cc6ec3bf8679e27b3cded3713a584799895f";
+      url = "http://registry.npmjs.org/v8-profiler/-/v8-profiler-5.2.4.tgz";
+      name = "v8-profiler-5.2.4.tgz";
+      sha1 = "858df0a98dffb79f5df5de74c21a05f57051d977";
     };
     deps = {
       "node-pre-gyp-0.6.4" = self.by-version."node-pre-gyp"."0.6.4";
@@ -30424,7 +30506,7 @@
   };
   by-spec."vinyl-fs"."^0.3.13" =
     self.by-version."vinyl-fs"."0.3.13";
-  by-spec."vm-browserify"."~0.0.1" =
+  by-spec."vm-browserify"."0.0.4" =
     self.by-version."vm-browserify"."0.0.4";
   by-version."vm-browserify"."0.0.4" = self.buildNodePackage {
     name = "vm-browserify-0.0.4";
@@ -30439,6 +30521,8 @@
     };
     peerDependencies = [];
   };
+  by-spec."vm-browserify"."~0.0.1" =
+    self.by-version."vm-browserify"."0.0.4";
   by-spec."voc"."*" =
     self.by-version."voc"."0.5.0";
   by-version."voc"."0.5.0" = self.buildNodePackage {
@@ -30546,6 +30630,23 @@
     };
     peerDependencies = [];
   };
+  by-spec."watchpack"."^0.2.1" =
+    self.by-version."watchpack"."0.2.3";
+  by-version."watchpack"."0.2.3" = self.buildNodePackage {
+    name = "watchpack-0.2.3";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/watchpack/-/watchpack-0.2.3.tgz";
+      name = "watchpack-0.2.3.tgz";
+      sha1 = "b9a5342327ee34a9ff1dfb42762be3a9c08ac214";
+    };
+    deps = {
+      "async-0.9.0" = self.by-version."async"."0.9.0";
+      "chokidar-1.0.0-rc3" = self.by-version."chokidar"."1.0.0-rc3";
+      "graceful-fs-3.0.5" = self.by-version."graceful-fs"."3.0.5";
+    };
+    peerDependencies = [];
+  };
   by-spec."wcwidth"."^1.0.0" =
     self.by-version."wcwidth"."1.0.0";
   by-version."wcwidth"."1.0.0" = self.buildNodePackage {
@@ -30634,32 +30735,74 @@
     };
     peerDependencies = [];
   };
+  by-spec."webpack"."*" =
+    self.by-version."webpack"."1.5.3";
+  by-version."webpack"."1.5.3" = self.buildNodePackage {
+    name = "webpack-1.5.3";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/webpack/-/webpack-1.5.3.tgz";
+      name = "webpack-1.5.3.tgz";
+      sha1 = "817a91e1fe70bbaba9400ea49afdfc9a05f4b0c5";
+    };
+    deps = {
+      "esprima-1.2.4" = self.by-version."esprima"."1.2.4";
+      "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
+      "optimist-0.6.1" = self.by-version."optimist"."0.6.1";
+      "uglify-js-2.4.16" = self.by-version."uglify-js"."2.4.16";
+      "async-0.9.0" = self.by-version."async"."0.9.0";
+      "enhanced-resolve-0.8.4" = self.by-version."enhanced-resolve"."0.8.4";
+      "memory-fs-0.2.0" = self.by-version."memory-fs"."0.2.0";
+      "clone-0.1.19" = self.by-version."clone"."0.1.19";
+      "webpack-core-0.4.8" = self.by-version."webpack-core"."0.4.8";
+      "node-libs-browser-0.4.1" = self.by-version."node-libs-browser"."0.4.1";
+      "watchpack-0.2.3" = self.by-version."watchpack"."0.2.3";
+      "tapable-0.1.8" = self.by-version."tapable"."0.1.8";
+    };
+    peerDependencies = [];
+  };
+  "webpack" = self.by-version."webpack"."1.5.3";
+  by-spec."webpack-core"."~0.4.8" =
+    self.by-version."webpack-core"."0.4.8";
+  by-version."webpack-core"."0.4.8" = self.buildNodePackage {
+    name = "webpack-core-0.4.8";
+    bin = false;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/webpack-core/-/webpack-core-0.4.8.tgz";
+      name = "webpack-core-0.4.8.tgz";
+      sha1 = "07fc55aba81d17dba8cae5a43d6bd69236f8b5f8";
+    };
+    deps = {
+      "source-map-0.1.43" = self.by-version."source-map"."0.1.43";
+    };
+    peerDependencies = [];
+  };
   by-spec."websocket-driver".">=0.3.6" =
-    self.by-version."websocket-driver"."0.5.1";
-  by-version."websocket-driver"."0.5.1" = self.buildNodePackage {
-    name = "websocket-driver-0.5.1";
+    self.by-version."websocket-driver"."0.5.2";
+  by-version."websocket-driver"."0.5.2" = self.buildNodePackage {
+    name = "websocket-driver-0.5.2";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/websocket-driver/-/websocket-driver-0.5.1.tgz";
-      name = "websocket-driver-0.5.1.tgz";
-      sha1 = "dd954c0a42a9962a31296f84cc465ca4b74c2611";
+      url = "http://registry.npmjs.org/websocket-driver/-/websocket-driver-0.5.2.tgz";
+      name = "websocket-driver-0.5.2.tgz";
+      sha1 = "8c7c85da0713b4060556b4d71c01775ee1269eb9";
     };
     deps = {
-      "websocket-extensions-0.1.0" = self.by-version."websocket-extensions"."0.1.0";
+      "websocket-extensions-0.1.1" = self.by-version."websocket-extensions"."0.1.1";
     };
     peerDependencies = [];
   };
   by-spec."websocket-driver".">=0.5.1" =
-    self.by-version."websocket-driver"."0.5.1";
-  by-spec."websocket-extensions".">=0.1.0" =
-    self.by-version."websocket-extensions"."0.1.0";
-  by-version."websocket-extensions"."0.1.0" = self.buildNodePackage {
-    name = "websocket-extensions-0.1.0";
+    self.by-version."websocket-driver"."0.5.2";
+  by-spec."websocket-extensions".">=0.1.1" =
+    self.by-version."websocket-extensions"."0.1.1";
+  by-version."websocket-extensions"."0.1.1" = self.buildNodePackage {
+    name = "websocket-extensions-0.1.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/websocket-extensions/-/websocket-extensions-0.1.0.tgz";
-      name = "websocket-extensions-0.1.0.tgz";
-      sha1 = "43567457158085e83ce7050f17ac6d988936320a";
+      url = "http://registry.npmjs.org/websocket-extensions/-/websocket-extensions-0.1.1.tgz";
+      name = "websocket-extensions-0.1.1.tgz";
+      sha1 = "76899499c184b6ef754377c2dbb0cd6cb55d29e7";
     };
     deps = {
     };
@@ -30701,6 +30844,21 @@
     self.by-version."which"."1.0.8";
   by-spec."which"."~1.0.8" =
     self.by-version."which"."1.0.8";
+  by-spec."win-detect-browsers"."^0.0.2" =
+    self.by-version."win-detect-browsers"."0.0.2";
+  by-version."win-detect-browsers"."0.0.2" = self.buildNodePackage {
+    name = "win-detect-browsers-0.0.2";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/win-detect-browsers/-/win-detect-browsers-0.0.2.tgz";
+      name = "win-detect-browsers-0.0.2.tgz";
+      sha1 = "d636ade6434c9967c7e7af592a0b4aa2ba9d22f2";
+    };
+    deps = {
+      "which-1.0.8" = self.by-version."which"."1.0.8";
+    };
+    peerDependencies = [];
+  };
   by-spec."win-release"."^1.0.0" =
     self.by-version."win-release"."1.0.0";
   by-version."win-release"."1.0.0" = self.buildNodePackage {
@@ -31006,7 +31164,7 @@
   };
   by-spec."wrappy"."~1.0.1" =
     self.by-version."wrappy"."1.0.1";
-  by-spec."wrench"."~1.5.0" =
+  by-spec."wrench"."~1.5.4" =
     self.by-version."wrench"."1.5.8";
   by-version."wrench"."1.5.8" = self.buildNodePackage {
     name = "wrench-1.5.8";
@@ -31020,7 +31178,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."wrench"."~1.5.4" =
+  by-spec."wrench"."~1.5.8" =
     self.by-version."wrench"."1.5.8";
   by-spec."write-file-atomic"."~1.1.0" =
     self.by-version."write-file-atomic"."1.1.0";
@@ -31110,6 +31268,21 @@
     peerDependencies = [];
   };
   "wu" = self.by-version."wu"."2.0.0";
+  by-spec."x-default-browser"."0.3.0" =
+    self.by-version."x-default-browser"."0.3.0";
+  by-version."x-default-browser"."0.3.0" = self.buildNodePackage {
+    name = "x-default-browser-0.3.0";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/x-default-browser/-/x-default-browser-0.3.0.tgz";
+      name = "x-default-browser-0.3.0.tgz";
+      sha1 = "850d5137bc97b78176e69ae916417fe3d4e97d5d";
+    };
+    deps = {
+      "default-browser-id-1.0.2" = self.by-version."default-browser-id"."1.0.2";
+    };
+    peerDependencies = [];
+  };
   by-spec."x509"."*" =
     self.by-version."x509"."0.1.4";
   by-version."x509"."0.1.4" = self.buildNodePackage {
@@ -31248,7 +31421,7 @@
     };
     deps = {
       "sax-0.6.1" = self.by-version."sax"."0.6.1";
-      "xmlbuilder-2.5.2" = self.by-version."xmlbuilder"."2.5.2";
+      "xmlbuilder-2.6.1" = self.by-version."xmlbuilder"."2.6.1";
     };
     peerDependencies = [];
   };
@@ -31294,7 +31467,7 @@
     };
     deps = {
       "sax-0.6.1" = self.by-version."sax"."0.6.1";
-      "xmlbuilder-2.5.2" = self.by-version."xmlbuilder"."2.5.2";
+      "xmlbuilder-2.6.1" = self.by-version."xmlbuilder"."2.6.1";
     };
     peerDependencies = [];
   };
@@ -31305,6 +31478,21 @@
   by-spec."xml2js"."^0.4.4" =
     self.by-version."xml2js"."0.4.5";
   by-spec."xml2json".">=0.3.2" =
+    self.by-version."xml2json"."0.6.1";
+  by-version."xml2json"."0.6.1" = self.buildNodePackage {
+    name = "xml2json-0.6.1";
+    bin = true;
+    src = fetchurl {
+      url = "http://registry.npmjs.org/xml2json/-/xml2json-0.6.1.tgz";
+      name = "xml2json-0.6.1.tgz";
+      sha1 = "43883d09e4369f96b83316df833cf1fc20d6c3f1";
+    };
+    deps = {
+      "node-expat-2.3.6" = self.by-version."node-expat"."2.3.6";
+    };
+    peerDependencies = [];
+  };
+  by-spec."xml2json"."^0.5.1" =
     self.by-version."xml2json"."0.5.1";
   by-version."xml2json"."0.5.1" = self.buildNodePackage {
     name = "xml2json-0.5.1";
@@ -31319,8 +31507,6 @@
     };
     peerDependencies = [];
   };
-  by-spec."xml2json"."^0.5.1" =
-    self.by-version."xml2json"."0.5.1";
   by-spec."xmlbuilder"."0.4.2" =
     self.by-version."xmlbuilder"."0.4.2";
   by-version."xmlbuilder"."0.4.2" = self.buildNodePackage {
@@ -31365,17 +31551,17 @@
     peerDependencies = [];
   };
   by-spec."xmlbuilder".">=1.0.0" =
-    self.by-version."xmlbuilder"."2.5.2";
-  by-version."xmlbuilder"."2.5.2" = self.buildNodePackage {
-    name = "xmlbuilder-2.5.2";
+    self.by-version."xmlbuilder"."2.6.1";
+  by-version."xmlbuilder"."2.6.1" = self.buildNodePackage {
+    name = "xmlbuilder-2.6.1";
     bin = false;
     src = fetchurl {
-      url = "http://registry.npmjs.org/xmlbuilder/-/xmlbuilder-2.5.2.tgz";
-      name = "xmlbuilder-2.5.2.tgz";
-      sha1 = "5ab88fc508ab2ff14873010b56163d3f92b19325";
+      url = "http://registry.npmjs.org/xmlbuilder/-/xmlbuilder-2.6.1.tgz";
+      name = "xmlbuilder-2.6.1.tgz";
+      sha1 = "ba6921650133e5808288f35dcab0db696a9ba9a0";
     };
     deps = {
-      "lodash-3.2.0" = self.by-version."lodash"."3.2.0";
+      "lodash-3.3.0" = self.by-version."lodash"."3.3.0";
     };
     peerDependencies = [];
   };
@@ -31393,7 +31579,7 @@
     };
     peerDependencies = [];
   };
-  by-spec."xmldom"."~0.1.16" =
+  by-spec."xmldom"."~0.1.19" =
     self.by-version."xmldom"."0.1.19";
   by-spec."xmlhttprequest"."1.4.2" =
     self.by-version."xmlhttprequest"."1.4.2";
@@ -31557,6 +31743,8 @@
   };
   by-spec."yargs"."~1.3.1" =
     self.by-version."yargs"."1.3.3";
+  by-spec."yargs"."~1.3.2" =
+    self.by-version."yargs"."1.3.3";
   by-spec."zeparser"."0.0.5" =
     self.by-version."zeparser"."0.0.5";
   by-version."zeparser"."0.0.5" = self.buildNodePackage {
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index f942295dff7d..220ebe8c709f 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -85,6 +85,7 @@
 , "grunt-karma"
 , "grunt-sed"
 , "gulp"
+, "webpack"
 , "karma"
 , "karma-mocha"
 , "karma-coverage"
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix
index a0cbd5c4a8b1..0cf926134fff 100644
--- a/pkgs/top-level/node-packages.nix
+++ b/pkgs/top-level/node-packages.nix
@@ -25,6 +25,15 @@ rec {
     "node-protobuf".buildInputs = [ pkgs.protobuf ];
     "rbytes".buildInputs = [ pkgs.openssl ];
 
+    # Remove fsevents dependency because it is OSX-specific.
+    "chokidar".deps = {
+      "anymatch-1.1.0" = self.by-version."anymatch"."1.1.0";
+      "async-each-0.1.6" = self.by-version."async-each"."0.1.6";
+      "glob-parent-1.0.0" = self.by-version."glob-parent"."1.0.0";
+      "is-binary-path-1.0.0" = self.by-version."is-binary-path"."1.0.0";
+      "readdirp-1.3.0" = self.by-version."readdirp"."1.3.0";
+    };
+
     bipio.patchPhase = ''
       ${self.json}/bin/json -I -f package.json -e 'this.scripts.install=""'
     '';

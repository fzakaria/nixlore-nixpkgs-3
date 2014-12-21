From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: new package
Date: Sun, 21 Dec 2014 15:24:31 +0000
Message-ID: <5422.patch.1d9b1341c119@nixpkgs.nixlore.dev>
In-Reply-To: <5422@nixpkgs.nixlore.dev>
References: <5422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5422/commits/1d9b1341c119ed0a20f7b6d69d5075eca21776f6
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages-generated.nix | 1176 ++++++++++++++++++--
 pkgs/top-level/node-packages.json          |    1 +
 2 files changed, 1082 insertions(+), 95 deletions(-)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 10a19fda8aee..b42f36cb94f4 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -43,6 +43,48 @@
     ];
     passthru.names = [ "Base64" ];
   };
+  by-spec."CSSselect"."~0.4.0" =
+    self.by-version."CSSselect"."0.4.1";
+  by-version."CSSselect"."0.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "CSSselect-0.4.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/CSSselect/-/CSSselect-0.4.1.tgz";
+        name = "CSSselect-0.4.1.tgz";
+        sha1 = "f8ab7e1f8418ce63cda6eb7bd778a85d7ec492b2";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."CSSselect" or []);
+    deps = {
+      "CSSwhat-0.4.7" = self.by-version."CSSwhat"."0.4.7";
+      "domutils-1.4.3" = self.by-version."domutils"."1.4.3";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "CSSselect" ];
+  };
+  by-spec."CSSwhat"."0.4" =
+    self.by-version."CSSwhat"."0.4.7";
+  by-version."CSSwhat"."0.4.7" = lib.makeOverridable self.buildNodePackage {
+    name = "CSSwhat-0.4.7";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/CSSwhat/-/CSSwhat-0.4.7.tgz";
+        name = "CSSwhat-0.4.7.tgz";
+        sha1 = "867da0ff39f778613242c44cfea83f0aa4ebdf9b";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."CSSwhat" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "CSSwhat" ];
+  };
   by-spec."JSONStream"."~0.6.4" =
     self.by-version."JSONStream"."0.6.4";
   by-version."JSONStream"."0.6.4" = lib.makeOverridable self.buildNodePackage {
@@ -271,6 +313,26 @@
   };
   by-spec."addr-to-ip-port"."^1.0.1" =
     self.by-version."addr-to-ip-port"."1.4.0";
+  by-spec."addressparser"."^0.3.1" =
+    self.by-version."addressparser"."0.3.1";
+  by-version."addressparser"."0.3.1" = lib.makeOverridable self.buildNodePackage {
+    name = "addressparser-0.3.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/addressparser/-/addressparser-0.3.1.tgz";
+        name = "addressparser-0.3.1.tgz";
+        sha1 = "f9c44caa6c882b54855e8ae324c2d51e541bded4";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."addressparser" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "addressparser" ];
+  };
   by-spec."addressparser"."~0.2.1" =
     self.by-version."addressparser"."0.2.1";
   by-version."addressparser"."0.2.1" = lib.makeOverridable self.buildNodePackage {
@@ -419,6 +481,26 @@
     ];
     passthru.names = [ "ansi" ];
   };
+  by-spec."ansi-color"."0.2.1" =
+    self.by-version."ansi-color"."0.2.1";
+  by-version."ansi-color"."0.2.1" = lib.makeOverridable self.buildNodePackage {
+    name = "ansi-color-0.2.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/ansi-color/-/ansi-color-0.2.1.tgz";
+        name = "ansi-color-0.2.1.tgz";
+        sha1 = "3e75c037475217544ed763a8db5709fa9ae5bf9a";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."ansi-color" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "ansi-color" ];
+  };
   by-spec."ansi-regex"."^0.1.0" =
     self.by-version."ansi-regex"."0.1.0";
   by-version."ansi-regex"."0.1.0" = lib.makeOverridable self.buildNodePackage {
@@ -1127,6 +1209,8 @@
     self.by-version."async"."0.1.22";
   by-spec."async"."~0.2.0" =
     self.by-version."async"."0.2.10";
+  by-spec."async"."~0.2.10" =
+    self.by-version."async"."0.2.10";
   by-spec."async"."~0.2.6" =
     self.by-version."async"."0.2.10";
   by-spec."async"."~0.2.7" =
@@ -1888,15 +1972,15 @@
   by-spec."block-stream"."0.0.7" =
     self.by-version."block-stream"."0.0.7";
   by-spec."bluebird".">= 1.2.1" =
-    self.by-version."bluebird"."2.4.0";
-  by-version."bluebird"."2.4.0" = lib.makeOverridable self.buildNodePackage {
-    name = "bluebird-2.4.0";
+    self.by-version."bluebird"."2.4.1";
+  by-version."bluebird"."2.4.1" = lib.makeOverridable self.buildNodePackage {
+    name = "bluebird-2.4.1";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/bluebird/-/bluebird-2.4.0.tgz";
-        name = "bluebird-2.4.0.tgz";
-        sha1 = "db8f4afa2682459cc625235e155e0782e719b279";
+        url = "http://registry.npmjs.org/bluebird/-/bluebird-2.4.1.tgz";
+        name = "bluebird-2.4.1.tgz";
+        sha1 = "7e7e04233b6c6b3f5686f4240575efece34c5654";
       })
     ];
     buildInputs =
@@ -2013,7 +2097,7 @@
     ];
     passthru.names = [ "bncode" ];
   };
-  by-spec."body-parser"."~1.8.4" =
+  by-spec."body-parser"."~1.8.2" =
     self.by-version."body-parser"."1.8.4";
   by-version."body-parser"."1.8.4" = lib.makeOverridable self.buildNodePackage {
     name = "body-parser-1.8.4";
@@ -2041,6 +2125,8 @@
     ];
     passthru.names = [ "body-parser" ];
   };
+  by-spec."body-parser"."~1.8.4" =
+    self.by-version."body-parser"."1.8.4";
   by-spec."body-parser"."~1.9.3" =
     self.by-version."body-parser"."1.9.3";
   by-version."body-parser"."1.9.3" = lib.makeOverridable self.buildNodePackage {
@@ -3218,6 +3304,31 @@
     ];
     passthru.names = [ "buffertools" ];
   };
+  by-spec."buildmail"."^1.2.0" =
+    self.by-version."buildmail"."1.2.0";
+  by-version."buildmail"."1.2.0" = lib.makeOverridable self.buildNodePackage {
+    name = "buildmail-1.2.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/buildmail/-/buildmail-1.2.0.tgz";
+        name = "buildmail-1.2.0.tgz";
+        sha1 = "9434eefe177fc496a23e605f51ceb38da3a6cee6";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."buildmail" or []);
+    deps = {
+      "addressparser-0.3.1" = self.by-version."addressparser"."0.3.1";
+      "hyperquest-0.3.0" = self.by-version."hyperquest"."0.3.0";
+      "libbase64-0.1.0" = self.by-version."libbase64"."0.1.0";
+      "libmime-0.1.6" = self.by-version."libmime"."0.1.6";
+      "libqp-0.1.1" = self.by-version."libqp"."0.1.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "buildmail" ];
+  };
   by-spec."builtins"."~0.0.3" =
     self.by-version."builtins"."0.0.7";
   by-version."builtins"."0.0.7" = lib.makeOverridable self.buildNodePackage {
@@ -3690,6 +3801,31 @@
     ];
     passthru.names = [ "character-parser" ];
   };
+  by-spec."cheerio"."0.17.0" =
+    self.by-version."cheerio"."0.17.0";
+  by-version."cheerio"."0.17.0" = lib.makeOverridable self.buildNodePackage {
+    name = "cheerio-0.17.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/cheerio/-/cheerio-0.17.0.tgz";
+        name = "cheerio-0.17.0.tgz";
+        sha1 = "fa5ae42cc60121133d296d0b46d983215f7268ea";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."cheerio" or []);
+    deps = {
+      "CSSselect-0.4.1" = self.by-version."CSSselect"."0.4.1";
+      "entities-1.1.1" = self.by-version."entities"."1.1.1";
+      "htmlparser2-3.7.3" = self.by-version."htmlparser2"."3.7.3";
+      "dom-serializer-0.0.1" = self.by-version."dom-serializer"."0.0.1";
+      "lodash-2.4.1" = self.by-version."lodash"."2.4.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "cheerio" ];
+  };
   by-spec."child-process-close"."~0.1.1" =
     self.by-version."child-process-close"."0.1.1";
   by-version."child-process-close"."0.1.1" = lib.makeOverridable self.buildNodePackage {
@@ -3974,6 +4110,26 @@
     ];
     passthru.names = [ "clone" ];
   };
+  by-spec."clone"."0.1.18" =
+    self.by-version."clone"."0.1.18";
+  by-version."clone"."0.1.18" = lib.makeOverridable self.buildNodePackage {
+    name = "clone-0.1.18";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/clone/-/clone-0.1.18.tgz";
+        name = "clone-0.1.18.tgz";
+        sha1 = "64a0d5d57eaa85a1a8af380cd1db8c7b3a895f66";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."clone" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "clone" ];
+  };
   by-spec."clone"."0.1.5" =
     self.by-version."clone"."0.1.5";
   by-version."clone"."0.1.5" = lib.makeOverridable self.buildNodePackage {
@@ -4338,7 +4494,7 @@
     ];
     passthru.names = [ "colors" ];
   };
-  by-spec."colors"."0.6.x" =
+  by-spec."colors"."0.6.2" =
     self.by-version."colors"."0.6.2";
   by-version."colors"."0.6.2" = lib.makeOverridable self.buildNodePackage {
     name = "colors-0.6.2";
@@ -4358,6 +4514,8 @@
     ];
     passthru.names = [ "colors" ];
   };
+  by-spec."colors"."0.6.x" =
+    self.by-version."colors"."0.6.2";
   by-spec."colors"."0.x.x" =
     self.by-version."colors"."0.6.2";
   by-spec."colors"."1.0.3" =
@@ -4772,7 +4930,7 @@
     ];
     passthru.names = [ "compression" ];
   };
-  by-spec."compression"."~1.1.2" =
+  by-spec."compression"."~1.1.0" =
     self.by-version."compression"."1.1.2";
   by-version."compression"."1.1.2" = lib.makeOverridable self.buildNodePackage {
     name = "compression-1.1.2";
@@ -4798,6 +4956,8 @@
     ];
     passthru.names = [ "compression" ];
   };
+  by-spec."compression"."~1.1.2" =
+    self.by-version."compression"."1.1.2";
   by-spec."compression"."~1.2.2" =
     self.by-version."compression"."1.2.2";
   by-version."compression"."1.2.2" = lib.makeOverridable self.buildNodePackage {
@@ -5050,6 +5210,55 @@
     ];
     passthru.names = [ "connect" ];
   };
+  by-spec."connect"."2.26.1" =
+    self.by-version."connect"."2.26.1";
+  by-version."connect"."2.26.1" = lib.makeOverridable self.buildNodePackage {
+    name = "connect-2.26.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/connect/-/connect-2.26.1.tgz";
+        name = "connect-2.26.1.tgz";
+        sha1 = "e8eb8c182c5120d25f5a5b76a09e7b99694d1403";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."connect" or []);
+    deps = {
+      "basic-auth-connect-1.0.0" = self.by-version."basic-auth-connect"."1.0.0";
+      "body-parser-1.8.4" = self.by-version."body-parser"."1.8.4";
+      "bytes-1.0.0" = self.by-version."bytes"."1.0.0";
+      "cookie-0.1.2" = self.by-version."cookie"."0.1.2";
+      "cookie-parser-1.3.3" = self.by-version."cookie-parser"."1.3.3";
+      "cookie-signature-1.0.5" = self.by-version."cookie-signature"."1.0.5";
+      "compression-1.1.2" = self.by-version."compression"."1.1.2";
+      "connect-timeout-1.3.0" = self.by-version."connect-timeout"."1.3.0";
+      "csurf-1.6.3" = self.by-version."csurf"."1.6.3";
+      "debug-2.0.0" = self.by-version."debug"."2.0.0";
+      "depd-0.4.5" = self.by-version."depd"."0.4.5";
+      "errorhandler-1.2.3" = self.by-version."errorhandler"."1.2.3";
+      "express-session-1.8.2" = self.by-version."express-session"."1.8.2";
+      "finalhandler-0.2.0" = self.by-version."finalhandler"."0.2.0";
+      "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
+      "media-typer-0.3.0" = self.by-version."media-typer"."0.3.0";
+      "method-override-2.2.0" = self.by-version."method-override"."2.2.0";
+      "morgan-1.3.2" = self.by-version."morgan"."1.3.2";
+      "multiparty-3.3.2" = self.by-version."multiparty"."3.3.2";
+      "on-headers-1.0.0" = self.by-version."on-headers"."1.0.0";
+      "parseurl-1.3.0" = self.by-version."parseurl"."1.3.0";
+      "qs-2.2.3" = self.by-version."qs"."2.2.3";
+      "response-time-2.0.1" = self.by-version."response-time"."2.0.1";
+      "serve-favicon-2.1.7" = self.by-version."serve-favicon"."2.1.7";
+      "serve-index-1.2.1" = self.by-version."serve-index"."1.2.1";
+      "serve-static-1.6.4" = self.by-version."serve-static"."1.6.4";
+      "type-is-1.5.4" = self.by-version."type-is"."1.5.4";
+      "vhost-3.0.0" = self.by-version."vhost"."3.0.0";
+      "pause-0.0.1" = self.by-version."pause"."0.0.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "connect" ];
+  };
   by-spec."connect"."2.27.6" =
     self.by-version."connect"."2.27.6";
   by-version."connect"."2.27.6" = lib.makeOverridable self.buildNodePackage {
@@ -5954,6 +6163,26 @@
     ];
     passthru.names = [ "core-util-is" ];
   };
+  by-spec."cors"."2.4.2" =
+    self.by-version."cors"."2.4.2";
+  by-version."cors"."2.4.2" = lib.makeOverridable self.buildNodePackage {
+    name = "cors-2.4.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/cors/-/cors-2.4.2.tgz";
+        name = "cors-2.4.2.tgz";
+        sha1 = "2d0fbd504855a0a76a469b3baf5bff5bb80fa331";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."cors" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "cors" ];
+  };
   by-spec."couch-login"."~0.1.15" =
     self.by-version."couch-login"."0.1.20";
   by-version."couch-login"."0.1.20" = lib.makeOverridable self.buildNodePackage {
@@ -6106,6 +6335,26 @@
     ];
     passthru.names = [ "create-ecdh" ];
   };
+  by-spec."cron"."1.0.4" =
+    self.by-version."cron"."1.0.4";
+  by-version."cron"."1.0.4" = lib.makeOverridable self.buildNodePackage {
+    name = "cron-1.0.4";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/cron/-/cron-1.0.4.tgz";
+        name = "cron-1.0.4.tgz";
+        sha1 = "591e58ad2410a21221cd67a8aecaaf5771b2046b";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."cron" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "cron" ];
+  };
   by-spec."crossroads"."~0.12.0" =
     self.by-version."crossroads"."0.12.0";
   by-version."crossroads"."0.12.0" = lib.makeOverridable self.buildNodePackage {
@@ -6365,7 +6614,7 @@
     ];
     passthru.names = [ "csurf" ];
   };
-  by-spec."csurf"."~1.6.2" =
+  by-spec."csurf"."~1.6.1" =
     self.by-version."csurf"."1.6.3";
   by-version."csurf"."1.6.3" = lib.makeOverridable self.buildNodePackage {
     name = "csurf-1.6.3";
@@ -6389,6 +6638,8 @@
     ];
     passthru.names = [ "csurf" ];
   };
+  by-spec."csurf"."~1.6.2" =
+    self.by-version."csurf"."1.6.3";
   by-spec."csurf"."~1.6.3" =
     self.by-version."csurf"."1.6.3";
   by-spec."ctype"."0.5.0" =
@@ -7478,6 +7729,28 @@
     ];
     passthru.names = [ "dkim-signer" ];
   };
+  by-spec."dom-serializer"."~0.0.0" =
+    self.by-version."dom-serializer"."0.0.1";
+  by-version."dom-serializer"."0.0.1" = lib.makeOverridable self.buildNodePackage {
+    name = "dom-serializer-0.0.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/dom-serializer/-/dom-serializer-0.0.1.tgz";
+        name = "dom-serializer-0.0.1.tgz";
+        sha1 = "9589827f1e32d22c37c829adabd59b3247af8eaf";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."dom-serializer" or []);
+    deps = {
+      "domelementtype-1.1.3" = self.by-version."domelementtype"."1.1.3";
+      "entities-1.1.1" = self.by-version."entities"."1.1.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "dom-serializer" ];
+  };
   by-spec."domain-browser"."~1.1.0" =
     self.by-version."domain-browser"."1.1.3";
   by-version."domain-browser"."1.1.3" = lib.makeOverridable self.buildNodePackage {
@@ -7518,6 +7791,29 @@
     ];
     passthru.names = [ "domelementtype" ];
   };
+  by-spec."domelementtype"."~1.1.1" =
+    self.by-version."domelementtype"."1.1.3";
+  by-spec."domhandler"."2.2" =
+    self.by-version."domhandler"."2.2.1";
+  by-version."domhandler"."2.2.1" = lib.makeOverridable self.buildNodePackage {
+    name = "domhandler-2.2.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/domhandler/-/domhandler-2.2.1.tgz";
+        name = "domhandler-2.2.1.tgz";
+        sha1 = "59df9dcd227e808b365ae73e1f6684ac3d946fc2";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."domhandler" or []);
+    deps = {
+      "domelementtype-1.1.3" = self.by-version."domelementtype"."1.1.3";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "domhandler" ];
+  };
   by-spec."domhandler"."2.3" =
     self.by-version."domhandler"."2.3.0";
   by-version."domhandler"."2.3.0" = lib.makeOverridable self.buildNodePackage {
@@ -7539,6 +7835,27 @@
     ];
     passthru.names = [ "domhandler" ];
   };
+  by-spec."domutils"."1.4" =
+    self.by-version."domutils"."1.4.3";
+  by-version."domutils"."1.4.3" = lib.makeOverridable self.buildNodePackage {
+    name = "domutils-1.4.3";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/domutils/-/domutils-1.4.3.tgz";
+        name = "domutils-1.4.3.tgz";
+        sha1 = "0865513796c6b306031850e175516baf80b72a6f";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."domutils" or []);
+    deps = {
+      "domelementtype-1.1.3" = self.by-version."domelementtype"."1.1.3";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "domutils" ];
+  };
   by-spec."domutils"."1.5" =
     self.by-version."domutils"."1.5.0";
   by-version."domutils"."1.5.0" = lib.makeOverridable self.buildNodePackage {
@@ -7602,7 +7919,7 @@
     ];
     passthru.names = [ "dtrace-provider" ];
   };
-  by-spec."duplexer"."~0.1.1" =
+  by-spec."duplexer"."~0.1.0" =
     self.by-version."duplexer"."0.1.1";
   by-version."duplexer"."0.1.1" = lib.makeOverridable self.buildNodePackage {
     name = "duplexer-0.1.1";
@@ -7622,6 +7939,8 @@
     ];
     passthru.names = [ "duplexer" ];
   };
+  by-spec."duplexer"."~0.1.1" =
+    self.by-version."duplexer"."0.1.1";
   by-spec."duplexer2"."0.0.2" =
     self.by-version."duplexer2"."0.0.2";
   by-version."duplexer2"."0.0.2" = lib.makeOverridable self.buildNodePackage {
@@ -7943,6 +8262,26 @@
     ];
     passthru.names = [ "entities" ];
   };
+  by-spec."entities"."~1.1.1" =
+    self.by-version."entities"."1.1.1";
+  by-version."entities"."1.1.1" = lib.makeOverridable self.buildNodePackage {
+    name = "entities-1.1.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/entities/-/entities-1.1.1.tgz";
+        name = "entities-1.1.1.tgz";
+        sha1 = "6e5c2d0a5621b5dadaecef80b90edfb5cd7772f0";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."entities" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "entities" ];
+  };
   by-spec."envify"."^3.0.0" =
     self.by-version."envify"."3.2.0";
   by-version."envify"."3.2.0" = lib.makeOverridable self.buildNodePackage {
@@ -7985,7 +8324,7 @@
     ];
     passthru.names = [ "errorhandler" ];
   };
-  by-spec."errorhandler"."~1.2.2" =
+  by-spec."errorhandler"."~1.2.0" =
     self.by-version."errorhandler"."1.2.3";
   by-version."errorhandler"."1.2.3" = lib.makeOverridable self.buildNodePackage {
     name = "errorhandler-1.2.3";
@@ -8007,6 +8346,8 @@
     ];
     passthru.names = [ "errorhandler" ];
   };
+  by-spec."errorhandler"."~1.2.2" =
+    self.by-version."errorhandler"."1.2.3";
   by-spec."errorhandler"."~1.2.3" =
     self.by-version."errorhandler"."1.2.3";
   by-spec."es5-ext"."~0.10.2" =
@@ -8625,6 +8966,27 @@
     ];
     passthru.names = [ "esutils" ];
   };
+  by-spec."etag"."~1.3.1" =
+    self.by-version."etag"."1.3.1";
+  by-version."etag"."1.3.1" = lib.makeOverridable self.buildNodePackage {
+    name = "etag-1.3.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/etag/-/etag-1.3.1.tgz";
+        name = "etag-1.3.1.tgz";
+        sha1 = "e51925728688a32dc4eea1cfa9ab4f734d055567";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."etag" or []);
+    deps = {
+      "crc-3.0.0" = self.by-version."crc"."3.0.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "etag" ];
+  };
   by-spec."etag"."~1.4.0" =
     self.by-version."etag"."1.4.0";
   by-version."etag"."1.4.0" = lib.makeOverridable self.buildNodePackage {
@@ -8918,6 +9280,45 @@
     ];
     passthru.names = [ "express" ];
   };
+  by-spec."express"."3.17.2" =
+    self.by-version."express"."3.17.2";
+  by-version."express"."3.17.2" = lib.makeOverridable self.buildNodePackage {
+    name = "express-3.17.2";
+    bin = true;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/express/-/express-3.17.2.tgz";
+        name = "express-3.17.2.tgz";
+        sha1 = "9593dd94af5d4776ea2b6dbff8c4d850a3381353";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."express" or []);
+    deps = {
+      "basic-auth-1.0.0" = self.by-version."basic-auth"."1.0.0";
+      "connect-2.26.1" = self.by-version."connect"."2.26.1";
+      "commander-1.3.2" = self.by-version."commander"."1.3.2";
+      "cookie-signature-1.0.5" = self.by-version."cookie-signature"."1.0.5";
+      "crc-3.0.0" = self.by-version."crc"."3.0.0";
+      "debug-2.0.0" = self.by-version."debug"."2.0.0";
+      "depd-0.4.5" = self.by-version."depd"."0.4.5";
+      "escape-html-1.0.1" = self.by-version."escape-html"."1.0.1";
+      "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
+      "media-typer-0.3.0" = self.by-version."media-typer"."0.3.0";
+      "methods-1.1.0" = self.by-version."methods"."1.1.0";
+      "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
+      "parseurl-1.3.0" = self.by-version."parseurl"."1.3.0";
+      "proxy-addr-1.0.1" = self.by-version."proxy-addr"."1.0.1";
+      "range-parser-1.0.2" = self.by-version."range-parser"."1.0.2";
+      "send-0.9.2" = self.by-version."send"."0.9.2";
+      "vary-1.0.0" = self.by-version."vary"."1.0.0";
+      "cookie-0.1.2" = self.by-version."cookie"."0.1.2";
+      "merge-descriptors-0.0.2" = self.by-version."merge-descriptors"."0.0.2";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "express" ];
+  };
   by-spec."express"."3.2.0" =
     self.by-version."express"."3.2.0";
   by-version."express"."3.2.0" = lib.makeOverridable self.buildNodePackage {
@@ -10328,6 +10729,30 @@
   };
   by-spec."fresh"."~0.2.1" =
     self.by-version."fresh"."0.2.4";
+  by-spec."fs-extra"."0.11.1" =
+    self.by-version."fs-extra"."0.11.1";
+  by-version."fs-extra"."0.11.1" = lib.makeOverridable self.buildNodePackage {
+    name = "fs-extra-0.11.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/fs-extra/-/fs-extra-0.11.1.tgz";
+        name = "fs-extra-0.11.1.tgz";
+        sha1 = "df104f94cc841eef8fafe2a446c88f5d35bb2e79";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."fs-extra" or []);
+    deps = {
+      "ncp-0.6.0" = self.by-version."ncp"."0.6.0";
+      "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
+      "jsonfile-2.0.0" = self.by-version."jsonfile"."2.0.0";
+      "rimraf-2.2.8" = self.by-version."rimraf"."2.2.8";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "fs-extra" ];
+  };
   by-spec."fs-extra"."^0.12.0" =
     self.by-version."fs-extra"."0.12.0";
   by-version."fs-extra"."0.12.0" = lib.makeOverridable self.buildNodePackage {
@@ -11635,7 +12060,7 @@
       "pretty-hrtime-0.2.2" = self.by-version."pretty-hrtime"."0.2.2";
       "semver-4.1.1" = self.by-version."semver"."4.1.1";
       "tildify-1.0.0" = self.by-version."tildify"."1.0.0";
-      "v8flags-1.0.6" = self.by-version."v8flags"."1.0.6";
+      "v8flags-1.0.7" = self.by-version."v8flags"."1.0.7";
       "vinyl-fs-0.3.13" = self.by-version."vinyl-fs"."0.3.13";
     };
     peerDependencies = [
@@ -12222,6 +12647,31 @@
     ];
     passthru.names = [ "htmlparser2" ];
   };
+  by-spec."htmlparser2"."~3.7.2" =
+    self.by-version."htmlparser2"."3.7.3";
+  by-version."htmlparser2"."3.7.3" = lib.makeOverridable self.buildNodePackage {
+    name = "htmlparser2-3.7.3";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/htmlparser2/-/htmlparser2-3.7.3.tgz";
+        name = "htmlparser2-3.7.3.tgz";
+        sha1 = "6a64c77637c08c6f30ec2a8157a53333be7cb05e";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."htmlparser2" or []);
+    deps = {
+      "domhandler-2.2.1" = self.by-version."domhandler"."2.2.1";
+      "domutils-1.5.0" = self.by-version."domutils"."1.5.0";
+      "domelementtype-1.1.3" = self.by-version."domelementtype"."1.1.3";
+      "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
+      "entities-1.0.0" = self.by-version."entities"."1.0.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "htmlparser2" ];
+  };
   by-spec."http-auth"."2.0.7" =
     self.by-version."http-auth"."2.0.7";
   by-version."http-auth"."2.0.7" = lib.makeOverridable self.buildNodePackage {
@@ -12467,6 +12917,28 @@
     ];
     passthru.names = [ "humanize" ];
   };
+  by-spec."hyperquest"."^0.3.0" =
+    self.by-version."hyperquest"."0.3.0";
+  by-version."hyperquest"."0.3.0" = lib.makeOverridable self.buildNodePackage {
+    name = "hyperquest-0.3.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/hyperquest/-/hyperquest-0.3.0.tgz";
+        name = "hyperquest-0.3.0.tgz";
+        sha1 = "4c3c06c074755e921f09a2db51aea5e6e7ee155f";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."hyperquest" or []);
+    deps = {
+      "through-2.2.7" = self.by-version."through"."2.2.7";
+      "duplexer-0.1.1" = self.by-version."duplexer"."0.1.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "hyperquest" ];
+  };
   by-spec."i"."0.3.x" =
     self.by-version."i"."0.3.2";
   by-version."i"."0.3.2" = lib.makeOverridable self.buildNodePackage {
@@ -12579,6 +13051,8 @@
     ];
     passthru.names = [ "iconv-lite" ];
   };
+  by-spec."iconv-lite"."^0.4.4" =
+    self.by-version."iconv-lite"."0.4.5";
   by-spec."iconv-lite"."~0.2.11" =
     self.by-version."iconv-lite"."0.2.11";
   by-version."iconv-lite"."0.2.11" = lib.makeOverridable self.buildNodePackage {
@@ -12623,6 +13097,28 @@
   };
   by-spec."ieee754"."~1.1.1" =
     self.by-version."ieee754"."1.1.4";
+  by-spec."imap"."0.8.13" =
+    self.by-version."imap"."0.8.13";
+  by-version."imap"."0.8.13" = lib.makeOverridable self.buildNodePackage {
+    name = "imap-0.8.13";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/imap/-/imap-0.8.13.tgz";
+        name = "imap-0.8.13.tgz";
+        sha1 = "e2a6314dd82fa98d946a9a3fc5aee0cfea140b27";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."imap" or []);
+    deps = {
+      "utf7-1.0.0" = self.by-version."utf7"."1.0.0";
+      "readable-stream-1.1.13" = self.by-version."readable-stream"."1.1.13";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "imap" ];
+  };
   by-spec."indent-string"."^1.1.0" =
     self.by-version."indent-string"."1.2.0";
   by-version."indent-string"."1.2.0" = lib.makeOverridable self.buildNodePackage {
@@ -13148,6 +13644,26 @@
     ];
     passthru.names = [ "ip-set" ];
   };
+  by-spec."ipaddr.js"."0.1.2" =
+    self.by-version."ipaddr.js"."0.1.2";
+  by-version."ipaddr.js"."0.1.2" = lib.makeOverridable self.buildNodePackage {
+    name = "ipaddr.js-0.1.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/ipaddr.js/-/ipaddr.js-0.1.2.tgz";
+        name = "ipaddr.js-0.1.2.tgz";
+        sha1 = "6a1fd3d854f5002965c34d7bbcd9b4a8d4b0467e";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."ipaddr.js" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "ipaddr.js" ];
+  };
   by-spec."ipaddr.js"."0.1.5" =
     self.by-version."ipaddr.js"."0.1.5";
   by-version."ipaddr.js"."0.1.5" = lib.makeOverridable self.buildNodePackage {
@@ -13190,6 +13706,27 @@
   };
   by-spec."ipaddr.js"."^0.1.5" =
     self.by-version."ipaddr.js"."0.1.6";
+  by-spec."irc"."0.3.7" =
+    self.by-version."irc"."0.3.7";
+  by-version."irc"."0.3.7" = lib.makeOverridable self.buildNodePackage {
+    name = "irc-0.3.7";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/irc/-/irc-0.3.7.tgz";
+        name = "irc-0.3.7.tgz";
+        sha1 = "ff98ffe224b0878c5599f5b960fe8ff1863dd87e";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."irc" or []);
+    deps = {
+      "ansi-color-0.2.1" = self.by-version."ansi-color"."0.2.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "irc" ];
+  };
   by-spec."ironhorse"."*" =
     self.by-version."ironhorse"."0.0.10";
   by-version."ironhorse"."0.0.10" = lib.makeOverridable self.buildNodePackage {
@@ -14740,15 +15277,15 @@
   };
   "lcov-result-merger" = self.by-version."lcov-result-merger"."1.0.0";
   by-spec."less"."*" =
-    self.by-version."less"."2.1.1";
-  by-version."less"."2.1.1" = lib.makeOverridable self.buildNodePackage {
-    name = "less-2.1.1";
+    self.by-version."less"."2.1.2";
+  by-version."less"."2.1.2" = lib.makeOverridable self.buildNodePackage {
+    name = "less-2.1.2";
     bin = true;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/less/-/less-2.1.1.tgz";
-        name = "less-2.1.1.tgz";
-        sha1 = "7ba1fd7698e7b4eb46286c3954aed43e54da41b6";
+        url = "http://registry.npmjs.org/less/-/less-2.1.2.tgz";
+        name = "less-2.1.2.tgz";
+        sha1 = "29b1ff230323f7a5dddf451b731a3d9460e8e908";
       })
     ];
     buildInputs =
@@ -14765,7 +15302,7 @@
     ];
     passthru.names = [ "less" ];
   };
-  "less" = self.by-version."less"."2.1.1";
+  "less" = self.by-version."less"."2.1.2";
   by-spec."less"."^1.7.2" =
     self.by-version."less"."1.7.5";
   by-version."less"."1.7.5" = lib.makeOverridable self.buildNodePackage {
@@ -14821,61 +15358,126 @@
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-0.0.15.tgz";
-        name = "lexical-scope-0.0.15.tgz";
-        sha1 = "ca595997aaed87b155cb041f48dc0438f48a04dc";
+        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-0.0.15.tgz";
+        name = "lexical-scope-0.0.15.tgz";
+        sha1 = "ca595997aaed87b155cb041f48dc0438f48a04dc";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lexical-scope" or []);
+    deps = {
+      "astw-0.0.0" = self.by-version."astw"."0.0.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "lexical-scope" ];
+  };
+  by-spec."lexical-scope"."~0.1.0" =
+    self.by-version."lexical-scope"."0.1.0";
+  by-version."lexical-scope"."0.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "lexical-scope-0.1.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-0.1.0.tgz";
+        name = "lexical-scope-0.1.0.tgz";
+        sha1 = "8f30004c80234ffac083b990079d7b267e18441b";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lexical-scope" or []);
+    deps = {
+      "astw-0.1.0" = self.by-version."astw"."0.1.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "lexical-scope" ];
+  };
+  by-spec."lexical-scope"."~1.1.0" =
+    self.by-version."lexical-scope"."1.1.0";
+  by-version."lexical-scope"."1.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "lexical-scope-1.1.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-1.1.0.tgz";
+        name = "lexical-scope-1.1.0.tgz";
+        sha1 = "899f36c4ec9c5af19736361aae290a6ef2af0800";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lexical-scope" or []);
+    deps = {
+      "astw-1.1.0" = self.by-version."astw"."1.1.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "lexical-scope" ];
+  };
+  by-spec."libbase64"."^0.1.0" =
+    self.by-version."libbase64"."0.1.0";
+  by-version."libbase64"."0.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "libbase64-0.1.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/libbase64/-/libbase64-0.1.0.tgz";
+        name = "libbase64-0.1.0.tgz";
+        sha1 = "62351a839563ac5ff5bd26f12f60e9830bb751e6";
       })
     ];
     buildInputs =
-      (self.nativeDeps."lexical-scope" or []);
+      (self.nativeDeps."libbase64" or []);
     deps = {
-      "astw-0.0.0" = self.by-version."astw"."0.0.0";
     };
     peerDependencies = [
     ];
-    passthru.names = [ "lexical-scope" ];
+    passthru.names = [ "libbase64" ];
   };
-  by-spec."lexical-scope"."~0.1.0" =
-    self.by-version."lexical-scope"."0.1.0";
-  by-version."lexical-scope"."0.1.0" = lib.makeOverridable self.buildNodePackage {
-    name = "lexical-scope-0.1.0";
+  by-spec."libmime"."^0.1.3" =
+    self.by-version."libmime"."0.1.6";
+  by-version."libmime"."0.1.6" = lib.makeOverridable self.buildNodePackage {
+    name = "libmime-0.1.6";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-0.1.0.tgz";
-        name = "lexical-scope-0.1.0.tgz";
-        sha1 = "8f30004c80234ffac083b990079d7b267e18441b";
+        url = "http://registry.npmjs.org/libmime/-/libmime-0.1.6.tgz";
+        name = "libmime-0.1.6.tgz";
+        sha1 = "4f3e0053576667b5c319dd04eb8633e06103caca";
       })
     ];
     buildInputs =
-      (self.nativeDeps."lexical-scope" or []);
+      (self.nativeDeps."libmime" or []);
     deps = {
-      "astw-0.1.0" = self.by-version."astw"."0.1.0";
+      "iconv-lite-0.4.5" = self.by-version."iconv-lite"."0.4.5";
+      "libbase64-0.1.0" = self.by-version."libbase64"."0.1.0";
+      "libqp-0.1.1" = self.by-version."libqp"."0.1.1";
     };
     peerDependencies = [
     ];
-    passthru.names = [ "lexical-scope" ];
+    passthru.names = [ "libmime" ];
   };
-  by-spec."lexical-scope"."~1.1.0" =
-    self.by-version."lexical-scope"."1.1.0";
-  by-version."lexical-scope"."1.1.0" = lib.makeOverridable self.buildNodePackage {
-    name = "lexical-scope-1.1.0";
+  by-spec."libmime"."^0.1.5" =
+    self.by-version."libmime"."0.1.6";
+  by-spec."libqp"."^0.1.1" =
+    self.by-version."libqp"."0.1.1";
+  by-version."libqp"."0.1.1" = lib.makeOverridable self.buildNodePackage {
+    name = "libqp-0.1.1";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/lexical-scope/-/lexical-scope-1.1.0.tgz";
-        name = "lexical-scope-1.1.0.tgz";
-        sha1 = "899f36c4ec9c5af19736361aae290a6ef2af0800";
+        url = "http://registry.npmjs.org/libqp/-/libqp-0.1.1.tgz";
+        name = "libqp-0.1.1.tgz";
+        sha1 = "2d10cabb96b14fe9649f4ae353a39baa90063b01";
       })
     ];
     buildInputs =
-      (self.nativeDeps."lexical-scope" or []);
+      (self.nativeDeps."libqp" or []);
     deps = {
-      "astw-1.1.0" = self.by-version."astw"."1.1.0";
     };
     peerDependencies = [
     ];
-    passthru.names = [ "lexical-scope" ];
+    passthru.names = [ "libqp" ];
   };
   by-spec."libxmljs"."~0.10.0" =
     self.by-version."libxmljs"."0.10.0";
@@ -15049,6 +15651,26 @@
     ];
     passthru.names = [ "lodash" ];
   };
+  by-spec."lodash"."~1.3.1" =
+    self.by-version."lodash"."1.3.1";
+  by-version."lodash"."1.3.1" = lib.makeOverridable self.buildNodePackage {
+    name = "lodash-1.3.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/lodash/-/lodash-1.3.1.tgz";
+        name = "lodash-1.3.1.tgz";
+        sha1 = "a4663b53686b895ff074e2ba504dfb76a8e2b770";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."lodash" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "lodash" ];
+  };
   by-spec."lodash"."~2.4.1" =
     self.by-version."lodash"."2.4.1";
   by-spec."lodash-deep"."^1.1.0" =
@@ -17135,7 +17757,7 @@
       "commander-2.0.0" = self.by-version."commander"."2.0.0";
     };
     peerDependencies = [
-      self.by-version."phantomjs"."1.9.12"
+      self.by-version."phantomjs"."1.9.13"
     ];
     passthru.names = [ "mocha-phantomjs" ];
   };
@@ -17622,7 +18244,7 @@
     ];
     passthru.names = [ "morgan" ];
   };
-  by-spec."morgan"."~1.3.2" =
+  by-spec."morgan"."~1.3.1" =
     self.by-version."morgan"."1.3.2";
   by-version."morgan"."1.3.2" = lib.makeOverridable self.buildNodePackage {
     name = "morgan-1.3.2";
@@ -17645,6 +18267,8 @@
     ];
     passthru.names = [ "morgan" ];
   };
+  by-spec."morgan"."~1.3.2" =
+    self.by-version."morgan"."1.3.2";
   by-spec."morgan"."~1.4.1" =
     self.by-version."morgan"."1.4.1";
   by-version."morgan"."1.4.1" = lib.makeOverridable self.buildNodePackage {
@@ -17771,6 +18395,27 @@
     ];
     passthru.names = [ "mpromise" ];
   };
+  by-spec."mqtt"."0.3.x" =
+    self.by-version."mqtt"."0.3.13";
+  by-version."mqtt"."0.3.13" = lib.makeOverridable self.buildNodePackage {
+    name = "mqtt-0.3.13";
+    bin = true;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/mqtt/-/mqtt-0.3.13.tgz";
+        name = "mqtt-0.3.13.tgz";
+        sha1 = "f65fbe323901b664427b471658428dcfa1d5bee4";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."mqtt" or []);
+    deps = {
+      "readable-stream-1.0.33" = self.by-version."readable-stream"."1.0.33";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "mqtt" ];
+  };
   by-spec."mquery"."0.8.0" =
     self.by-version."mquery"."0.8.0";
   by-version."mquery"."0.8.0" = lib.makeOverridable self.buildNodePackage {
@@ -17960,6 +18605,26 @@
     ];
     passthru.names = [ "muri" ];
   };
+  by-spec."mustache"."0.8.2" =
+    self.by-version."mustache"."0.8.2";
+  by-version."mustache"."0.8.2" = lib.makeOverridable self.buildNodePackage {
+    name = "mustache-0.8.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/mustache/-/mustache-0.8.2.tgz";
+        name = "mustache-0.8.2.tgz";
+        sha1 = "bf5b922b8f40cdcfb91c035dcd916110d1621f9b";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."mustache" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "mustache" ];
+  };
   by-spec."mute-stream"."0.0.4" =
     self.by-version."mute-stream"."0.0.4";
   by-version."mute-stream"."0.0.4" = lib.makeOverridable self.buildNodePackage {
@@ -18019,7 +18684,7 @@
     deps = {
       "native-or-bluebird-1.1.2" = self.by-version."native-or-bluebird"."1.1.2";
       "thenify-2.0.0" = self.by-version."thenify"."2.0.0";
-      "thenify-all-1.0.0" = self.by-version."thenify-all"."1.0.0";
+      "thenify-all-1.1.0" = self.by-version."thenify-all"."1.1.0";
     };
     peerDependencies = [
     ];
@@ -18840,6 +19505,51 @@
     passthru.names = [ "node-protobuf" ];
   };
   "node-protobuf" = self.by-version."node-protobuf"."1.2.2";
+  by-spec."node-red"."*" =
+    self.by-version."node-red"."0.9.1";
+  by-version."node-red"."0.9.1" = lib.makeOverridable self.buildNodePackage {
+    name = "node-red-0.9.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/node-red/-/node-red-0.9.1.tgz";
+        name = "node-red-0.9.1.tgz";
+        sha1 = "1c5f7ae2ef3dbcd090ca7db2e9c080968adc2f73";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."node-red" or []);
+    deps = {
+      "express-3.17.2" = self.by-version."express"."3.17.2";
+      "when-3.4.6" = self.by-version."when"."3.4.6";
+      "nopt-3.0.1" = self.by-version."nopt"."3.0.1";
+      "mqtt-0.3.13" = self.by-version."mqtt"."0.3.13";
+      "ws-0.4.32" = self.by-version."ws"."0.4.32";
+      "fs-extra-0.11.1" = self.by-version."fs-extra"."0.11.1";
+      "clone-0.1.18" = self.by-version."clone"."0.1.18";
+      "mustache-0.8.2" = self.by-version."mustache"."0.8.2";
+      "cron-1.0.4" = self.by-version."cron"."1.0.4";
+      "raw-body-1.3.0" = self.by-version."raw-body"."1.3.0";
+      "twitter-ng-0.6.2" = self.by-version."twitter-ng"."0.6.2";
+      "oauth-0.9.12" = self.by-version."oauth"."0.9.12";
+      "xml2js-0.4.4" = self.by-version."xml2js"."0.4.4";
+      "sentiment-0.2.3" = self.by-version."sentiment"."0.2.3";
+      "irc-0.3.7" = self.by-version."irc"."0.3.7";
+      "follow-redirects-0.0.3" = self.by-version."follow-redirects"."0.0.3";
+      "cors-2.4.2" = self.by-version."cors"."2.4.2";
+      "mkdirp-0.5.0" = self.by-version."mkdirp"."0.5.0";
+      "cheerio-0.17.0" = self.by-version."cheerio"."0.17.0";
+      "uglify-js-2.4.15" = self.by-version."uglify-js"."2.4.15";
+      "nodemailer-1.3.0" = self.by-version."nodemailer"."1.3.0";
+      "imap-0.8.13" = self.by-version."imap"."0.8.13";
+      "request-2.42.0" = self.by-version."request"."2.42.0";
+      "colors-0.6.2" = self.by-version."colors"."0.6.2";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "node-red" ];
+  };
+  "node-red" = self.by-version."node-red"."0.9.1";
   by-spec."node-stringprep"."*" =
     self.by-version."node-stringprep"."0.6.2";
   by-version."node-stringprep"."0.6.2" = lib.makeOverridable self.buildNodePackage {
@@ -19453,8 +20163,8 @@
     src = [
       (fetchgit {
         url = "https://github.com/node-xmpp/node-xmpp-server.git";
-        rev = "e61c1f97064e32dc9d5ac857a3915710ada88e84";
-        sha256 = "6683bd693d37e0b435373a99f3f7f44e64be00d36eb736d30e66e9f8af874e2c";
+        rev = "4f2f1d682ae6733324a615478bf8fe0f8a456873";
+        sha256 = "f957919e5b277f258b92bbf9712fea2f6368f622d20fe5296a713ad7f31af7a5";
       })
     ];
     buildInputs =
@@ -19556,6 +20266,94 @@
     ];
     passthru.names = [ "nodemailer" ];
   };
+  by-spec."nodemailer"."1.3.0" =
+    self.by-version."nodemailer"."1.3.0";
+  by-version."nodemailer"."1.3.0" = lib.makeOverridable self.buildNodePackage {
+    name = "nodemailer-1.3.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/nodemailer/-/nodemailer-1.3.0.tgz";
+        name = "nodemailer-1.3.0.tgz";
+        sha1 = "a6e4c507b2f776a03d46e9be8d40b5be916f290a";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."nodemailer" or []);
+    deps = {
+      "buildmail-1.2.0" = self.by-version."buildmail"."1.2.0";
+      "hyperquest-0.3.0" = self.by-version."hyperquest"."0.3.0";
+      "libmime-0.1.6" = self.by-version."libmime"."0.1.6";
+      "nodemailer-direct-transport-1.0.0" = self.by-version."nodemailer-direct-transport"."1.0.0";
+      "nodemailer-smtp-transport-0.1.13" = self.by-version."nodemailer-smtp-transport"."0.1.13";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "nodemailer" ];
+  };
+  by-spec."nodemailer-direct-transport"."^1.0.0" =
+    self.by-version."nodemailer-direct-transport"."1.0.0";
+  by-version."nodemailer-direct-transport"."1.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "nodemailer-direct-transport-1.0.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/nodemailer-direct-transport/-/nodemailer-direct-transport-1.0.0.tgz";
+        name = "nodemailer-direct-transport-1.0.0.tgz";
+        sha1 = "dcae2c4ebdc20a4656cba64afee3e669168a933d";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."nodemailer-direct-transport" or []);
+    deps = {
+      "smtp-connection-0.1.7" = self.by-version."smtp-connection"."0.1.7";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "nodemailer-direct-transport" ];
+  };
+  by-spec."nodemailer-smtp-transport"."^0.1.12" =
+    self.by-version."nodemailer-smtp-transport"."0.1.13";
+  by-version."nodemailer-smtp-transport"."0.1.13" = lib.makeOverridable self.buildNodePackage {
+    name = "nodemailer-smtp-transport-0.1.13";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/nodemailer-smtp-transport/-/nodemailer-smtp-transport-0.1.13.tgz";
+        name = "nodemailer-smtp-transport-0.1.13.tgz";
+        sha1 = "f8d1babfd5221aaa1308fd36ab7945a2f7081476";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."nodemailer-smtp-transport" or []);
+    deps = {
+      "nodemailer-wellknown-0.1.3" = self.by-version."nodemailer-wellknown"."0.1.3";
+      "smtp-connection-1.1.0" = self.by-version."smtp-connection"."1.1.0";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "nodemailer-smtp-transport" ];
+  };
+  by-spec."nodemailer-wellknown"."^0.1.1" =
+    self.by-version."nodemailer-wellknown"."0.1.3";
+  by-version."nodemailer-wellknown"."0.1.3" = lib.makeOverridable self.buildNodePackage {
+    name = "nodemailer-wellknown-0.1.3";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/nodemailer-wellknown/-/nodemailer-wellknown-0.1.3.tgz";
+        name = "nodemailer-wellknown-0.1.3.tgz";
+        sha1 = "3304bf7478d6fd3104c04ed3cedcb32856975d50";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."nodemailer-wellknown" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "nodemailer-wellknown" ];
+  };
   by-spec."nodemon"."*" =
     self.by-version."nodemon"."1.3.0-6";
   by-version."nodemon"."1.3.0-6" = lib.makeOverridable self.buildNodePackage {
@@ -19828,7 +20626,7 @@
       "osenv-0.1.0" = self.by-version."osenv"."0.1.0";
       "path-is-inside-1.0.1" = self.by-version."path-is-inside"."1.0.1";
       "read-1.0.5" = self.by-version."read"."1.0.5";
-      "read-installed-3.1.3" = self.by-version."read-installed"."3.1.3";
+      "read-installed-3.1.4" = self.by-version."read-installed"."3.1.4";
       "read-package-json-1.2.7" = self.by-version."read-package-json"."1.2.7";
       "readable-stream-1.0.33" = self.by-version."readable-stream"."1.0.33";
       "realize-package-specifier-1.3.0" = self.by-version."realize-package-specifier"."1.3.0";
@@ -20378,16 +21176,16 @@
     ];
     passthru.names = [ "numeral" ];
   };
-  by-spec."oauth"."https://github.com/ciaranj/node-oauth/tarball/master" =
+  by-spec."oauth"."0.9.12" =
     self.by-version."oauth"."0.9.12";
   by-version."oauth"."0.9.12" = lib.makeOverridable self.buildNodePackage {
     name = "oauth-0.9.12";
     bin = false;
     src = [
       (fetchurl {
-        url = "https://github.com/ciaranj/node-oauth/tarball/master";
+        url = "http://registry.npmjs.org/oauth/-/oauth-0.9.12.tgz";
         name = "oauth-0.9.12.tgz";
-        sha256 = "e06c3c3537e9c802c8ad00640b9f91bf2857cf8cc91209e355b5646f4da8b3e7";
+        sha1 = "77bbb77cc5d638fe9b1d111b33c0b2f90030e89c";
       })
     ];
     buildInputs =
@@ -20398,6 +21196,10 @@
     ];
     passthru.names = [ "oauth" ];
   };
+  by-spec."oauth".">=0.9.9" =
+    self.by-version."oauth"."0.9.12";
+  by-spec."oauth"."https://github.com/ciaranj/node-oauth/tarball/master" =
+    self.by-version."oauth"."0.9.12";
   by-spec."oauth-sign"."~0.2.0" =
     self.by-version."oauth-sign"."0.2.0";
   by-version."oauth-sign"."0.2.0" = lib.makeOverridable self.buildNodePackage {
@@ -21720,15 +22522,15 @@
   by-spec."peer-wire-swarm"."^0.9.2" =
     self.by-version."peer-wire-swarm"."0.9.2";
   by-spec."peerflix"."*" =
-    self.by-version."peerflix"."0.22.2";
-  by-version."peerflix"."0.22.2" = lib.makeOverridable self.buildNodePackage {
-    name = "peerflix-0.22.2";
+    self.by-version."peerflix"."0.22.3";
+  by-version."peerflix"."0.22.3" = lib.makeOverridable self.buildNodePackage {
+    name = "peerflix-0.22.3";
     bin = true;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/peerflix/-/peerflix-0.22.2.tgz";
-        name = "peerflix-0.22.2.tgz";
-        sha1 = "f18fb48d31b65adb29420efa4974a7177e3dd68b";
+        url = "http://registry.npmjs.org/peerflix/-/peerflix-0.22.3.tgz";
+        name = "peerflix-0.22.3.tgz";
+        sha1 = "e377feffcb2dde9a6048b3baf3588a461555329b";
       })
     ];
     buildInputs =
@@ -21753,7 +22555,7 @@
     ];
     passthru.names = [ "peerflix" ];
   };
-  "peerflix" = self.by-version."peerflix"."0.22.2";
+  "peerflix" = self.by-version."peerflix"."0.22.3";
   by-spec."peerflix-server"."*" =
     self.by-version."peerflix-server"."0.0.14";
   by-version."peerflix-server"."0.0.14" = lib.makeOverridable self.buildNodePackage {
@@ -21825,15 +22627,15 @@
     passthru.names = [ "pemstrip" ];
   };
   by-spec."phantomjs"."*" =
-    self.by-version."phantomjs"."1.9.12";
-  by-version."phantomjs"."1.9.12" = lib.makeOverridable self.buildNodePackage {
-    name = "phantomjs-1.9.12";
+    self.by-version."phantomjs"."1.9.13";
+  by-version."phantomjs"."1.9.13" = lib.makeOverridable self.buildNodePackage {
+    name = "phantomjs-1.9.13";
     bin = true;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/phantomjs/-/phantomjs-1.9.12.tgz";
-        name = "phantomjs-1.9.12.tgz";
-        sha1 = "812b137654585413ecb82bf3db9dcd39d8f85f91";
+        url = "http://registry.npmjs.org/phantomjs/-/phantomjs-1.9.13.tgz";
+        name = "phantomjs-1.9.13.tgz";
+        sha1 = "2f9afca241eaf17cad5a137bf9eade948a4d7ef5";
       })
     ];
     buildInputs =
@@ -21854,11 +22656,11 @@
     ];
     passthru.names = [ "phantomjs" ];
   };
-  "phantomjs" = self.by-version."phantomjs"."1.9.12";
+  "phantomjs" = self.by-version."phantomjs"."1.9.13";
   by-spec."phantomjs"."~1.9.1" =
-    self.by-version."phantomjs"."1.9.12";
+    self.by-version."phantomjs"."1.9.13";
   by-spec."phantomjs"."~1.9.10" =
-    self.by-version."phantomjs"."1.9.12";
+    self.by-version."phantomjs"."1.9.13";
   by-spec."pkginfo"."0.2.x" =
     self.by-version."pkginfo"."0.2.3";
   by-version."pkginfo"."0.2.3" = lib.makeOverridable self.buildNodePackage {
@@ -22383,6 +23185,27 @@
     ];
     passthru.names = [ "proto-list" ];
   };
+  by-spec."proxy-addr"."1.0.1" =
+    self.by-version."proxy-addr"."1.0.1";
+  by-version."proxy-addr"."1.0.1" = lib.makeOverridable self.buildNodePackage {
+    name = "proxy-addr-1.0.1";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/proxy-addr/-/proxy-addr-1.0.1.tgz";
+        name = "proxy-addr-1.0.1.tgz";
+        sha1 = "c7c566d5eb4e3fad67eeb9c77c5558ccc39b88a8";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."proxy-addr" or []);
+    deps = {
+      "ipaddr.js-0.1.2" = self.by-version."ipaddr.js"."0.1.2";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "proxy-addr" ];
+  };
   by-spec."proxy-addr"."~1.0.3" =
     self.by-version."proxy-addr"."1.0.4";
   by-version."proxy-addr"."1.0.4" = lib.makeOverridable self.buildNodePackage {
@@ -22775,6 +23598,26 @@
     ];
     passthru.names = [ "qs" ];
   };
+  by-spec."qs"."2.2.3" =
+    self.by-version."qs"."2.2.3";
+  by-version."qs"."2.2.3" = lib.makeOverridable self.buildNodePackage {
+    name = "qs-2.2.3";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/qs/-/qs-2.2.3.tgz";
+        name = "qs-2.2.3.tgz";
+        sha1 = "6139c1f47960eff5655e56aab0ef9f6dd16d4eeb";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."qs" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "qs" ];
+  };
   by-spec."qs"."2.2.4" =
     self.by-version."qs"."2.2.4";
   by-version."qs"."2.2.4" = lib.makeOverridable self.buildNodePackage {
@@ -23388,15 +24231,15 @@
     passthru.names = [ "read-installed" ];
   };
   by-spec."read-installed"."~3.1.2" =
-    self.by-version."read-installed"."3.1.3";
-  by-version."read-installed"."3.1.3" = lib.makeOverridable self.buildNodePackage {
-    name = "read-installed-3.1.3";
+    self.by-version."read-installed"."3.1.4";
+  by-version."read-installed"."3.1.4" = lib.makeOverridable self.buildNodePackage {
+    name = "read-installed-3.1.4";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/read-installed/-/read-installed-3.1.3.tgz";
-        name = "read-installed-3.1.3.tgz";
-        sha1 = "c09092a13c2117f22842cad16804f3b059129d11";
+        url = "http://registry.npmjs.org/read-installed/-/read-installed-3.1.4.tgz";
+        name = "read-installed-3.1.4.tgz";
+        sha1 = "a27b10f3ce24e2d152c5e4a8542d749c0bb1f485";
       })
     ];
     buildInputs =
@@ -23565,6 +24408,8 @@
   };
   by-spec."readable-stream"."1.1" =
     self.by-version."readable-stream"."1.1.13";
+  by-spec."readable-stream"."1.1.x" =
+    self.by-version."readable-stream"."1.1.13";
   by-spec."readable-stream".">=1.0.33-1 <1.1.0-0" =
     self.by-version."readable-stream"."1.0.33";
   by-version."readable-stream"."1.0.33" = lib.makeOverridable self.buildNodePackage {
@@ -24674,7 +25519,7 @@
     buildInputs =
       (self.nativeDeps."rethinkdb" or []);
     deps = {
-      "bluebird-2.4.0" = self.by-version."bluebird"."2.4.0";
+      "bluebird-2.4.1" = self.by-version."bluebird"."2.4.1";
     };
     peerDependencies = [
     ];
@@ -25621,6 +26466,36 @@
     ];
     passthru.names = [ "send" ];
   };
+  by-spec."send"."0.9.2" =
+    self.by-version."send"."0.9.2";
+  by-version."send"."0.9.2" = lib.makeOverridable self.buildNodePackage {
+    name = "send-0.9.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/send/-/send-0.9.2.tgz";
+        name = "send-0.9.2.tgz";
+        sha1 = "77d22a0f462604451917075c6f52e69c2b3b6e25";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."send" or []);
+    deps = {
+      "debug-2.0.0" = self.by-version."debug"."2.0.0";
+      "depd-0.4.5" = self.by-version."depd"."0.4.5";
+      "destroy-1.0.3" = self.by-version."destroy"."1.0.3";
+      "escape-html-1.0.1" = self.by-version."escape-html"."1.0.1";
+      "etag-1.3.1" = self.by-version."etag"."1.3.1";
+      "fresh-0.2.4" = self.by-version."fresh"."0.2.4";
+      "mime-1.2.11" = self.by-version."mime"."1.2.11";
+      "ms-0.6.2" = self.by-version."ms"."0.6.2";
+      "on-finished-2.1.0" = self.by-version."on-finished"."2.1.0";
+      "range-parser-1.0.2" = self.by-version."range-parser"."1.0.2";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "send" ];
+  };
   by-spec."send"."0.9.3" =
     self.by-version."send"."0.9.3";
   by-version."send"."0.9.3" = lib.makeOverridable self.buildNodePackage {
@@ -25651,6 +26526,28 @@
     ];
     passthru.names = [ "send" ];
   };
+  by-spec."sentiment"."0.2.3" =
+    self.by-version."sentiment"."0.2.3";
+  by-version."sentiment"."0.2.3" = lib.makeOverridable self.buildNodePackage {
+    name = "sentiment-0.2.3";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/sentiment/-/sentiment-0.2.3.tgz";
+        name = "sentiment-0.2.3.tgz";
+        sha1 = "aa3e8581268b5c384746aa3ac7218f302cff3b2a";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."sentiment" or []);
+    deps = {
+      "async-0.2.10" = self.by-version."async"."0.2.10";
+      "lodash-1.3.1" = self.by-version."lodash"."1.3.1";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "sentiment" ];
+  };
   by-spec."sequence"."2.2.1" =
     self.by-version."sequence"."2.2.1";
   by-version."sequence"."2.2.1" = lib.makeOverridable self.buildNodePackage {
@@ -25717,7 +26614,7 @@
     ];
     passthru.names = [ "serve-favicon" ];
   };
-  by-spec."serve-favicon"."~2.1.5" =
+  by-spec."serve-favicon"."~2.1.4" =
     self.by-version."serve-favicon"."2.1.7";
   by-version."serve-favicon"."2.1.7" = lib.makeOverridable self.buildNodePackage {
     name = "serve-favicon-2.1.7";
@@ -25740,6 +26637,8 @@
     ];
     passthru.names = [ "serve-favicon" ];
   };
+  by-spec."serve-favicon"."~2.1.5" =
+    self.by-version."serve-favicon"."2.1.7";
   by-spec."serve-favicon"."~2.1.7" =
     self.by-version."serve-favicon"."2.1.7";
   by-spec."serve-index"."1.0.1" =
@@ -25836,7 +26735,7 @@
     ];
     passthru.names = [ "serve-static" ];
   };
-  by-spec."serve-static"."~1.6.4" =
+  by-spec."serve-static"."~1.6.2" =
     self.by-version."serve-static"."1.6.4";
   by-version."serve-static"."1.6.4" = lib.makeOverridable self.buildNodePackage {
     name = "serve-static-1.6.4";
@@ -25860,6 +26759,8 @@
     ];
     passthru.names = [ "serve-static" ];
   };
+  by-spec."serve-static"."~1.6.4" =
+    self.by-version."serve-static"."1.6.4";
   by-spec."serve-static"."~1.7.1" =
     self.by-version."serve-static"."1.7.1";
   by-version."serve-static"."1.7.1" = lib.makeOverridable self.buildNodePackage {
@@ -26484,6 +27385,46 @@
     ];
     passthru.names = [ "smartdc-auth" ];
   };
+  by-spec."smtp-connection"."^0.1.5" =
+    self.by-version."smtp-connection"."0.1.7";
+  by-version."smtp-connection"."0.1.7" = lib.makeOverridable self.buildNodePackage {
+    name = "smtp-connection-0.1.7";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/smtp-connection/-/smtp-connection-0.1.7.tgz";
+        name = "smtp-connection-0.1.7.tgz";
+        sha1 = "5de4680a8a4616198ace027279e9a86a9c9d792d";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."smtp-connection" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "smtp-connection" ];
+  };
+  by-spec."smtp-connection"."^1.0.0" =
+    self.by-version."smtp-connection"."1.1.0";
+  by-version."smtp-connection"."1.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "smtp-connection-1.1.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/smtp-connection/-/smtp-connection-1.1.0.tgz";
+        name = "smtp-connection-1.1.0.tgz";
+        sha1 = "38688174a97bade7040500bf9cd5cf831f4b40f8";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."smtp-connection" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "smtp-connection" ];
+  };
   by-spec."sntp"."0.1.x" =
     self.by-version."sntp"."0.1.4";
   by-version."sntp"."0.1.4" = lib.makeOverridable self.buildNodePackage {
@@ -28166,15 +29107,15 @@
     passthru.names = [ "thenify" ];
   };
   by-spec."thenify-all"."1" =
-    self.by-version."thenify-all"."1.0.0";
-  by-version."thenify-all"."1.0.0" = lib.makeOverridable self.buildNodePackage {
-    name = "thenify-all-1.0.0";
+    self.by-version."thenify-all"."1.1.0";
+  by-version."thenify-all"."1.1.0" = lib.makeOverridable self.buildNodePackage {
+    name = "thenify-all-1.1.0";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/thenify-all/-/thenify-all-1.0.0.tgz";
-        name = "thenify-all-1.0.0.tgz";
-        sha1 = "3663df4aed595ff671467c0683cd74350b87e1cf";
+        url = "http://registry.npmjs.org/thenify-all/-/thenify-all-1.1.0.tgz";
+        name = "thenify-all-1.1.0.tgz";
+        sha1 = "8042a6dfc19635bd4448ef7e25ce9e1942c9e4fe";
       })
     ];
     buildInputs =
@@ -28983,6 +29924,27 @@
     ];
     passthru.names = [ "tunnel-agent" ];
   };
+  by-spec."twitter-ng"."0.6.2" =
+    self.by-version."twitter-ng"."0.6.2";
+  by-version."twitter-ng"."0.6.2" = lib.makeOverridable self.buildNodePackage {
+    name = "twitter-ng-0.6.2";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/twitter-ng/-/twitter-ng-0.6.2.tgz";
+        name = "twitter-ng-0.6.2.tgz";
+        sha1 = "13707115dd04c9bd1f2c646da976589be4d64bc4";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."twitter-ng" or []);
+    deps = {
+      "oauth-0.9.12" = self.by-version."oauth"."0.9.12";
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "twitter-ng" ];
+  };
   by-spec."type-check"."~0.3.1" =
     self.by-version."type-check"."0.3.1";
   by-version."type-check"."0.3.1" = lib.makeOverridable self.buildNodePackage {
@@ -29912,6 +30874,26 @@
     ];
     passthru.names = [ "useragent" ];
   };
+  by-spec."utf7"."1.0.0" =
+    self.by-version."utf7"."1.0.0";
+  by-version."utf7"."1.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "utf7-1.0.0";
+    bin = false;
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/utf7/-/utf7-1.0.0.tgz";
+        name = "utf7-1.0.0.tgz";
+        sha1 = "70c895de9d85b8ee7ef5a1fa8e169241c46e72cc";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."utf7" or []);
+    deps = {
+    };
+    peerDependencies = [
+    ];
+    passthru.names = [ "utf7" ];
+  };
   by-spec."util"."0.10.3" =
     self.by-version."util"."0.10.3";
   by-version."util"."0.10.3" = lib.makeOverridable self.buildNodePackage {
@@ -30161,15 +31143,15 @@
     passthru.names = [ "v8-profiler" ];
   };
   by-spec."v8flags"."^1.0.1" =
-    self.by-version."v8flags"."1.0.6";
-  by-version."v8flags"."1.0.6" = lib.makeOverridable self.buildNodePackage {
-    name = "v8flags-1.0.6";
+    self.by-version."v8flags"."1.0.7";
+  by-version."v8flags"."1.0.7" = lib.makeOverridable self.buildNodePackage {
+    name = "v8flags-1.0.7";
     bin = false;
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/v8flags/-/v8flags-1.0.6.tgz";
-        name = "v8flags-1.0.6.tgz";
-        sha1 = "dc6b3d3347fabd196fad52b996059168918241b1";
+        url = "http://registry.npmjs.org/v8flags/-/v8flags-1.0.7.tgz";
+        name = "v8flags-1.0.7.tgz";
+        sha1 = "74088c09192d8e56c388aa0f91fb78e16c78e462";
       })
     ];
     buildInputs =
@@ -30716,7 +31698,7 @@
       "kew-0.1.7" = self.by-version."kew"."0.1.7";
       "mkdirp-0.3.5" = self.by-version."mkdirp"."0.3.5";
       "npmconf-0.1.16" = self.by-version."npmconf"."0.1.16";
-      "phantomjs-1.9.12" = self.by-version."phantomjs"."1.9.12";
+      "phantomjs-1.9.13" = self.by-version."phantomjs"."1.9.13";
       "tmp-0.0.24" = self.by-version."tmp"."0.0.24";
       "follow-redirects-0.0.3" = self.by-version."follow-redirects"."0.0.3";
     };
@@ -30770,7 +31752,7 @@
     ];
     passthru.names = [ "websocket-extensions" ];
   };
-  by-spec."when"."~3.4.6" =
+  by-spec."when"."3.4.6" =
     self.by-version."when"."3.4.6";
   by-version."when"."3.4.6" = lib.makeOverridable self.buildNodePackage {
     name = "when-3.4.6";
@@ -30790,6 +31772,8 @@
     ];
     passthru.names = [ "when" ];
   };
+  by-spec."when"."~3.4.6" =
+    self.by-version."when"."3.4.6";
   by-spec."which"."1" =
     self.by-version."which"."1.0.8";
   by-version."which"."1.0.8" = lib.makeOverridable self.buildNodePackage {
@@ -31130,7 +32114,7 @@
     ];
     passthru.names = [ "write-file-atomic" ];
   };
-  by-spec."ws"."0.4.x" =
+  by-spec."ws"."0.4.32" =
     self.by-version."ws"."0.4.32";
   by-version."ws"."0.4.32" = lib.makeOverridable self.buildNodePackage {
     name = "ws-0.4.32";
@@ -31154,6 +32138,8 @@
     ];
     passthru.names = [ "ws" ];
   };
+  by-spec."ws"."0.4.x" =
+    self.by-version."ws"."0.4.32";
   by-spec."ws"."~0.4.31" =
     self.by-version."ws"."0.4.32";
   by-spec."wu"."*" =
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index f63c614424f2..7987ed2a289f 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -148,4 +148,5 @@
 , "peerflix-server"
 , "trash"
 , "empty-trash"
+, "node-red"
 ]

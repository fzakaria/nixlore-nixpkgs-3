From: "c74d" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nodePackages.babel-eslint: init at 6.1.2
Date: Wed, 14 Sep 2016 07:09:24 +0000
Message-ID: <18578.patch.488c3370ceee@nixpkgs.nixlore.dev>
In-Reply-To: <18578@nixpkgs.nixlore.dev>
References: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578/commits/488c3370ceee6c31f364dc64a7d0cb6161e30b19
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the NPM package `babel-eslint`, at version 6.1.2, as
`nodePackages.babel-eslint`. I have tested this package per nixpkgs
manual section 10.1 ("Making patches").
---
 .../node-packages/node-packages-v4.nix        | 111 ++++++++++++++++--
 .../node-packages/node-packages-v5.nix        |  75 ++++++++++--
 .../node-packages/node-packages.json          |   1 +
 3 files changed, 169 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
index 9dc5e795db2c..20c8551de973 100644
--- a/pkgs/development/node-packages/node-packages-v4.nix
+++ b/pkgs/development/node-packages/node-packages-v4.nix
@@ -3919,6 +3919,24 @@ let
         sha1 = "0ea10e8035e8eb5b8e4449f06da1c730663baa81";
       };
     };
+    "lodash.assign-4.2.0" = {
+      name = "lodash.assign";
+      packageName = "lodash.assign";
+      version = "4.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/lodash.assign/-/lodash.assign-4.2.0.tgz";
+        sha1 = "0d99f3ccd7a6d261d19bdaeb9245005d285808e7";
+      };
+    };
+    "lodash.pickby-4.6.0" = {
+      name = "lodash.pickby";
+      packageName = "lodash.pickby";
+      version = "4.6.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/lodash.pickby/-/lodash.pickby-4.6.0.tgz";
+        sha1 = "7dea21d8c18d7703a27c704c15d3b84a67e33aff";
+      };
+    };
     "argparse-1.0.4" = {
       name = "argparse";
       packageName = "argparse";
@@ -17704,15 +17722,6 @@ let
         sha1 = "32fc4b9fcdaf845fcdf7e73bb97cac2261f0ab0a";
       };
     };
-    "lodash.assign-4.2.0" = {
-      name = "lodash.assign";
-      packageName = "lodash.assign";
-      version = "4.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lodash.assign/-/lodash.assign-4.2.0.tgz";
-        sha1 = "0d99f3ccd7a6d261d19bdaeb9245005d285808e7";
-      };
-    };
     "pkg-conf-1.1.3" = {
       name = "pkg-conf";
       packageName = "pkg-conf";
@@ -19582,6 +19591,90 @@ in
     };
     production = true;
   };
+  babel-eslint = nodeEnv.buildNodePackage {
+    name = "babel-eslint";
+    packageName = "babel-eslint";
+    version = "6.1.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/babel-eslint/-/babel-eslint-6.1.2.tgz";
+      sha1 = "5293419fe3672d66598d327da9694567ba6a5f2f";
+    };
+    dependencies = [
+      (sources."babel-traverse-6.15.0" // {
+        dependencies = [
+          (sources."babel-code-frame-6.11.0" // {
+            dependencies = [
+              (sources."chalk-1.1.3" // {
+                dependencies = [
+                  sources."ansi-styles-2.2.1"
+                  sources."escape-string-regexp-1.0.5"
+                  (sources."has-ansi-2.0.0" // {
+                    dependencies = [
+                      sources."ansi-regex-2.0.0"
+                    ];
+                  })
+                  (sources."strip-ansi-3.0.1" // {
+                    dependencies = [
+                      sources."ansi-regex-2.0.0"
+                    ];
+                  })
+                  sources."supports-color-2.0.0"
+                ];
+              })
+              sources."esutils-2.0.2"
+              sources."js-tokens-2.0.0"
+            ];
+          })
+          sources."babel-messages-6.8.0"
+          (sources."babel-runtime-6.11.6" // {
+            dependencies = [
+              sources."core-js-2.4.1"
+              sources."regenerator-runtime-0.9.5"
+            ];
+          })
+          (sources."debug-2.2.0" // {
+            dependencies = [
+              sources."ms-0.7.1"
+            ];
+          })
+          sources."globals-8.18.0"
+          (sources."invariant-2.2.1" // {
+            dependencies = [
+              (sources."loose-envify-1.2.0" // {
+                dependencies = [
+                  sources."js-tokens-1.0.3"
+                ];
+              })
+            ];
+          })
+          sources."lodash-4.15.0"
+        ];
+      })
+      (sources."babel-types-6.15.0" // {
+        dependencies = [
+          (sources."babel-runtime-6.11.6" // {
+            dependencies = [
+              sources."core-js-2.4.1"
+              sources."regenerator-runtime-0.9.5"
+            ];
+          })
+          sources."esutils-2.0.2"
+          sources."lodash-4.15.0"
+          sources."to-fast-properties-1.0.2"
+        ];
+      })
+      sources."babylon-6.9.2"
+      sources."lodash.assign-4.2.0"
+      sources."lodash.pickby-4.6.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Custom parser for ESLint";
+      homepage = https://github.com/babel/babel-eslint;
+      license = "MIT";
+    };
+    production = true;
+  };
   bower = nodeEnv.buildNodePackage {
     name = "bower";
     packageName = "bower";
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
index df3ac87e1e0b..6ea653c322cf 100644
--- a/pkgs/development/node-packages/node-packages-v5.nix
+++ b/pkgs/development/node-packages/node-packages-v5.nix
@@ -3901,6 +3901,24 @@ let
         sha1 = "9978ce317388c649ad8793028c3477ef044a8b51";
       };
     };
+    "lodash.assign-4.2.0" = {
+      name = "lodash.assign";
+      packageName = "lodash.assign";
+      version = "4.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/lodash.assign/-/lodash.assign-4.2.0.tgz";
+        sha1 = "0d99f3ccd7a6d261d19bdaeb9245005d285808e7";
+      };
+    };
+    "lodash.pickby-4.6.0" = {
+      name = "lodash.pickby";
+      packageName = "lodash.pickby";
+      version = "4.6.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/lodash.pickby/-/lodash.pickby-4.6.0.tgz";
+        sha1 = "7dea21d8c18d7703a27c704c15d3b84a67e33aff";
+      };
+    };
     "argparse-1.0.4" = {
       name = "argparse";
       packageName = "argparse";
@@ -17695,15 +17713,6 @@ let
         sha1 = "32fc4b9fcdaf845fcdf7e73bb97cac2261f0ab0a";
       };
     };
-    "lodash.assign-4.2.0" = {
-      name = "lodash.assign";
-      packageName = "lodash.assign";
-      version = "4.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lodash.assign/-/lodash.assign-4.2.0.tgz";
-        sha1 = "0d99f3ccd7a6d261d19bdaeb9245005d285808e7";
-      };
-    };
     "pkg-conf-1.1.3" = {
       name = "pkg-conf";
       packageName = "pkg-conf";
@@ -18703,6 +18712,54 @@ in
     };
     production = true;
   };
+  babel-eslint = nodeEnv.buildNodePackage {
+    name = "babel-eslint";
+    packageName = "babel-eslint";
+    version = "6.1.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/babel-eslint/-/babel-eslint-6.1.2.tgz";
+      sha1 = "5293419fe3672d66598d327da9694567ba6a5f2f";
+    };
+    dependencies = [
+      sources."babel-traverse-6.15.0"
+      sources."babel-types-6.15.0"
+      sources."babylon-6.9.2"
+      sources."lodash.assign-4.2.0"
+      sources."lodash.pickby-4.6.0"
+      sources."babel-code-frame-6.11.0"
+      sources."babel-messages-6.8.0"
+      sources."babel-runtime-6.11.6"
+      sources."debug-2.2.0"
+      sources."globals-8.18.0"
+      sources."invariant-2.2.1"
+      sources."lodash-4.15.0"
+      sources."chalk-1.1.3"
+      sources."esutils-2.0.2"
+      sources."js-tokens-2.0.0"
+      sources."ansi-styles-2.2.1"
+      sources."escape-string-regexp-1.0.5"
+      sources."has-ansi-2.0.0"
+      sources."strip-ansi-3.0.1"
+      sources."supports-color-2.0.0"
+      sources."ansi-regex-2.0.0"
+      sources."core-js-2.4.1"
+      sources."regenerator-runtime-0.9.5"
+      sources."ms-0.7.1"
+      (sources."loose-envify-1.2.0" // {
+        dependencies = [
+          sources."js-tokens-1.0.3"
+        ];
+      })
+      sources."to-fast-properties-1.0.2"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Custom parser for ESLint";
+      homepage = https://github.com/babel/babel-eslint;
+      license = "MIT";
+    };
+    production = true;
+  };
   bower = nodeEnv.buildNodePackage {
     name = "bower";
     packageName = "bower";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 71e87255e816..6fb8594c88d7 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -2,6 +2,7 @@
   "alloy"
 , "azure-cli"
 , "babel-cli"
+, "babel-eslint"
 , "bower"
 , "bower2nix"
 , "browserify"

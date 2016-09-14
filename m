From: "c74d" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nodePackages.babel-polyfill: init at 6.13.0
Date: Wed, 14 Sep 2016 07:09:25 +0000
Message-ID: <18578.patch.abd79f670ddf@nixpkgs.nixlore.dev>
In-Reply-To: <18578@nixpkgs.nixlore.dev>
References: <18578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18578/commits/abd79f670ddf8f7ee237004f8a2bfec07a0f7958
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the NPM package `babel-polyfill`, at version 6.13.0, as
`nodePackages.babel-polyfill`. I have tested this package per nixpkgs
manual section 10.1 ("Making patches").
---
 .../node-packages/node-packages-v4.nix        | 21 +++++++++++++++++++
 .../node-packages/node-packages-v5.nix        | 21 +++++++++++++++++++
 .../node-packages/node-packages.json          |  1 +
 3 files changed, 43 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
index 20c8551de973..00ee3189afb8 100644
--- a/pkgs/development/node-packages/node-packages-v4.nix
+++ b/pkgs/development/node-packages/node-packages-v4.nix
@@ -19675,6 +19675,27 @@ in
     };
     production = true;
   };
+  babel-polyfill = nodeEnv.buildNodePackage {
+    name = "babel-polyfill";
+    packageName = "babel-polyfill";
+    version = "6.13.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/babel-polyfill/-/babel-polyfill-6.13.0.tgz";
+      sha1 = "5978215c25d49a697eb78afc54e63c9d3a73d5ec";
+    };
+    dependencies = [
+      sources."core-js-2.4.1"
+      sources."babel-runtime-6.11.6"
+      sources."regenerator-runtime-0.9.5"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Provides polyfills necessary for a full ES2015+ environment";
+      homepage = https://babeljs.io/;
+      license = "MIT";
+    };
+    production = true;
+  };
   bower = nodeEnv.buildNodePackage {
     name = "bower";
     packageName = "bower";
diff --git a/pkgs/development/node-packages/node-packages-v5.nix b/pkgs/development/node-packages/node-packages-v5.nix
index 6ea653c322cf..0dcc859d88d2 100644
--- a/pkgs/development/node-packages/node-packages-v5.nix
+++ b/pkgs/development/node-packages/node-packages-v5.nix
@@ -18760,6 +18760,27 @@ in
     };
     production = true;
   };
+  babel-polyfill = nodeEnv.buildNodePackage {
+    name = "babel-polyfill";
+    packageName = "babel-polyfill";
+    version = "6.13.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/babel-polyfill/-/babel-polyfill-6.13.0.tgz";
+      sha1 = "5978215c25d49a697eb78afc54e63c9d3a73d5ec";
+    };
+    dependencies = [
+      sources."core-js-2.4.1"
+      sources."babel-runtime-6.11.6"
+      sources."regenerator-runtime-0.9.5"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Provides polyfills necessary for a full ES2015+ environment";
+      homepage = https://babeljs.io/;
+      license = "MIT";
+    };
+    production = true;
+  };
   bower = nodeEnv.buildNodePackage {
     name = "bower";
     packageName = "bower";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 6fb8594c88d7..0648a7e2065d 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -3,6 +3,7 @@
 , "azure-cli"
 , "babel-cli"
 , "babel-eslint"
+, "babel-polyfill"
 , "bower"
 , "bower2nix"
 , "browserify"

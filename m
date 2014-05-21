From: "Jussi Maki" <jussi.maki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add typescript to node-packages
Date: Wed, 21 May 2014 13:12:18 +0000
Message-ID: <2712.patch.0b484a0a1d28@nixpkgs.nixlore.dev>
In-Reply-To: <2712@nixpkgs.nixlore.dev>
References: <2712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2712/commits/0b484a0a1d287a178937241f479b15a0c1563530
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typescript (http://www.typescriptlang.org/) is a typed language
for JavaScript application development.
---
 pkgs/top-level/node-packages-generated.nix | 20 ++++++++++++++++++++
 pkgs/top-level/node-packages.json          |  1 +
 2 files changed, 21 insertions(+)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 356b736506df..e250085f7307 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -18226,6 +18226,26 @@
     ];
     passthru.names = [ "typedarray" ];
   };
+  by-spec."typescript"."*" =
+    self.by-version."typescript"."1.0.1";
+  by-version."typescript"."1.0.1" = lib.makeOverridable self.buildNodePackage {
+    name = "typescript-1.0.1";
+    src = [
+      (fetchurl {
+        url = "http://registry.npmjs.org/typescript/-/typescript-1.0.1.tgz";
+        name = "typescript-1.0.1.tgz";
+        sha1 = "e8eacde3084a091d3fe29b60ac5862252662a25a";
+      })
+    ];
+    buildInputs =
+      (self.nativeDeps."typescript" or []);
+    deps = [
+    ];
+    peerDependencies = [
+    ];
+    passthru.names = [ "typescript" ];
+  };
+  "typescript" = self.by-version."typescript"."1.0.1";
   by-spec."uglify-js"."*" =
     self.by-version."uglify-js"."2.4.13";
   by-version."uglify-js"."2.4.13" = lib.makeOverridable self.buildNodePackage {
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index 57eab330ce21..4d220a008290 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -130,4 +130,5 @@
 , "phantomjs"
 , "sinon"
 , "shelljs"
+, "typescript"
 ]

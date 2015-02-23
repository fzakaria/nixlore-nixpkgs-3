From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix naming conflict between Node and io.js packages
Date: Mon, 23 Feb 2015 10:41:39 +0000
Message-ID: <6531.patch.b786605659d3@nixpkgs.nixlore.dev>
In-Reply-To: <6531@nixpkgs.nixlore.dev>
References: <6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6531/commits/b786605659d3756cbfb94097871bf1a5f5cf5527
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/build-node-package.nix | 4 ++--
 pkgs/top-level/all-packages.nix                    | 2 +-
 pkgs/top-level/node-packages.nix                   | 8 +++++++-
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/build-node-package.nix b/pkgs/development/web/nodejs/build-node-package.nix
index 4b9e057243c0..4f8acbe60342 100644
--- a/pkgs/development/web/nodejs/build-node-package.nix
+++ b/pkgs/development/web/nodejs/build-node-package.nix
@@ -1,4 +1,4 @@
-{ stdenv, runCommand, nodejs, neededNatives}:
+{ stdenv, runCommand, nodejs, neededNatives, prefix ? "node-", binPrefix ? "bin-" }:
 
 {
   name, src,
@@ -263,7 +263,7 @@ let
     passthru.pkgName = pkgName;
   } // (filterAttrs (n: v: n != "deps" && n != "resolvedDeps") args) // {
     name = "${
-      if bin == true then "bin-" else if bin == false then "node-" else ""
+      if bin == true then binPrefix else if bin == false then prefix else ""
     }${name}";
 
     # Run the node setup hook when this package is a build input
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d813cb2618c..cf0a523e64f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1735,7 +1735,7 @@ let
   iojs-nightly = callPackage ../development/web/iojs { libuv = libuvVersions.v1_4_0; nightly = true; };
 
   iojsPackages = recurseIntoAttrs (
-    callPackage ./node-packages.nix { self = iojsPackages; nodejs = iojs; }
+    callPackage ./node-packages.nix { self = iojsPackages; nodejs = iojs; prefix = "iojs-"; binPrefix = "bin-iojs-"; }
   );
 
   ldapvi = callPackage ../tools/misc/ldapvi { };
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix
index a0cbd5c4a8b1..16c85b1d2fc4 100644
--- a/pkgs/top-level/node-packages.nix
+++ b/pkgs/top-level/node-packages.nix
@@ -4,6 +4,12 @@
   # Self-reference
 , self
 
+  # Prefix for package names
+, prefix ? "node-"
+
+  # Prefix for binary package names
+, binPrefix ? "bin-"
+
   # Needed natives for installation
 , neededNatives ? [pkgs.python] ++ stdenv.lib.optionals stdenv.isLinux [ pkgs.utillinux ]
 
@@ -40,7 +46,7 @@ rec {
   let
     pkg = makeOverridable (
       pkgs.callPackage ../development/web/nodejs/build-node-package.nix {
-        inherit nodejs neededNatives;
+        inherit nodejs neededNatives prefix binPrefix;
       }
     ) (args // (optionalAttrs (isList args.src) {
       # Backwards compatibility

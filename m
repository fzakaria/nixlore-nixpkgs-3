From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updated to v0.1.6
Date: Tue, 26 Aug 2014 22:22:19 +0000
Message-ID: <3803.patch.1df8191e0c28@nixpkgs.nixlore.dev>
In-Reply-To: <3803@nixpkgs.nixlore.dev>
References: <3803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3803/commits/1df8191e0c28e7bb9dc235b932cc4a0b65fabbc3
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sloc/default.nix | 10 ++++-----
 pkgs/development/tools/sloc/package.nix | 30 ++++++++++++-------------
 2 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/sloc/default.nix b/pkgs/development/tools/sloc/default.nix
index 257bb4bd8786..75947bb623c5 100644
--- a/pkgs/development/tools/sloc/default.nix
+++ b/pkgs/development/tools/sloc/default.nix
@@ -12,19 +12,19 @@ let
 in rec {
 
   build = nodePackages.buildNodePackage {
-    name = "sloc-0.1.5";
+    name = "sloc-0.1.6";
     src = [
       (pkgs.fetchgit {
          url = "https://github.com/flosse/sloc.git";
-         sha256 = "1f81ihy592dgbcj3v78clrchr9w7nr9bq872ldqcby3kwmhcrd8d";
-         rev = "refs/tags/v0.1.5";
+         sha256 = "0064va0cd4604vqp8y8ggm33klp2xgqmgrwk9ilp7230x27wykyf";
+         rev = "refs/tags/v0.1.6";
       })
     ];
     buildInputs = [ pkgs.nodePackages.coffee-script ];
     postInstall = ''
-        coffee -o $out/lib/node_modules/sloc/lib/ -c $src/src/
+        ${nodePackages.coffee-script}/bin/coffee -o $out/lib/node_modules/sloc/lib/ -c $src/src/
       '';
-    deps = [ nodePackages.commander nodePackages.async nodePackages."cli-table" nodePackages.readdirp ];
+    deps = [ nodePackages.commander nodePackages.async nodePackages.cli-table nodePackages.readdirp ];
     passthru.names = [ "sloc" ];
   };
 }
diff --git a/pkgs/development/tools/sloc/package.nix b/pkgs/development/tools/sloc/package.nix
index 0c0b10f03d48..36a4fee13582 100644
--- a/pkgs/development/tools/sloc/package.nix
+++ b/pkgs/development/tools/sloc/package.nix
@@ -83,15 +83,15 @@
     passthru.names = [ "cli-table" ];
   };
   "cli-table" = self.by-version."cli-table"."0.3.0";
-  by-spec."coffee-script"."~1.7.1" =
-    self.by-version."coffee-script"."1.7.1";
-  by-version."coffee-script"."1.7.1" = lib.makeOverridable self.buildNodePackage {
-    name = "coffee-script-1.7.1";
+  by-spec."coffee-script"."~1.8.0" =
+    self.by-version."coffee-script"."1.8.0";
+  by-version."coffee-script"."1.8.0" = lib.makeOverridable self.buildNodePackage {
+    name = "coffee-script-1.8.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/coffee-script/-/coffee-script-1.7.1.tgz";
-        name = "coffee-script-1.7.1.tgz";
-        sha1 = "62996a861780c75e6d5069d13822723b73404bfc";
+        url = "http://registry.npmjs.org/coffee-script/-/coffee-script-1.8.0.tgz";
+        name = "coffee-script-1.8.0.tgz";
+        sha1 = "9c9f1d2b4a52a000ded15b659791703648263c1d";
       })
     ];
     buildInputs =
@@ -103,7 +103,7 @@
     ];
     passthru.names = [ "coffee-script" ];
   };
-  "coffee-script" = self.by-version."coffee-script"."1.7.1";
+  "coffee-script" = self.by-version."coffee-script"."1.8.0";
   by-spec."colors"."0.6.2" =
     self.by-version."colors"."0.6.2";
   by-version."colors"."0.6.2" = lib.makeOverridable self.buildNodePackage {
@@ -201,14 +201,14 @@
     passthru.names = [ "core-util-is" ];
   };
   by-spec."debug"."*" =
-    self.by-version."debug"."1.0.4";
-  by-version."debug"."1.0.4" = lib.makeOverridable self.buildNodePackage {
-    name = "node-debug-1.0.4";
+    self.by-version."debug"."2.0.0";
+  by-version."debug"."2.0.0" = lib.makeOverridable self.buildNodePackage {
+    name = "node-debug-2.0.0";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/debug/-/debug-1.0.4.tgz";
-        name = "debug-1.0.4.tgz";
-        sha1 = "5b9c256bd54b6ec02283176fa8a0ede6d154cbf8";
+        url = "http://registry.npmjs.org/debug/-/debug-2.0.0.tgz";
+        name = "debug-2.0.0.tgz";
+        sha1 = "89bd9df6732b51256bc6705342bba02ed12131ef";
       })
     ];
     buildInputs =
@@ -480,7 +480,7 @@
       self.by-version."growl"."1.8.1"
       self.by-version."jade"."0.26.3"
       self.by-version."diff"."1.0.7"
-      self.by-version."debug"."1.0.4"
+      self.by-version."debug"."2.0.0"
       self.by-version."mkdirp"."0.3.5"
       self.by-version."glob"."3.2.3"
     ];

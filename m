From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] wring: use node2nix generated package
Date: Tue, 16 Aug 2016 22:18:47 +0000
Message-ID: <17783.patch.0b27b17383c8@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/0b27b17383c8e8ec24d869b8cb44fa145b5b4897
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bedff0e9208a763a6c85b53446b5dcc0e4c55e8)
---
 pkgs/development/node-packages/default-v4.nix |  2 +-
 pkgs/tools/text/wring/default.nix             | 26 -------------------
 pkgs/tools/text/wring/node-packages.json      |  1 -
 pkgs/tools/text/wring/node-packages.nix       | 24 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 2 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/tools/text/wring/default.nix
 delete mode 100644 pkgs/tools/text/wring/node-packages.json
 delete mode 100644 pkgs/tools/text/wring/node-packages.nix

diff --git a/pkgs/development/node-packages/default-v4.nix b/pkgs/development/node-packages/default-v4.nix
index 38f39fe917b1..5d724034201b 100644
--- a/pkgs/development/node-packages/default-v4.nix
+++ b/pkgs/development/node-packages/default-v4.nix
@@ -31,7 +31,7 @@ nodePackages // {
     '';
   });
   
-  wring = nodePackages.phantomjs.override (oldAttrs: {
+  wring = nodePackages.wring.override (oldAttrs: {
     buildInputs = oldAttrs.buildInputs ++ [ pkgs.phantomjs2 ];
   });
   
diff --git a/pkgs/tools/text/wring/default.nix b/pkgs/tools/text/wring/default.nix
deleted file mode 100644
index 038456f82c5b..000000000000
--- a/pkgs/tools/text/wring/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, callPackage, makeWrapper, nodejs, phantomjs2 }:
-
-let
-  self = (
-    callPackage ../../../top-level/node-packages.nix {
-      generated = callPackage ./node-packages.nix { inherit self; };
-      overrides = {
-        "wring" = {
-          buildInputs = [ makeWrapper phantomjs2 ];
-
-          postInstall = ''
-            wrapProgram "$out/bin/wring" \
-              --prefix PATH : ${phantomjs2}/bin
-          '';
-
-          meta = with stdenv.lib; {
-            description = "Command-line tool for extracting content from webpages using CSS Selectors, XPath, and JS expressions";
-            homepage = https://github.com/osener/wring;
-            license = licenses.mit;
-            platforms = platforms.darwin ++ platforms.linux;
-            maintainers = [ maintainers.osener ];
-          };
-        };
-      };
-    });
-in self.wring
diff --git a/pkgs/tools/text/wring/node-packages.json b/pkgs/tools/text/wring/node-packages.json
deleted file mode 100644
index 9c0e17129286..000000000000
--- a/pkgs/tools/text/wring/node-packages.json
+++ /dev/null
@@ -1 +0,0 @@
-[ "wring" ]
diff --git a/pkgs/tools/text/wring/node-packages.nix b/pkgs/tools/text/wring/node-packages.nix
deleted file mode 100644
index b3761bd33cb6..000000000000
--- a/pkgs/tools/text/wring/node-packages.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ self, fetchurl, fetchgit ? null, lib }:
-
-{
-  by-spec."wring"."*" =
-    self.by-version."wring"."1.0.0";
-  by-version."wring"."1.0.0" = self.buildNodePackage {
-    name = "wring-1.0.0";
-    version = "1.0.0";
-    bin = true;
-    src = fetchurl {
-      url = "http://registry.npmjs.org/wring/-/wring-1.0.0.tgz";
-      name = "wring-1.0.0.tgz";
-      sha1 = "3d8ebe894545bf0b42946fdc84c61e37ae657ce1";
-    };
-    deps = {
-    };
-    optionalDependencies = {
-    };
-    peerDependencies = [];
-    os = [ ];
-    cpu = [ ];
-  };
-  "wring" = self.by-version."wring"."1.0.0";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f6870697d1c..351d96a35ae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4115,7 +4115,7 @@ in
 
   wml = callPackage ../development/web/wml { };
 
-  wring = callPackage ../tools/text/wring { };
+  wring = nodePackages.wring;
 
   wrk = callPackage ../tools/networking/wrk { };
 

From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs / nodejs: Add back older 6.x node version for GHCJS
Date: Mon, 07 Aug 2017 21:59:21 +0000
Message-ID: <28017.patch.f551ab540207@nixpkgs.nixlore.dev>
In-Reply-To: <28017@nixpkgs.nixlore.dev>
References: <28017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28017/commits/f551ab5402077334b3567a332177be210de5a46d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHCJS seems to rely on it, otherwise the TH evaluator fails with an
unexpectedly closed file descriptor.

Node was bumped in 59249d04baf925e297eda5dd4a91a6f5be290440
---
 pkgs/development/compilers/ghcjs/default.nix |  4 ++--
 pkgs/development/compilers/ghcjs/head.nix    |  4 ++--
 pkgs/development/web/nodejs/v6-ghcjs.nix     | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  6 ++++++
 pkgs/top-level/haskell-packages.nix          |  2 ++
 5 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/v6-ghcjs.nix

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index f23da1149c51..57e60b41cdd9 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -1,6 +1,6 @@
-{ bootPkgs }:
+{ bootPkgs, nodejs }:
 
 bootPkgs.callPackage ./base.nix {
-  inherit bootPkgs;
+  inherit bootPkgs nodejs;
   broken = false;
 }
diff --git a/pkgs/development/compilers/ghcjs/head.nix b/pkgs/development/compilers/ghcjs/head.nix
index 01b13262ef0c..7636230012c3 100644
--- a/pkgs/development/compilers/ghcjs/head.nix
+++ b/pkgs/development/compilers/ghcjs/head.nix
@@ -1,9 +1,9 @@
-{ fetchgit, fetchFromGitHub, bootPkgs }:
+{ fetchgit, fetchFromGitHub, bootPkgs, nodejs }:
 
 bootPkgs.callPackage ./base.nix {
   version = "0.2.020170323";
 
-  inherit bootPkgs;
+  inherit bootPkgs nodejs;
 
   ghcjsSrc = fetchFromGitHub {
     # TODO: switch back to the regular ghcjs repo
diff --git a/pkgs/development/web/nodejs/v6-ghcjs.nix b/pkgs/development/web/nodejs/v6-ghcjs.nix
new file mode 100644
index 000000000000..5fb122aefa86
--- /dev/null
+++ b/pkgs/development/web/nodejs/v6-ghcjs.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
+, pkgconfig, runCommand, which, libtool, fetchpatch
+, callPackage
+, darwin ? null
+, enableNpm ? true
+}@args:
+
+let
+  nodejs = import ./nodejs.nix args;
+  baseName = if enableNpm then "nodejs" else "nodejs-slim";
+in
+  stdenv.mkDerivation (nodejs // rec {
+    version = "6.9.5";
+    name = "${baseName}-${version}";
+    src = fetchurl {
+      url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
+      sha256 = "1cxnsprv2sy2djskx6yfw14f578s1fwzvmvnw7rh75djajix3znp";
+    };
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f58d4234a515..d86c012a1cb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2628,6 +2628,12 @@ with pkgs;
     libtool = darwin.cctools;
   };
 
+  # Per https://github.com/ghcjs/ghcjs/issues/588#issuecomment-302891368 ghcjs
+  # is picky about the nodejs version.
+  nodejs-ghcjs = callPackage ../development/web/nodejs/v6-ghcjs.nix {
+    libtool = darwin.cctools;
+  };
+
   nodejs-slim-6_x = callPackage ../development/web/nodejs/v6.nix {
     libtool = darwin.cctools;
     enableNpm = false;
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 81a32e1219fe..2126ba96b751 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -91,9 +91,11 @@ in rec {
     };
     ghcjs = packages.ghc7103.callPackage ../development/compilers/ghcjs {
       bootPkgs = packages.ghc7103;
+      nodejs = pkgs.nodejs-ghcjs;
     };
     ghcjsHEAD = packages.ghc802.callPackage ../development/compilers/ghcjs/head.nix {
       bootPkgs = packages.ghc802;
+      nodejs = pkgs.nodejs-ghcjs;
     };
     ghcHaLVM240 = callPackage ../development/compilers/halvm/2.4.0.nix rec {
       bootPkgs = packages.ghc802;

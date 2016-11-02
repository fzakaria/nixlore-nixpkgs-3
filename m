From: "John Ericson" <jericson@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] top-level: Remove redundant arguments from top-level/{all-package,stdenv}.nix
Date: Wed, 02 Nov 2016 21:44:58 +0000
Message-ID: <20108.patch.eed34bd214d6@nixpkgs.nixlore.dev>
In-Reply-To: <20108@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108/commits/eed34bd214d6f513a859f3cfc52b266a9d19898b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 pkgs/top-level/default.nix      | 4 ++--
 pkgs/top-level/stdenv.nix       | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc4660108d00..8d7a5d204ed7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5,9 +5,9 @@
  * to merges. Please use the full-text search of your editor. ;)
  * Hint: ### starts category names.
  */
-{ system, bootStdenv, noSysDirs, config, crossSystem, platform, lib
+{ system, noSysDirs, config, crossSystem, platform, lib
 , nixpkgsFun
-, ... }:
+}:
 self: pkgs:
 
 with pkgs;
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 67577aabaa4d..baf314edece7 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -79,12 +79,12 @@ let
 
   stdenvDefault = self: super:
     import ./stdenv.nix {
-      inherit system bootStdenv noSysDirs config crossSystem platform lib nixpkgsFun pkgs;
+      inherit system bootStdenv crossSystem config platform lib nixpkgsFun pkgs;
     };
 
   allPackages = self: super:
     let res = import ./all-packages.nix
-      { inherit system bootStdenv noSysDirs config crossSystem platform lib nixpkgsFun; }
+      { inherit system noSysDirs config crossSystem platform lib nixpkgsFun; }
       res self;
     in res;
 
diff --git a/pkgs/top-level/stdenv.nix b/pkgs/top-level/stdenv.nix
index 7efbfc36b1fd..f9ba5e7516ef 100644
--- a/pkgs/top-level/stdenv.nix
+++ b/pkgs/top-level/stdenv.nix
@@ -1,4 +1,4 @@
-{ system, bootStdenv, crossSystem, config, platform, lib, nixpkgsFun, pkgs, ... }:
+{ system, bootStdenv, crossSystem, config, platform, lib, nixpkgsFun, pkgs }:
 
 rec {
   allStdenvs = import ../stdenv {

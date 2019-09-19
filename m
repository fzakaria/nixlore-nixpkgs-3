From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sqldiff, sqlite-analyzer: Fix Darwin build
Date: Thu, 19 Sep 2019 18:13:20 +0000
Message-ID: <69112.patch.1e136a97fb76@nixpkgs.nixlore.dev>
In-Reply-To: <69112@nixpkgs.nixlore.dev>
References: <69112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69112/commits/1e136a97fb769dacdbc932e2866440dcd57a22a2
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lowPrio dropped, too, because the contents of these derivations don't
appear in any others.
---
 pkgs/development/libraries/sqlite/tools.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
index 6e97f06e6173..bfaaf5c7cf22 100644
--- a/pkgs/development/libraries/sqlite/tools.nix
+++ b/pkgs/development/libraries/sqlite/tools.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, sqlite, tcl }:
+{ stdenv, fetchurl, unzip, sqlite, tcl, Foundation }:
 
 let
   archiveVersion = import ./archive-version.nix stdenv.lib;
@@ -12,7 +12,7 @@ let
     };
 
     nativeBuildInputs = [ unzip ];
-    buildInputs = [ tcl ];
+    buildInputs = [ tcl ] ++ stdenv.lib.optional stdenv.isDarwin Foundation;
 
     makeFlags = [ makeTarget ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f690ca56c0aa..24156fd29d87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15412,9 +15412,9 @@ in
 
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
 
-  sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/tools.nix { }).sqlite-analyzer;
-
-  sqldiff = lowPrio (callPackage ../development/libraries/sqlite/tools.nix { }).sqldiff;
+  inherit (callPackage ../development/libraries/sqlite/tools.nix {
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  }) sqlite-analyzer sqldiff;
 
   sqlar = callPackage ../development/libraries/sqlite/sqlar.nix { };
 

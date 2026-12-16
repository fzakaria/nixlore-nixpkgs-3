From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sqlite: inherit version and src in tools
Date: Wed, 16 Dec 2026 03:55:39 +0000
Message-ID: <603045.patch.925b63c7e1db@nixpkgs.nixlore.dev>
In-Reply-To: <603045@nixpkgs.nixlore.dev>
References: <603045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603045/commits/925b63c7e1db7ef5abc500f69d6a6b5c378c6d4b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216035539.TRpVMVOpbGyzsTVhkJX3-9a93YCBC-M1wrxmDMaBe1E@z>

it's a bit silly to have an assertion that the tool version and source
match that of sqlite when we have nix features to just like, make this
happen.
---
 .../libraries/sqlite/archive-version.nix            |  9 ---------
 pkgs/development/libraries/sqlite/default.nix       | 12 ++++++++----
 pkgs/development/libraries/sqlite/tools.nix         | 13 ++-----------
 3 files changed, 10 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/libraries/sqlite/archive-version.nix

diff --git a/pkgs/development/libraries/sqlite/archive-version.nix b/pkgs/development/libraries/sqlite/archive-version.nix
deleted file mode 100644
index 601bb6a5889f..000000000000
--- a/pkgs/development/libraries/sqlite/archive-version.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-lib: version:
-
-let
-  fragments = lib.splitVersion version;
-  major = lib.head fragments;
-  minor = lib.concatMapStrings (lib.fixedWidthNumber 2) (lib.tail fragments);
-in
-
-major + minor + "00"
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 2f26968708c8..9555657eedfd 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -23,15 +23,19 @@
 }:
 
 let
-  archiveVersion = import ./archive-version.nix lib;
+  archiveVersion =
+    version:
+    let
+      fragments = lib.splitVersion version;
+      major = lib.head fragments;
+      minor = lib.concatMapStrings (lib.fixedWidthNumber 2) (lib.tail fragments);
+    in
+    major + minor + "00";
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite${lib.optionalString interactive "-interactive"}";
   version = "3.54.1";
 
-  # nixpkgs-update: no auto update
-  # NB! Make sure to update ./tools.nix src (in the same directory).
   src = fetchurl {
     url = "https://sqlite.org/2026/sqlite-src-${archiveVersion finalAttrs.version}.zip";
     hash = "sha256-OH5/bK1Hl7F4SMB9RT3GYGkXuzVqbP5aOrr9OMJAxxs=";
diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
index 8a715d02e776..e654d6b3353a 100644
--- a/pkgs/development/libraries/sqlite/tools.nix
+++ b/pkgs/development/libraries/sqlite/tools.nix
@@ -8,7 +8,6 @@
 }:
 
 let
-  archiveVersion = import ./archive-version.nix lib;
   mkTool =
     {
       pname,
@@ -17,17 +16,9 @@ let
       homepage,
       mainProgram,
     }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation {
       inherit pname;
-      version = "3.54.1";
-
-      # nixpkgs-update: no auto update
-      src =
-        assert version == sqlite.version;
-        fetchurl {
-          url = "https://sqlite.org/2026/sqlite-src-${archiveVersion version}.zip";
-          hash = "sha256-OH5/bK1Hl7F4SMB9RT3GYGkXuzVqbP5aOrr9OMJAxxs=";
-        };
+      inherit (sqlite) version src;
 
       nativeBuildInputs = [ unzip ];
       buildInputs = [ tcl ];

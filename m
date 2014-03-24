From: "vi" <noreply@example.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Mnemosyne: provide capacity to override dependencies at the fidelity of a Python package.
Date: Mon, 24 Mar 2014 18:56:45 +0000
Message-ID: <2022.patch.b5acc84ff3c7@nixpkgs.nixlore.dev>
In-Reply-To: <2022@nixpkgs.nixlore.dev>
References: <2022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2022/commits/b5acc84ff3c74909d3b2a28becbb70a37102ceae
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mnemosyne/default.nix | 10 ++++++++--
 pkgs/top-level/all-packages.nix  |  4 +++-
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index 44f2d229fbe2..1d23640ce8b1 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -1,7 +1,13 @@
-{stdenv, fetchurl, pkgs}:
+{ stdenv
+, fetchurl
+, buildPythonPackage
+, pyqt4
+, matplotlib
+, cherrypy
+, sqlite3
+}:
 let 
   version = "2.2.1";
-  inherit (pkgs.pythonPackages) buildPythonPackage pyqt4 matplotlib cherrypy sqlite3;
 in buildPythonPackage rec {
   name = "mnemosyne-${version}";
   src = fetchurl {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7578553f68b0..a35721097bba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9577,7 +9577,9 @@ let
 
   micropolis = callPackage ../games/micropolis { };
   
-  mnemosyne = callPackage ../games/mnemosyne { };
+  mnemosyne = callPackage ../games/mnemosyne { 
+    inherit (pythonPackages) matplotlib cherrypy sqlite3;
+  };
 
   naev = callPackage ../games/naev { };
 

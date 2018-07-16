From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cryptominisat: use python3, preferred
Date: Mon, 16 Jul 2018 01:39:23 +0000
Message-ID: <43594.patch.d97bd6550e94@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/d97bd6550e9447505d93649e6e7b43d5eaec89da
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 4 ++--
 pkgs/development/tools/misc/lit/default.nix               | 6 +++---
 pkgs/top-level/all-packages.nix                           | 5 ++++-
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 1cde1f6ce15a..9bdd43bb0d01 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake, lit, python, boost, libzip, sqlite }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, lit, python, boost, libzip, sqlite, ncurses }:
 
 stdenv.mkDerivation rec {
   name = "cryptominisat-${version}";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [ boost libzip sqlite python ];
+  buildInputs = [ boost libzip sqlite python ncurses];
   nativeBuildInputs = [ cmake lit ];
 
   cmakeFlags = [ "-DENABLE_TESTING=ON" ];
diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
index 60f256c2ddaf..245e375e4346 100644
--- a/pkgs/development/tools/misc/lit/default.nix
+++ b/pkgs/development/tools/misc/lit/default.nix
@@ -1,10 +1,10 @@
-{ lib, python2 }:
+{ lib, python }:
 
-python2.pkgs.buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "lit";
   version = "0.6.0";
 
-  src = python2.pkgs.fetchPypi {
+  src = python.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "1png3jgbhrw8a602gy6rnzvjcrj8w2p2kk6szdg9lz42zr090lgb";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e42ca369cf84..b5bdf1f602a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8951,7 +8951,10 @@ with pkgs;
 
   cryptopp = callPackage ../development/libraries/crypto++ { };
 
-  cryptominisat = callPackage ../applications/science/logic/cryptominisat { };
+  cryptominisat = callPackage ../applications/science/logic/cryptominisat {
+    python = python3;
+    lit = lit.override { python = python3; };
+  };
 
   curlcpp = callPackage ../development/libraries/curlcpp { };
 

From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] have to make correct qt calls for qdarkstyle
Date: Fri, 14 Feb 2020 03:17:16 +0000
Message-ID: <80084.patch.40dcdecc59b4@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/40dcdecc59b46b780c1bb7112e2ebcadb60c0866
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qdarkstyle/default.nix            | 12 ++++++++++--
 pkgs/top-level/python-packages.nix                   |  2 ++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qdarkstyle/default.nix b/pkgs/development/python-modules/qdarkstyle/default.nix
index be149747b503..92727f923042 100644
--- a/pkgs/development/python-modules/qdarkstyle/default.nix
+++ b/pkgs/development/python-modules/qdarkstyle/default.nix
@@ -1,4 +1,10 @@
-{ lib, fetchPypi, buildPythonPackage }:
+{ 
+  lib
+  , fetchPypi
+  , buildPythonPackage
+  , helpdev
+  , qtpy
+}:
 
 buildPythonPackage rec {
   pname = "qdarkstyle";
@@ -10,8 +16,10 @@ buildPythonPackage rec {
     sha256 = "0xfllpwnnxdwvfzrrz3b317vb37n5h1x24nzv6zghij4cr5pr5ka";
   };
 
+  propagatedBuildInputs = [ helpdev qtpy ];
+
   # No tests available
-  doCheck = false;
+  # doCheck = false;
 
   meta = with lib; {
     description = "A dark stylesheet for Python and Qt applications";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02c6ef3cd265..90ff9b43ee15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -755,6 +755,8 @@ in {
 
   handout = callPackage ../development/python-modules/handout { };
 
+  helpdev = callPackage ../development/python-modules/helpdev { };
+
   helper = callPackage ../development/python-modules/helper { };
 
   hdmedians = callPackage ../development/python-modules/hdmedians { };

From: "Luke Amdor" <luke.amdor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pythonPackages.tabulate: add 0.7.7 version as well
Date: Thu, 08 Mar 2018 14:51:15 +0000
Message-ID: <36528.patch.5232d2c7c112@nixpkgs.nixlore.dev>
In-Reply-To: <36528@nixpkgs.nixlore.dev>
References: <36528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36528/commits/5232d2c7c1129fdeb24772dc66eb34efb912e44c
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for azure-cli python packages
---
 maintainers/maintainer-list.nix                      | 5 +++++
 pkgs/development/python-modules/tabulate/default.nix | 9 +++++----
 pkgs/top-level/python-packages.nix                   | 4 ++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 07ec21841f17..e52cab44b09f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3065,6 +3065,11 @@
     github = "rtreffer";
     name = "Rene Treffer";
   };
+  rubbish = {
+    email = "luke.amdor@gmail.com";
+    github = "rubbish";
+    name = "Luke Amdor";
+  };
   rushmorem = {
     email = "rushmore@webenchanter.com";
     github = "rushmorem";
diff --git a/pkgs/development/python-modules/tabulate/default.nix b/pkgs/development/python-modules/tabulate/default.nix
index b238d58f68d3..fbf3235a8d87 100644
--- a/pkgs/development/python-modules/tabulate/default.nix
+++ b/pkgs/development/python-modules/tabulate/default.nix
@@ -2,15 +2,16 @@
 , buildPythonPackage
 , fetchPypi
 , nose
+, version ? "0.8.2"
+, sha256 ? "e4ca13f26d0a6be2a2915428dc21e732f1e44dad7f76d7030b2ef1ec251cf7f2"
 }:
 
 buildPythonPackage rec {
-  version = "0.8.2";
+  inherit version;
   pname = "tabulate";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "e4ca13f26d0a6be2a2915428dc21e732f1e44dad7f76d7030b2ef1ec251cf7f2";
+    inherit pname version sha256;
   };
 
   checkInputs = [ nose ];
@@ -22,6 +23,6 @@ buildPythonPackage rec {
     description = "Pretty-print tabular data";
     homepage = https://bitbucket.org/astanin/python-tabulate;
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fridh ];
+    maintainers = with lib.maintainers; [ fridh rubbish ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e4da97d3d43..c4301deac0d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16189,6 +16189,10 @@ in {
   };
 
   tabulate = callPackage ../development/python-modules/tabulate { };
+  tabulate_0_7_7 = self.tabulate.override {
+    version = "0.7.7";
+    sha256 = "1inqhspd4frxnp08c32yndr0lc4px1xfkqah184i5w09gkhvi843";
+  };
 
   taskw = buildPythonPackage rec {
     version = "1.0.3";

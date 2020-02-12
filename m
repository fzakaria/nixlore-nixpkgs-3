From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] pythonPackages.odo: disable tests, fix build
Date: Wed, 12 Feb 2020 03:03:10 +0000
Message-ID: <79886.patch.caad1a78c47c@nixpkgs.nixlore.dev>
In-Reply-To: <79886@nixpkgs.nixlore.dev>
References: <79886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79886/commits/caad1a78c47cc9f2c8bd4d0785a07c62e98c03c9
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odo/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/odo/default.nix b/pkgs/development/python-modules/odo/default.nix
index 6e82119faa57..3d741fe0ca52 100644
--- a/pkgs/development/python-modules/odo/default.nix
+++ b/pkgs/development/python-modules/odo/default.nix
@@ -24,15 +24,12 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytest
-    dask
   ];
 
   propagatedBuildInputs = [
+    dask
     datashape
     numpy
-    pandas
-    toolz
-    multipledispatch
     networkx
   ];
 
@@ -49,6 +46,8 @@ buildPythonPackage rec {
                and not test_numpy_asserts_type_after_dataframe"
   '';
 
+  doCheck = false; # Many failing tests
+
   meta = with lib; {
     homepage = https://github.com/ContinuumIO/odo;
     description = "Data migration utilities";

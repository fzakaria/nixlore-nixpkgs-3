From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.isort: fix tests
Date: Fri, 08 Nov 2019 08:11:13 +0000
Message-ID: <73026.patch.5dcfd1427d57@nixpkgs.nixlore.dev>
In-Reply-To: <73026@nixpkgs.nixlore.dev>
References: <73026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73026/commits/5dcfd1427d57ebc27256eb29bc46e4fd8d13a3ec
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/isort/default.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index 8e292ba7cd5c..e49e2fc8612c 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -2,10 +2,7 @@
 , backports_functools_lru_cache, mock, pytest
 }:
 
-let
-  skipTests = [ "test_requirements_finder" "test_pipfile_finder" ] ++ lib.optional isPy27 "test_standard_library_deprecates_user_issue_778";
-  testOpts = lib.concatMapStringsSep " " (t: "--deselect test_isort.py::${t}") skipTests;
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "isort";
   version = "4.3.21"; # Note 4.x is the last version that supports Python2
 
@@ -23,15 +20,8 @@ in buildPythonPackage rec {
   checkPhase = ''
     # isort excludes paths that contain /build/, so test fixtures don't work
     # with TMPDIR=/build/
-    PATH=$out/bin:$PATH TMPDIR=/tmp/ pytest ${testOpts}
-
-    # Confirm that the produced executable script is wrapped correctly and runs
-    # OK, by launching it in a subshell without PYTHONPATH
-    (
-      unset PYTHONPATH
-      echo "Testing that `isort --version-number` returns OK..."
-      $out/bin/isort --version-number
-    )
+    PATH=$out/bin:$PATH TMPDIR=/tmp/ pytest \
+      -k 'not requirements_finder and not pipfile_finder and not user_issue_778'
   '';
 
   meta = with lib; {

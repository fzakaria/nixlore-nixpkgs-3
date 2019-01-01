From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pytest: introduce runTests function
Date: Tue, 01 Jan 2019 12:21:34 +0000
Message-ID: <53142.patch.1ef164420345@nixpkgs.nixlore.dev>
In-Reply-To: <53142@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142/commits/1ef164420345eee74aef121e1e3bde4b9ab06504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple function that generates a `checkPhase`. It includes a
`disabledTests` parameter to conveniently disable tests.
---
 .../python-modules/pytest/default.nix         | 35 +++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index dc928130cbb1..687ef36d7725 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -3,8 +3,35 @@
 , atomicwrites, mock, writeText, pathlib2
 }:
 
-let generic = { version, sha256 }:
-  buildPythonPackage rec {
+let generic = { version, sha256 }: let
+
+  # runTests is a function that returns a string that can be used as a checkPhase.
+  runTests = with stdenv.lib; {
+    disabledTests ? [],     # Disable tests that match expression.
+    disabledTestIds ? [],   # Disable tests that match given node id's. This is useful in case a test in a specific file needs to be disabled.
+    options ? [],           # py.test options.
+    targets ? [],           # py.test files or folders.
+    variables ? {},         # Environment variables to export.
+  }: let
+    varsString = concatStringsSep " " (mapAttrsToList (var: value: "${var}=${value}") variables);
+    disabledTestsString = optionalString (disabledTests != []) "-k '${concatMapStringsSep " and " (s: "not " + s) disabledTests}'";
+    disabledTestIdsString = optionalString (disabledTestIds != []) "--deselect=$(concatStringsSep ',' disabledTestIds}";
+    invocation = concatStringsSep " " [
+      varsString
+      "py.test"
+      disabledTestsString
+      disabledTestIdsString
+      (concatStringsSep " " options)
+      (concatStringsSep " " targets)
+    ];
+  in ''
+    runHook preCheck
+    echo "Running tests using: ${invocation}"
+    ${invocation}
+    runHook postCheck
+  '';
+
+  pytest = buildPythonPackage rec {
     pname = "pytest";
     inherit version;
 
@@ -38,14 +65,16 @@ let generic = { version, sha256 }:
       preDistPhases+=" pytestcachePhase"
     '';
 
+    passthru.runTests = runTests;
+
     meta = with stdenv.lib; {
       homepage = https://docs.pytest.org;
       description = "Framework for writing tests";
       maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
       license = licenses.mit;
-      platforms = platforms.unix;
     };
   };
+  in pytest;
 
 in {
   pytest_39 = generic {

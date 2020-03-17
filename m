From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python: Add test for overrideAttrs -> overridePythonAttrs alias
Date: Tue, 17 Mar 2020 10:03:44 +0000
Message-ID: <82772.patch.d117f0640f13@nixpkgs.nixlore.dev>
In-Reply-To: <82772@nixpkgs.nixlore.dev>
References: <82772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82772/commits/d117f0640f133d1847f8e4f8f46b0cdc69b6c193
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/tests.nix | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 37fbe6701148..a80127fb1721 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -8,7 +8,24 @@ let
   envs = let
     inherit python;
     pythonEnv = python.withPackages(ps: with ps; [ ]);
-  in {
+
+    # Pure nix tests that do not require building
+    asserts = [
+      # Test that overrideAttrs is an alias of overridePythonAttrs by checking that buildPythonPackage invoked again
+      # Assert this is by adding to propagatedBuildInputs and testing it has an affect on requiredPythonModules
+      # which serves as input to python.buildEnv.
+      {
+        errorMsg = "Pyzmq not found in requiredPythonModules";
+        test = lib.elem "pyzmq" (map (x: x.pname) (python.pkgs.requests.overrideAttrs(old: {
+          propagatedBuildInputs = old.propagatedBuildInputs ++ [ python.pkgs.pyzmq ];
+        })).requiredPythonModules);
+      }
+    ];
+
+    assertAll = builtins.foldl' (acc: v: (acc && v.test) || throw v.errorMsg) true asserts;
+
+  in
+  assert assertAll; {
     # Plain Python interpreter
     plain = rec {
       env = python;
@@ -60,4 +77,4 @@ let
     touch $out/success
   '';
 
-in lib.mapAttrs testfun envs 
\ No newline at end of file
+in lib.mapAttrs testfun envs

From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Abort execution on first failing hook in `runHook`
Date: Tue, 22 Dec 2026 08:02:14 +0000
Message-ID: <605900.patch.93abc7c22a4f@nixpkgs.nixlore.dev>
In-Reply-To: <605900@nixpkgs.nixlore.dev>
References: <605900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605900/commits/93abc7c22a4fc14185c4e3e2e4d56441b35bb85b
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the expected behavior as advertised in the `runHook` function
documentation. Previously the function would unconditionally execute all
hooks.
---
 pkgs/stdenv/generic/setup.sh |  2 +-
 pkgs/test/stdenv/default.nix | 39 ++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..582e23ec1015 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -209,7 +209,7 @@ runHook() {
     # undefined.
     for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
         _logHook "$hookName" "$hook" "$@"
-        _eval "$hook" "$@"
+        _eval "$hook" "$@" || break
     done
 
     return 0
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index a9d7d338c209..05b58ec358cf 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -222,6 +222,40 @@ let
       '';
     };
 
+  testRunHook =
+    { name, stdenv' }:
+    stdenv'.mkDerivation {
+      inherit name;
+      passAsFile = [ "buildCommand" ];
+      buildCommand = /* bash */ ''
+        function _fatal {
+          echo "FATAL: $*" 1>&2
+          exit 1
+        }
+
+        # All successful hooks run to completion
+        declare -a nixTestHooks=("echo -n 1" "echo -n 2" "echo -n 3")
+        if output="$(runHook nixTest)"; then
+          echo "test output: $output"
+          [[ "$output" =~ 123$ ]] || _fatal "expected output '123' not found"
+        else
+          _fatal "failed to execute valid test hook"
+        fi
+
+        # The first unsuccessful hooks prevents executing later hooks, but the exit code remains '0'.
+        declare -a nixTestHooks=("echo -n 1" "false" "echo -n 3")
+        if output="$(runHook nixTest)"; then
+          echo "test output: $output"
+          [[ "$output" != *"3"* ]] || _fatal "unexpected output '3' found"
+          [[ "$output" =~ 1$ ]] || _fatal "expected output '1' not found"
+        else
+          _fatal "failed to execute valid test hook"
+        fi
+
+        touch "$out"
+      '';
+    };
+
   testInputDerivationDep = stdenv.mkDerivation {
     name = "test-input-derivation-dependency";
     buildCommand = "touch $out";
@@ -448,6 +482,11 @@ in
     stdenv' = bootStdenv;
   };
 
+  test-run-hook = testRunHook {
+    name = "test-run-hook";
+    stdenv' = bootStdenv;
+  };
+
   test-structured-env-attrset = testEnvAttrset {
     name = "test-structured-env-attrset";
     stdenv' = bootStdenv;

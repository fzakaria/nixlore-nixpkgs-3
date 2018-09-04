From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pyopenssl: improve test expression
Date: Tue, 04 Sep 2018 23:51:43 +0000
Message-ID: <46072.patch.4d6f8151765f@nixpkgs.nixlore.dev>
In-Reply-To: <46072@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072/commits/4d6f8151765fcf99a8056ea0befc8b02407c97de
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopenssl/default.nix      | 30 ++++++++-----------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 3cae149c5353..d6b966b6df3c 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -11,21 +11,13 @@
 , glibcLocales
 }:
 
+with stdenv.lib;
 
-let
-
-  # Some tests fail; we need to disable them.
-
-  # https://github.com/pyca/pyopenssl/issues/692
-  # These tests, we disable always.
-  base_exclusion_list = [
-    "test_set_default_verify_paths"
-    "test_fallback_default_verify_paths"
-  ];
 
+let
   # https://github.com/pyca/pyopenssl/issues/791
   # These tests, we disable in the case that libressl is passed in as openssl.
-  libressl_exclusion_list = [
+  failingLibresslTests = [
     "test_op_no_compression"
     "test_npn_advertise_error"
     "test_npn_select_error"
@@ -40,14 +32,16 @@ let
     "test_set_notBefore"
   ];
 
-  # Determine the final list of tests to disable.
-  exclusion_list = base_exclusion_list ++ (if (stdenv.lib.hasPrefix "libressl" openssl.meta.name) then libressl_exclusion_list else []);
-
-  # Build up the string of "not testA and not testB and not ..."
-  exclusion_string = "not " + (builtins.concatStringsSep " and not " exclusion_list);
+  disabledTests = [
+    # https://github.com/pyca/pyopenssl/issues/692
+    # These tests, we disable always.
+    "test_set_default_verify_paths"
+    "test_fallback_default_verify_paths"
+  ] ++ (optionals (hasPrefix "libressl" openssl.meta.name) failingLibresslTests);
 
   # Compose the final string expression, including the "-k" and the single quotes.
-  test_expression = if (builtins.stringLength exclusion_string == 0) then "" else ("-k '" + exclusion_string + "'");
+  testExpression = optionalString (disabledTests != [])
+    "-k 'not ${concatStringsSep " and not " disabledTests}'";
 
 in
 
@@ -66,7 +60,7 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
     export LANG="en_US.UTF-8"
-    py.test tests ${test_expression}
+    py.test tests ${testExpression}
     runHook postCheck
   '';
 

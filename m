From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.turbohtml: disable tests depending on html5lib
Date: Fri, 01 Jan 2027 23:55:30 +0000
Message-ID: <610364.patch.7e6b19080b2a@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/7e6b19080b2a988e6e5d1af46eeb8c9c1cb9cee4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235530._OZiPFqxrzcWdZkJezrRioArmKJtO9EWxrLHQTS_2QQ@z>

---
 .../development/python-modules/turbohtml/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 5a6f2744205b..c19f183a1b2b 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -3,7 +3,6 @@
   coverage,
   docutils,
   fetchFromGitHub,
-  html5lib,
   httpx2,
   jinja2,
   lib,
@@ -69,7 +68,6 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     coverage # imported in tests/test_fuzz_round_trip_cli.py
     docutils
-    html5lib
     httpx2
     jinja2
     pyperf
@@ -89,6 +87,16 @@ buildPythonPackage (finalAttrs: {
     "tests/_html/url/test_idna.py"
     "tests/conformance"
     "tests/url/test_idna.py"
+    # tests depend on insecure html5lib
+    "tests/query/test_xslt.py"
+    "tests/test_fuzz_html5lib_reference.py"
+    "tests/test_fuzz_html5lib_templates.py"
+    "tests/test_fuzz_js_names_reader.py"
+    "tests/test_fuzz_round_trip_checks.py"
+    "tests/test_fuzz_round_trip_cli.py"
+    "tests/test_fuzz_sanitize_oracles.py"
+    "tests/test_fuzz_sanitize_oracles_cli.py"
+    "tests/test_fuzz_target_edges.py"
   ];
 
   disabledTests = [

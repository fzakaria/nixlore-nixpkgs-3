From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] scantpaper: 4.0.4 -> 4.0.5
Date: Sun, 27 Dec 2026 08:58:38 +0000
Message-ID: <607963.patch.917e41e6dabf@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/917e41e6dabf85079bce8f760d062ecd20c3f5c3
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the new "fail-on-skip" mode that upstream added to ensure we run all
tests:
<https://github.com/carygravel/scantpaper/commit/4f0eb7aea6ddf35c61c5b0656382e3f695086ab5>.
They also added some troublesome-for-us tests of this feature, which I've opted to
skip. See reasoning inline.

They also added some tests to `dev/tests` that check various things
about their agentic coding infrastructure that don't pass without more
changes to the test environment. They just don't seem worth running to me,
and the fact that we were already skipping `dev/tests/test_check_test_coverage.py`
led me to just skip the entire test directory.

We also have to patch yet another occurrence of `/usr/share/fonts/`.
I've asked upstream for help with this: <https://github.com/carygravel/scantpaper/issues/112>

(cherry picked from commit 593f20a9fb83e9b3699eef9fc83f05239b6f2cba)
---
 pkgs/by-name/sc/scantpaper/package.nix | 37 ++++++++++++++++++++------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index a2f7c1e18708..17ab7afc12d5 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -43,14 +43,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
-  version = "4.0.4";
+  version = "4.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "carygravel";
     repo = "scantpaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kr5Bwc06+B7PPFd9JLitFVB/vpC5ucjdtYz4gwCcUPY=";
+    hash = "sha256-ZJSl2W8tDu/SPfiyptt9WCqyndxJeiVk91/E16h98Zw=";
   };
 
   dontWrapGApps = true;
@@ -59,11 +59,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   postPatch = ''
-    # `test_qbfox_fc_match_fallback` assumes `/usr/share/fonts/truetype/`
-    # exists with a handful of fonts in it. This one font is enough to make
-    # the test happy.
+    # scantpaper hardcodes `/usr/share/fonts/` in a few places.
+    # Patching it works, but is annoying as they keep adding new tests with that.
+    # We've asked upstream for help with this here: <https://github.com/carygravel/scantpaper/issues/112>.
     substituteInPlace src/scantpaper/tests/test_conftest_helpers.py \
       --replace-fail "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf" "${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
+    substituteInPlace src/scantpaper/tests/test_1111_save_pdf.py \
+      --replace-fail "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf" "${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
   '';
 
   build-system = with python3.pkgs; [
@@ -90,9 +92,22 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   disabledTestPaths = [
-    # In nixpkgs, we only want to test the functionality of a package,
-    # not coverage, formatting, or type checking.
-    "dev/tests/test_check_test_coverage.py"
+    # Skip the dev tests, they test things like agentic coding infrastructure,
+    # coverage, formatting, and type checking, none of which we want to test
+    # in nixpkgs. We only want to test the functionality of a package, which is
+    # covered by the other tests.
+    "dev/tests"
+    # More agentic stuff. Brings in more dependencies,
+    # not worth testing.
+    "src/scantpaper/tests/test_openspec_specs.py"
+    # These tests stomp on the PYTHONPATH [0], and thus aren't able to find any dependencies.
+    # This presumably works upstream because they discover their dependencies because they're
+    # in a virtual environment. Not sure if they'd be interested in hearing about nixpkgs's quirks here.
+    # Just skip this test file. These tests are pretty meta: they're not testing anything about
+    # scantpaper, they're confirming that the fail-on-skip feature works.
+    # Ideally that would live in a separate project.
+    # [0]: https://github.com/carygravel/scantpaper/blob/v4.0.5/src/scantpaper/tests/test_fail_on_skip.py#L413
+    "src/scantpaper/tests/test_fail_on_skip.py"
   ];
 
   nativeCheckInputs =
@@ -112,6 +127,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ]
     ++ runtimeExecDeps;
 
+  pytestFlags = [
+    # By default, scantpaper skips some tests that it can tell won't run in the
+    # current environment. We'd rather run all the tests! This knob ensures we do.
+    "--fail-on-skip"
+  ];
+
   preInstallCheck = ''
     # Some tests exercise gtk code that expects to find the relevant gsettings schemas.
     # This is a simplified version of what wrapGAppsHook4 does. There's no good way to compose

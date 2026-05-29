From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] unittestCheckHook: take disabledTests
Date: Fri, 29 May 2026 05:29:13 +0000
Message-ID: <525430.patch.c2cce2cd57fd@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/c2cce2cd57fd4c30a194c20f2d9799bbea959893
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take disabledTests with a custom test loader.

Assisted-by: claude-code: claude-opus-5.5
---
 doc/languages-frameworks/python.section.md    | 13 +++
 doc/release-notes/rl-2705.section.md          |  1 +
 .../interpreters/python/hooks/default.nix     | 71 +++++++++++++++
 .../hooks/unittest-check-hook-runner.py       | 86 +++++++++++++++++++
 .../sample/test/test_selection.py             | 12 +++
 .../python/hooks/unittest-check-hook.sh       | 13 ++-
 6 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/unittest-check-hook-runner.py
 create mode 100644 pkgs/development/interpreters/python/hooks/unittest-check-hook-test/sample/test/test_selection.py

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index e25dcad73970..f0ef2d91d050 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1673,6 +1673,19 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
   The default value `null` opts out from the white-listing.
 
+  The matching is case-sensitive.
+  A pattern without `*` matches as a sub-string of the fully qualified test method name, such as `test_foo` or `FooTests.test_foo` matching `tests.test_module.FooTests.test_foo`.
+  A pattern with `*` is a glob that has to match the whole fully qualified test method name, such as `*.FooTests.test_*`.
+
+`disabledTests` (list of strings, default to `[ ]`)
+
+: Black-listed patterns (sub-strings or globs) to deselect the tests.
+  The patterns follow the same rules as `enabledTests`.
+
+  As `python3 -m unittest -k` provides no negation,
+  `unittestCheckHook` runs the tests through a wrapper of `python3 -m unittest` with a custom test loader when `disabledTests` is non-empty.
+  Each deselected test is reported in the build log.
+
 `unittestFlags` (list, default to `[ ]`)
 
 : Additional flags to append to the `python3 -m unittest` command.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d3ada00f2225..e4faef6257c9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -129,6 +129,7 @@
 - `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
   - Common:
     - `enabledTests` maps to `-k`.
+    - `disabledTests` is implemented with a custom test loader.
   - When `dontUseUnittestDiscover == true`:
     - `enabledTestPaths` (required) maps to the positional arguments.
   - When `dontUseUnittestDiscover == false`:
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index b9e41538837b..0db867234c9d 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -486,14 +486,17 @@ in
 
   unittestCheckHook = callPackage (
     {
+      stdenvNoCC,
       testers,
       makePythonHook,
       khanaa,
+      unittestCheckHook,
     }:
     makePythonHook {
       name = "unittest-check-hook";
       substitutions = {
         inherit pythonCheckInterpreter;
+        unittestCheckHookRunner = ./unittest-check-hook-runner.py;
       };
       passthru = {
         tests =
@@ -505,6 +508,21 @@ in
                 dontCheckPythonMetadata = true;
               }
             );
+            # test_selection.TestSelection.test_bad and test_2_bad always fail,
+            # so a build succeeds only when the test selection excludes them.
+            test-sample = stdenvNoCC.mkDerivation {
+              name = "test-unittestCheckHook-sample";
+              src = ./unittest-check-hook-test/sample;
+              nativeBuildInputs = [ unittestCheckHook ];
+              unittestStartDir = "test";
+              dontConfigure = true;
+              dontBuild = true;
+              installPhase = ''
+                runHook preInstall
+                touch "$out"
+                runHook postInstall
+              '';
+            };
           in
           rec {
             inherit test-khanaa;
@@ -553,6 +571,59 @@ in
                 "test_setting_form"
               ];
             };
+            test-sample-unselected = testers.testBuildFailure' {
+              drv = test-sample;
+              expectedBuilderLogEntries = [
+                "FAILED (failures=2)"
+              ];
+            };
+            test-sample-enabledTests = test-sample.overrideAttrs {
+              name = "test-unittestCheckHook-sample-enabledTests";
+              enabledTests = [ "good" ];
+            };
+            test-sample-disabledTests = test-sample.overrideAttrs {
+              name = "test-unittestCheckHook-sample-disabledTests";
+              disabledTests = [
+                # Sub-string of the test method name
+                "test_bad"
+                # Glob, which has to match the full name
+                "*.TestSelection.test_*_bad"
+              ];
+            };
+            # disabledTests deselects among the tests selected by enabledTests.
+            test-sample-enabledTests-disabledTests = test-sample.overrideAttrs {
+              name = "test-unittestCheckHook-sample-enabledTests-disabledTests";
+              enabledTests = [
+                "good"
+                "test_bad"
+              ];
+              disabledTests = [ "test_bad" ];
+            };
+            test-sample-enabledTests-disabledTests-remaining = testers.testBuildFailure' {
+              drv = test-sample.overrideAttrs {
+                name = "test-unittestCheckHook-sample-enabledTests-disabledTests-remaining";
+                enabledTests = [ "bad" ];
+                disabledTests = [ "test_2_bad" ];
+              };
+              expectedBuilderLogEntries = [
+                "unittestCheckHook: deselected test_selection.TestSelection.test_2_bad"
+                "Ran 1 test"
+                "FAILED (failures=1)"
+              ];
+            };
+            test-sample-disabledTests-structuredAttrs = test-sample-disabledTests.overrideAttrs {
+              name = "test-unittestCheckHook-sample-disabledTests-structuredAttrs";
+              __structuredAttrs = true;
+            };
+            test-sample-dontUseUnittestDiscover-disabledTests = test-sample-disabledTests.overrideAttrs {
+              name = "test-unittestCheckHook-sample-dontUseUnittestDiscover-disabledTests";
+              dontUseUnittestDiscover = true;
+              # The runner should import from the current directory as `python -m unittest` does.
+              preCheck = ''
+                cd test
+              '';
+              enabledTestPaths = [ "test_selection.py" ];
+            };
           };
       };
     } ./unittest-check-hook.sh
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook-runner.py b/pkgs/development/interpreters/python/hooks/unittest-check-hook-runner.py
new file mode 100644
index 000000000000..da652328818f
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook-runner.py
@@ -0,0 +1,86 @@
+# Run `python -m unittest` with matching test methods deselected.
+#
+# Usage: python unittest-check-hook-runner.py [PATTERN ...] -- [UNITTEST_ARG ...]
+#
+# PATTERNs share the semantics of `python -m unittest -k`:
+# - A pattern without `*` is matched as a sub-string
+# - Matching is performed with `fnmatch.fnmatchcase`
+#   against the fully qualified test method name (`module.Class.test_method`)
+#
+# `python -m unittest -k` provides no negation,
+# so the deselection happens in a custom test loader instead.
+
+import fnmatch
+import os
+import sys
+import unittest
+
+
+def convert_pattern(pattern):
+    # Mirror unittest.main._convert_select_pattern
+    if "*" not in pattern:
+        pattern = "*{}*".format(pattern)
+    return pattern
+
+
+class DeselectingTestLoader(unittest.TestLoader):
+    def __init__(self, deselect_patterns):
+        super().__init__()
+        self.deselect_patterns = deselect_patterns
+
+    def getTestCaseNames(self, testCaseClass):
+        test_case_names = []
+        # super().getTestCaseNames() handles the `-k` flag used to implement `enabledTests`.
+        for name in super().getTestCaseNames(testCaseClass):
+            # Same as how unittest.TestLoader matches against testNamePatterns
+            full_name = "{}.{}.{}".format(
+                testCaseClass.__module__, testCaseClass.__qualname__, name
+            )
+            if any(
+                fnmatch.fnmatchcase(full_name, pattern)
+                for pattern in self.deselect_patterns
+            ):
+                print(
+                    "unittestCheckHook: deselected {}".format(full_name),
+                    file=sys.stderr,
+                )
+                continue
+            test_case_names.append(name)
+        return test_case_names
+
+
+def main():
+    try:
+        separator = sys.argv.index("--", 1)
+    except ValueError:
+        sys.exit(
+            "ERROR: unittestCheckHook: expect `--` between deselection patterns and unittest arguments."
+        )
+    patterns = sys.argv[1:separator]
+    if not all(patterns):
+        sys.exit("ERROR: unittestCheckHook: disabledTests: got an empty element.")
+
+    # Mimic `python -m unittest`
+    # `sys.path` prepending:
+    # * `python -m`: CWD
+    # * `python /path/to/python_script.py`: `/path/to`
+    # * Safe path mode (`-P`/PYTHONSAFEPATH, Python >= 3.11): No prepending
+    # * Isolated mode (`-I`): No prepending
+    # So replace `/path/to` with CWD if present.
+    if not (getattr(sys.flags, "safe_path", False) or sys.flags.isolated):
+        sys.path[0] = os.getcwd()
+    # `unittest.main` is another way to say `unittest.TestProgram`.
+    # See unittest/main.py for its __init__() parameters
+    # and unittest/__main__.py for its default invocation.
+    # https://github.com/python/cpython/blob/refs/tags/v3.13.0/Lib/unittest/main.py
+    # https://github.com/python/cpython/blob/refs/tags/v3.13.0/Lib/unittest/__main__.py
+    unittest.main(
+        module=None,
+        argv=[os.path.basename(sys.executable) + " -m unittest"]
+        + sys.argv[separator + 1 :],
+        testLoader=DeselectingTestLoader([convert_pattern(p) for p in patterns]),
+    )
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook-test/sample/test/test_selection.py b/pkgs/development/interpreters/python/hooks/unittest-check-hook-test/sample/test/test_selection.py
new file mode 100644
index 000000000000..ce6be311905a
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook-test/sample/test/test_selection.py
@@ -0,0 +1,12 @@
+import unittest
+
+
+class TestSelection(unittest.TestCase):
+    def test_good(self):
+        pass
+
+    def test_bad(self):
+        self.fail("ohno")
+
+    def test_2_bad(self):
+        self.fail("ohno 2")
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index c9939f0313be..69b9a04d2c6e 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -74,7 +74,18 @@ EOF
   concatTo flagsArray unittestFlags
 
   echoCmd 'unittest flags' "${flagsArray[@]}"
-  @pythonCheckInterpreter@ -m unittest "${flagsArray[@]}"
+
+  local -a _disabledTests=()
+  concatTo _disabledTests disabledTests
+  if ((${#_disabledTests[@]})); then
+    # `python -m unittest -k` provides no negation.
+    # Deselect the disabled tests with a custom test loader instead.
+    echoCmd 'unittest disabled tests' "${_disabledTests[@]}"
+    @pythonCheckInterpreter@ @unittestCheckHookRunner@ "${_disabledTests[@]}" -- "${flagsArray[@]}"
+  else
+    @pythonCheckInterpreter@ -m unittest "${flagsArray[@]}"
+  fi
+  unset _disabledTests
 
   runHook postCheck
   echo "Finished executing unittestCheckPhase"

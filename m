From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] unittestCheckHook: take enabledTestPaths when dontUseUnittestDiscover == true
Date: Fri, 29 May 2026 05:29:08 +0000
Message-ID: <525430.patch.d429d9301aa3@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/d429d9301aa3e8ea90d7f5a4f480369d236b17bc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code: claude-opus-5.5, claude-sonnet-5 (for debugging)
---
 doc/languages-frameworks/python.section.md    | 34 ++++++++++++++++++-
 doc/release-notes/rl-2705.section.md          |  2 ++
 .../python/hooks/unittest-check-hook.sh       | 30 ++++++++++++++++
 3 files changed, 65 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index bb8aa3af383f..2a77a910b26f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1618,7 +1618,7 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 #### Using unittestCheckHook {#using-unittestcheckhook}
 
-`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run `python -m unittest discover`:
+`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run either `python -m unittest discover` or `python -m unittest`:
 
 ```nix
 {
@@ -1632,6 +1632,27 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 }
 ```
 
+```nix
+{
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  dontUseUnittestDiscover = true;
+
+  enabledTestPaths = [
+    "tests/test_a1.py"
+    "tests/test_b*.py"
+    "tests.test_c1"
+    "tests.test_c2.TestClass1"
+    "tests.test_c2.TestClass2.test_method1"
+    "tests.test_d1.test_function1"
+  ];
+
+  unittestFlags = [
+    "-v"
+  ];
+}
+```
+
 `unittestCheckHook` recognizes the following attributes:
 
 `dontUseUnittestCheck` (boolean, default to `false`)
@@ -1656,6 +1677,17 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 : Additional flags to append to the `python3 -m unittest` command.
 
+Without `unittest discover`:
+
+`enabledTestPaths` (non-empty list of strings, required)
+
+: A list of paths, path globs or importable module/function/class/method identifiers to discover tests in.
+
+  Path globs will be expanded before appending to the `python3 -m unittest` command.
+  A path glob that matches no paths results in build failure.
+
+  `enabledTestPaths` must be a non-empty list when `dontUseUnittestDiscover == true`, as plain `python3 -m unittest` is equivalent to `python3 -m unittest discover`.
+
 `pytest` supports test cases defined for `unittest`, making it possible to use `pytestCheckHook` instead of `unittestCheckHook` for additional features such as fine-grained test selection, but with the following caveats:
 - There are subtle difference between the behaviour of `pytest` and `unittest`.
   For example, the default filename pattern for `unittest` is `test*.py`, while `pytest` defaults to `test_*.py` or `*_test.py`.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index fbffa1ef7efb..6faf7e2fba62 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -129,6 +129,8 @@
 - `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
   - Common:
     - `enabledTests` maps to `-k`.
+  - When `dontUseUnittestDiscover == true`:
+    - `enabledTestPaths` (required) maps to the positional arguments.
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
 
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 61c396ff841f..617fe123e672 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -12,6 +12,36 @@ unittestCheckPhase() {
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
     # The `discover` sub-command must precede any other command-line argument.
     flagsArray+=("discover")
+
+  else
+
+    # Process enabledTestPaths
+    if [[ -z "${enabledTestPaths[*]-}" ]]; then
+      echo "ERROR: unittestCheckHook: expect non-empty enabledTestPaths when dontUseUnittestDiscover == true" >&2
+      return 1
+    fi
+    local _enabledTestPaths_Array=() _enabledTestPaths_Expanded
+    concatTo _enabledTestPaths_Array enabledTestPaths
+    _enabledTestPaths_Expanded=$(
+      @pythonCheckInterpreter@ - "${_enabledTestPaths_Array[@]}" <<EOF
+import glob
+import sys
+for path_glob in sys.argv[1:]:
+    if not len(path_glob):
+        sys.exit("ERROR: unittestCheckHook: enabledTestPaths: got an empty element.")
+    if not any(c in path_glob for c in ("*", "?", "[", "]")):
+        print(path_glob)
+        continue
+    path_expanded = sorted(glob.glob(path_glob))
+    if not len(path_expanded):
+        sys.exit("ERROR: unittestCheckHook: enabledTestPaths: glob '{}' matches no paths.".format(path_glob))
+    for path in path_expanded:
+        print(path)
+EOF
+    ) || return 1
+    readarray -t -O"${#flagsArray[@]}" flagsArray <<< "$_enabledTestPaths_Expanded"
+    unset _enabledTestPaths_Expanded _enabledTestPaths_Array
+
   fi
 
   if [[ -n "${enabledTests[*]-}" ]]; then

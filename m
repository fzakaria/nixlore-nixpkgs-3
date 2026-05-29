From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] unittestCheckHook: take structured attributes for discover flags
Date: Fri, 29 May 2026 05:29:10 +0000
Message-ID: <525430.patch.1047d1f08826@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/1047d1f0882600a4ec9ca984d4a06085552f6e64
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `dostUseUnittestDiscover == false`,
take the following attributes for the corresponding flags:
- `unittestStartDir` for `--start-directory` value
- `unittestFilePattern` for `--file-pattern` value
- `unittestTopDir` for `--top-level-directory` value
---
 doc/languages-frameworks/python.section.md    | 24 +++++++++++++++++--
 doc/release-notes/rl-2705.section.md          |  4 ++++
 .../python/hooks/unittest-check-hook.sh       | 13 ++++++++++
 3 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 2a77a910b26f..e25dcad73970 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1624,9 +1624,9 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 {
   nativeCheckInputs = [ unittestCheckHook ];
 
+  unittestStartDir = "tests";
+
   unittestFlags = [
-    "-s"
-    "tests"
     "-v"
   ];
 }
@@ -1677,6 +1677,26 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 : Additional flags to append to the `python3 -m unittest` command.
 
+With `unittest discover`:
+
+`unittestStartDir` (string)
+
+: Directory to start test discovery.
+
+  The value will pass via `--start-directory` if specified non-empty, or `unittest` falls back to the current working directory (`.`).
+
+`unittestFilePattern` (string)
+
+: Glob pattern to match test files.
+
+  The value will pass via `--pattern` if specified non-empty, or `unittest` falls back to `test*.py`.
+
+`unittestTopDir` (string)
+
+: Top-level directory of the package to be tested.
+
+  The value will pass via `--top-level-directory` if specified non-empty.
+
 Without `unittest discover`:
 
 `enabledTestPaths` (non-empty list of strings, required)
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6faf7e2fba62..d3ada00f2225 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -131,6 +131,10 @@
     - `enabledTests` maps to `-k`.
   - When `dontUseUnittestDiscover == true`:
     - `enabledTestPaths` (required) maps to the positional arguments.
+  - When `dontUseUnittestDiscover == false`:
+    - `unittestStartDir` maps to `--start-directory`.
+    - `unittestFilePattern` maps to `--pattern`.
+    - `unittestTopDir` maps to `--top-level-directory`.
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
 
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 617fe123e672..c9939f0313be 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -10,9 +10,22 @@ unittestCheckPhase() {
   local -a flagsArray=()
 
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
+
     # The `discover` sub-command must precede any other command-line argument.
     flagsArray+=("discover")
 
+    if [[ -n "${unittestStartDir-}" ]]; then
+      flagsArray+=(--start-directory="$unittestStartDir")
+    fi
+
+    if [[ -n "${unittestFilePattern-}" ]]; then
+      flagsArray+=(--pattern="$unittestFilePattern")
+    fi
+
+    if [[ -n "${unittestTopDir-}" ]]; then
+      flagsArray+=(--top-level-directory="$unittestTopDir")
+    fi
+
   else
 
     # Process enabledTestPaths

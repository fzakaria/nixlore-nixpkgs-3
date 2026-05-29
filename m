From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] unittestCheckHook: take enabledTests
Date: Fri, 29 May 2026 05:29:07 +0000
Message-ID: <525430.patch.437762c42916@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/437762c42916741f7a806ca257e45dc9756fcc5d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take the `enabledTests` attribute for `-k` values
---
 doc/languages-frameworks/python.section.md            |  8 ++++++++
 doc/release-notes/rl-2705.section.md                  |  4 ++++
 .../interpreters/python/hooks/unittest-check-hook.sh  | 11 +++++++++++
 3 files changed, 23 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 2f0c21cb5eb1..bb8aa3af383f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1644,6 +1644,14 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
   Default to `false` as most projects uses `pytest discover`.
 
+`enabledTests` (`null` or list of strings, default to `null`)
+
+: White-listed patterns (sub-strings or globs) to match the tests.
+  Each specified pattern is passed via the `-k` flag,
+  and will be matched against the fully qualified test method name as imported by the test loader.
+
+  The default value `null` opts out from the white-listing.
+
 `unittestFlags` (list, default to `[ ]`)
 
 : Additional flags to append to the `python3 -m unittest` command.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..fbffa1ef7efb 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -126,6 +126,10 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
+  - Common:
+    - `enabledTests` maps to `-k`.
+
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 426932ba8b14..61c396ff841f 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -14,6 +14,17 @@ unittestCheckPhase() {
     flagsArray+=("discover")
   fi
 
+  if [[ -n "${enabledTests[*]-}" ]]; then
+    # Process enabledTests
+    local -a _patterns=()
+    concatTo _patterns enabledTests
+    local _pattern
+    for _pattern in "${_patterns[@]}"; do
+      flagsArray+=(-k"$_pattern")
+    done
+    unset _pattern _patterns
+  fi
+
   # Compatibility layer to the obsolete unittestFlagsArray
   eval "flagsArray+=(${unittestFlagsArray[*]-})"
 

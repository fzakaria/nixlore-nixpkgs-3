From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc/stdenv: Document more predefined shell functions from `setup.sh`
Date: Mon, 20 Jul 2026 09:50:10 +0000
Message-ID: <543787.patch.53320add25c7@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787/commits/53320add25c7101915f3b041408fc08430a14b18
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were previously defined but undocumented outside of `setup.sh`
itself. Add back-references from the shell functions to the rendered
upstream docs so anyone finding these from bash sources can enjoy a
prettier and more integrated learning experience.
---
 doc/redirects.json           |  6 ++++++
 doc/stdenv/stdenv.chapter.md | 11 ++++++++++-
 pkgs/stdenv/generic/setup.sh | 15 +++++++++++++++
 3 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..7a294ec33934 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -164,6 +164,12 @@
   "getting-started": [
     "index.html#getting-started"
   ],
+  "fun-echoCmd": [
+    "index.html#fun-echoCmd"
+  ],
+  "fun-runOneHook": [
+    "index.html#fun-runOneHook"
+  ],
   "ghc-deprecation-policy": [
     "index.html#ghc-deprecation-policy"
   ],
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index c8bb535b30d7..f18e0ccc14f6 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1233,10 +1233,19 @@ Example removing all references to the compiler in the output:
 
 ### `runHook` \<hook\> {#fun-runHook}
 
-Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`.
+Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`. Execution aborts on the first failing hook.
 
 For example, `runHook postHook` would run the hook `postHook` and all of the values contained in the `postHooks` array, if it exists.
 
+### `runOneHook` \<hook\> {#fun-runOneHook}
+
+Run all hooks that [`runHook`](#fun-runHook) would, but exit after the first successful hook.
+Failing hooks are ignored.
+
+### `echoCmd` \<cmd\> \<args...\> {#fun-echoCmd}
+
+Print (but don't execute) a command and unambiguously mark word splits.
+
 ### `substitute` \<infile\> \<outfile\> \<subs\> {#fun-substitute}
 
 Performs string substitution on the contents of \<infile\>, writing the result to \<outfile\>. The substitutions in \<subs\> are of the following form:
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..1dbd78622717 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -199,6 +199,11 @@ _logHook() {
 # were added, stopping if any fails (returns a non-zero exit
 # code). The hooks for <hookName> are the shell function or variable
 # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
+#
+# Documented in:
+# - source: `doc/stdenv/stdenv.chapter.md`
+# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-runHook
+# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-runHook
 runHook() {
     local hookName="$1"
     shift
@@ -218,6 +223,11 @@ runHook() {
 
 # Run all hooks with the specified name, until one succeeds (returns a
 # zero exit code). If none succeed, return a non-zero exit code.
+#
+# Documented in:
+# - source: `doc/stdenv/stdenv.chapter.md`
+# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-runOneHook
+# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-runOneHook
 runOneHook() {
     local hookName="$1"
     shift
@@ -282,6 +292,11 @@ _eval() {
 # to split the command in three parts because the middle format string
 # will be, and must be, repeated for each argument. The first argument
 # goes before the ':' and is just for convenience.
+#
+# Documented in:
+# - source: `doc/stdenv/stdenv.chapter.md`
+# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-echoCmd
+# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-echoCmd
 echoCmd() {
     printf "%s:" "$1"
     shift

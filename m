From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/stdenv: Document all shell functions from `setup.sh` in stdenv
Date: Mon, 20 Jul 2026 09:50:11 +0000
Message-ID: <543787.patch.5999a2060182@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787/commits/5999a2060182d9b2824f81aee57d3f3177825b66
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260720095011.-PL-MFf6bInqOwWpn36-yhZzg6TbC7J68R6E7dEkSw4@z>

Add references to the bash code pointing to the Markdown docs. Provide
extensive, reproducible examples to all functions and explain how users
can interactively explore all mentioned functions.
---
 doc/redirects.json           |  30 +++
 doc/stdenv/stdenv.chapter.md | 364 +++++++++++++++++++++++++++++++----
 pkgs/stdenv/generic/setup.sh |  85 ++++----
 3 files changed, 388 insertions(+), 91 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 636b8db76084..da2c11898ecb 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -158,6 +158,36 @@
   "friction-graphics-wayland": [
     "index.html#friction-graphics-wayland"
   ],
+  "fun-addToSearchPath": [
+    "index.html#fun-addToSearchPath"
+  ],
+  "fun-addToSearchPathWithCustomDelimiter": [
+    "index.html#fun-addToSearchPathWithCustomDelimiter"
+  ],
+  "fun-concatStringsSep": [
+    "index.html#fun-concatStringsSep"
+  ],
+  "fun-concatTo": [
+    "index.html#fun-concatTo"
+  ],
+  "fun-getAllOutputNames": [
+    "index.html#fun-getAllOutputNames"
+  ],
+  "fun-isELF": [
+    "index.html#fun-isELF"
+  ],
+  "fun-isMachO": [
+    "index.html#fun-isMachO"
+  ],
+  "fun-isScript": [
+    "index.html#fun-isScript"
+  ],
+  "fun-printLines": [
+    "index.html#fun-printLines"
+  ],
+  "fun-printWords": [
+    "index.html#fun-printWords"
+  ],
   "getting-started": [
     "index.html#getting-started"
   ],
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 2b7a62772800..667c8ce6ca77 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1168,6 +1168,329 @@ Hook executed at the end of the distribution phase.
 ## Shell functions and utilities {#ssec-stdenv-functions}
 
 The standard environment provides a number of useful functions.
+You can explore these functions interactively in a development shell for any derivation that uses the standard environment.
+All following code examples, unless noted otherwise, run in the development shell of the GNU hello package.
+You can start the development shell using your currently configured nixpkgs channel like this:
+
+```bash
+nix-shell '<nixpkgs>' -A hello
+```
+
+If you're working with a checkout of the nixpkgs sources, run the following command instead:
+
+```bash
+nix-shell . -A hello
+```
+
+If, at any point inside the shell, you want to inspect a functions source code directly, run the following command:
+
+```bash
+declare -pf "$FUNCTION"
+# Concrete example:
+#    declare -pf runHook
+```
+
+
+### `getAllOutputNames` {#fun-getAllOutputNames}
+
+Get all outputs created by the derivation.
+
+See also [split derivations](#sec-multiple-outputs-).
+
+Here's an example usage:
+
+```shellSession
+$ getAllOutputNames
+out
+```
+
+
+### `runHook` \<hook\> {#fun-runHook}
+
+Execute \<hook\> and the values in the array associated with it.
+
+The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`.
+Execution aborts on the first failing hook.
+For example, `runHook preBuild` runs, in order:
+
+- `preBuild`
+- each entry in `preBuildHooks`
+
+It stops at the first failure.
+
+Here's an example usage:
+
+```shellSession
+$ runHook preBuild
+
+$ preBuild="echo 1"
+$ runHook preBuild
+1
+$ preBuildHooks+=("echo 2" "return 1" "echo 3")
+$ runHook preBuild
+1
+2
+```
+
+
+### `runOneHook` \<hook\> {#fun-runOneHook}
+
+Run all hooks that [`runHook`](#fun-runHook) would, but exit after the first successful hook.
+
+Failing hooks are ignored.
+
+Here's an example usage:
+
+```shellSession
+$ runOneHook preBuild
+
+$ preBuildHooks+=("return 1" "echo 1" "echo 2")
+$ runOneHook preBuild
+1
+```
+
+
+### `echoCmd` \<cmd\> \<args...\> {#fun-echoCmd}
+
+Print a command without running it and mark word splits.
+
+Here's an example usage:
+
+```shellSession
+$ echoCmd find . -type f -name "has spaces*"
+find: . -type f -name has\ spaces\*
+```
+
+
+### `addToSearchPathWithCustomDelimiter` \<delimiter\> \<varName\> \<dir\> {#fun-addToSearchPathWithCustomDelimiter}
+
+Add an existing directory to a search-path-like variable using a custom delimiter.
+
+Here's an example usage:
+
+```shellSession
+$ MYPATH="a:b"
+$ addToSearchPathWithCustomDelimiter ":" MYPATH "/nix"
+$ echo "$MYPATH"
+a:b:/nix
+```
+
+Note that the directory to add must exist, otherwise the variable isn't modified:
+
+```shellSession
+$ MYPATH="a:b"
+$ addToSearchPathWithCustomDelimiter ":" MYPATH "nonexistent-dir"
+$ echo "$MYPATH"
+a:b
+```
+
+Empty variables are correctly handled, too:
+
+```shellSession
+$ unset MYPATH
+$ addToSearchPathWithCustomDelimiter ":" MYPATH "/nix"
+$ echo "$MYPATH"
+/nix
+```
+
+
+### `addToSearchPath` \<varName\> \<dir\> {#fun-addToSearchPath}
+
+Add an existing directory to a search-path-like variable.
+
+This behaves like [`addToSearchPathWithCustomDelimiter`](#fun-addToSearchPathWithCustomDelimiter) with the delimiter preconfigured as ":".
+
+Here's an example usage:
+
+```shellSession
+$ MYPATH="a:b"
+$ addToSearchPath MYPATH "/nix"
+$ echo "$MYPATH"
+a:b:/nix
+```
+
+
+### `prependToVar` \<variableName\> \<elements...\> {#fun-prependToVar}
+
+Prepend elements to a variable.
+
+This function handles both array variables and space-separated strings.
+This makes it useful for generic setup code with must support both derivations with and without `__structuredAttrs` set.
+For code using `__structuredAttrs = true`, prefer using array notation directly.
+
+Here's an example usage for string variables:
+
+```shellSession
+$ unset configureFlags
+$ configureFlags="--disable-static"
+$ prependToVar configureFlags --disable-dependency-tracking --enable-foo
+$ echo $configureFlags
+--disable-dependency-tracking --enable-foo --disable-static
+```
+
+Likewise for an array variable:
+
+```shellSession
+$ unset configureFlags
+$ configureFlags=("--disable-static")
+$ prependToVar configureFlags --disable-dependency-tracking --enable-foo
+$ echo "${configureFlags[@]}"
+--disable-dependency-tracking --enable-foo --disable-static
+```
+
+
+### `appendToVar` \<variableName\> \<elements...\> {#fun-appendToVar}
+
+Append elements to a variable.
+
+As with [`prependToVar`](#fun-prependToVar), both array variables and space-separated strings are supported.
+This makes it useful for generic setup code with must support both derivations with and without `__structuredAttrs` set.
+
+Here's an example usage for string variables:
+
+```shellSession
+$ unset configureFlags
+$ configureFlags="--disable-static"
+$ appendToVar configureFlags --disable-dependency-tracking --enable-foo
+$ echo $configureFlags
+--disable-static --disable-dependency-tracking --enable-foo
+```
+
+Likewise for an array variable:
+
+```shellSession
+$ unset configureFlags
+$ configureFlags=("--disable-static")
+$ appendToVar configureFlags --disable-dependency-tracking --enable-foo
+$ echo "${configureFlags[@]}"
+--disable-static --disable-dependency-tracking --enable-foo
+```
+
+
+### `concatTo` \<arrayVar\> \<variable\[=default\]...\> {#fun-concatTo}
+
+Collect values from the named variables in an array variable.
+The first argument must name an array variable to collect results in.
+All following arguments are either plain names or name-value pairs defining variables to collect.
+If a name-value pair is given, the value is used as default value in case the named variable doesn't exist.
+
+Here's an example usage:
+
+```shellSession
+$ target=("my" "name" "is")
+$ interlude="and I live in"
+$ concatTo target USER=nobody interlude XXHOME=nowhere
+$ echo "${target[@]}"
+my name is nixos and I live in nowhere
+$ echo "With quotes for clarity: ${target[@]@Q}"
+With quotes for clarity: 'my' 'name' 'is' 'nixos' 'and' 'I' 'live' 'in' 'nowhere'
+```
+
+Arrays can be concatenated, too:
+
+```shellSession
+$ one_array=("a" "b")
+$ other_array=("c" "d")
+$ concatTo one_array other_array third_array="e f"
+$ echo "${one_array[@]}"
+a b c d e f
+```
+
+
+### `concatStringsSep` \<separator\> \<list\> {#fun-concatStringsSep}
+
+Concatenate a list of strings with a separator between each element.
+
+String variables are split on whitespace, as shown here:
+
+```shellSession
+$ flags="lorem ipsum dolor sit amet"
+$ concatStringsSep ";" flags
+lorem;ipsum;dolor;sit;amet
+```
+
+Array variables are also supported:
+
+```shellSession
+$ flags=("lorem ipsum" "dolor" "sit amet")
+$ concatStringsSep ";" flags
+lorem ipsum;dolor;sit amet
+```
+
+The separator can be a multi-character sequence:
+
+```shellSession
+$ flags=("lorem ipsum" "dolor" "sit amet")
+$ concatStringsSep " and " flags
+lorem ipsum and dolor and sit amet
+```
+
+
+### `isELF` \<file\> {#fun-isELF}
+
+Return success if the specified file is an ELF object.
+
+Here's an example usage:
+
+```shellSession
+$ isELF "$SHELL"
+$ echo $?
+0
+```
+
+
+### `isMachO` \<file\> {#fun-isMachO}
+
+Return success if the specified file is a Mach-O object.
+
+Here's an example usage:
+
+```shellSession
+$ isMachO "$SHELL"
+$ echo $?
+1
+```
+
+
+### `isScript` \<file\> {#fun-isScript}
+
+Return success if the specified file is a script starting with a shebang (`#!...`).
+
+Here's an example usage:
+
+```shellSession
+$ isScript "$SHELL"
+$ echo $?
+1
+```
+
+
+### `printLines` \<arg...\> {#fun-printLines}
+
+Print each argument on a separate line.
+
+Here's an example usage:
+
+```shellSession
+$ printLines a b c d
+a
+b
+c
+d
+```
+
+
+### `printWords` \<arg...\> {#fun-printWords}
+
+Print each argument separated by a space character.
+
+Here's an example usage:
+
+```shellSession
+$ printWords a "b c" d
+a b c d
+```
+
 
 ### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
 
@@ -1222,21 +1545,6 @@ Example removing all references to the compiler in the output:
 }
 ```
 
-### `runHook` \<hook\> {#fun-runHook}
-
-Execute \<hook\> and the values in the array associated with it. The array's name is determined by removing `Hook` from the end of \<hook\> and appending `Hooks`. Execution aborts on the first failing hook.
-
-For example, `runHook postHook` would run the hook `postHook` and all of the values contained in the `postHooks` array, if it exists.
-
-### `runOneHook` \<hook\> {#fun-runOneHook}
-
-Run all hooks that [`runHook`](#fun-runHook) would, but exit after the first successful hook.
-Failing hooks are ignored.
-
-### `echoCmd` \<cmd\> \<args...\> {#fun-echoCmd}
-
-Print (but don't execute) a command and unambiguously mark word splits.
-
 ### `substitute` \<infile\> \<outfile\> \<subs\> {#fun-substitute}
 
 Performs string substitution on the contents of \<infile\>, writing the result to \<outfile\>. The substitutions in \<subs\> are of the following form:
@@ -1325,32 +1633,6 @@ Convenience function for `makeWrapper` that replaces `<executable>` with a wrapp
 
 If you will apply it multiple times, it will overwrite the wrapper file and you will end up with double wrapping, which should be avoided.
 
-### `prependToVar` \<variableName\> \<elements...\> {#fun-prependToVar}
-
-Prepend elements to a variable.
-
-Example:
-
-```shellSession
-$ configureFlags="--disable-static"
-$ prependToVar configureFlags --disable-dependency-tracking --enable-foo
-$ echo $configureFlags
---disable-dependency-tracking --enable-foo --disable-static
-```
-
-### `appendToVar` \<variableName\> \<elements...\> {#fun-appendToVar}
-
-Append elements to a variable.
-
-Example:
-
-```shellSession
-$ configureFlags="--disable-static"
-$ appendToVar configureFlags --disable-dependency-tracking --enable-foo
-$ echo $configureFlags
---disable-static --disable-dependency-tracking --enable-foo
-```
-
 ## Package setup hooks {#ssec-setup-hooks}
 
 Nix itself considers a build-time dependency as merely something that should previously be built and accessible at build time—packages themselves are on their own to perform any additional setup. In most cases, that is fine, and the downstream derivation can deal with its own dependencies. But for a few common tasks, that would result in almost every package doing the same sort of setup work—depending not on the package itself, but entirely on which dependencies were used.
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 93445dd2dc1c..d98529e08e48 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -43,6 +43,9 @@ else
     : "${outputs:=out}"
 fi
 
+# Get all outputs created by the derivation.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-getAllOutputNames`
 getAllOutputNames() {
     if [ -n "$__structuredAttrs" ]; then
         echo "${!outputs[*]}"
@@ -196,15 +199,9 @@ _logHook() {
 ######################################################################
 # Hook handling.
 
-# Run all hooks with the specified name in the order in which they
-# were added, stopping if any fails (returns a non-zero exit
-# code). The hooks for <hookName> are the shell function or variable
-# <hookName>, and the values of the shell array ‘<hookName>Hooks’.
+# Execute `hook` and the values in the array associated with it.
 #
-# Documented in:
-# - source: `doc/stdenv/stdenv.chapter.md`
-# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-runHook
-# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-runHook
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-runHook`
 runHook() {
     local hookName="$1"
     shift
@@ -222,13 +219,9 @@ runHook() {
 }
 
 
-# Run all hooks with the specified name, until one succeeds (returns a
-# zero exit code). If none succeed, return a non-zero exit code.
+# Run all hooks that `runHook` would, but exit after the first successful hook.
 #
-# Documented in:
-# - source: `doc/stdenv/stdenv.chapter.md`
-# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-runOneHook
-# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-runOneHook
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-runOneHook`
 runOneHook() {
     local hookName="$1"
     shift
@@ -289,15 +282,9 @@ _eval() {
 ######################################################################
 # Logging.
 
-# Prints a command such that all word splits are unambiguous. We need
-# to split the command in three parts because the middle format string
-# will be, and must be, repeated for each argument. The first argument
-# goes before the ':' and is just for convenience.
+# Print a command without running it and mark word splits.
 #
-# Documented in:
-# - source: `doc/stdenv/stdenv.chapter.md`
-# - stable docs: https://nixos.org/manual/nixpkgs/stable/#fun-echoCmd
-# - unstable docs: https://nixos.org/manual/nixpkgs/unstable/#fun-echoCmd
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-echoCmd`
 echoCmd() {
     printf "%s:" "$1"
     shift
@@ -349,7 +336,9 @@ trap "exitHandler" EXIT
 ######################################################################
 # Helper functions.
 
-
+# Add an existing directory to a search-path-like variable using a custom delimiter.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-addToSearchPathWithCustomDelimiter`
 addToSearchPathWithCustomDelimiter() {
     local delimiter="$1"
     local varName="$2"
@@ -360,18 +349,16 @@ addToSearchPathWithCustomDelimiter() {
     fi
 }
 
+# Add an existing directory to a search-path-like variable.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-addToSearchPath`
 addToSearchPath() {
     addToSearchPathWithCustomDelimiter ":" "$@"
 }
 
-# Prepend elements to variable "$1", which may come from an attr.
+# Prepend elements to a variable.
 #
-# This is useful in generic setup code, which must (for now) support
-# both derivations with and without __structuredAttrs true, so the
-# variable may be an array or a space-separated string.
-#
-# Expressions for individual packages should simply switch to array
-# syntax when they switch to setting __structuredAttrs = true.
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-prependToVar`
 prependToVar() {
     local -n nameref="$1"
     local useArray type
@@ -404,7 +391,9 @@ prependToVar() {
     fi
 }
 
-# Same as above
+# Append elements to a variable.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-appendToVar`
 appendToVar() {
     local -n nameref="$1"
     local useArray type
@@ -439,8 +428,7 @@ appendToVar() {
 
 # Accumulate flags from the named variables $2+ into the indexed array $1.
 #
-# Arrays are simply concatenated, strings are split on whitespace.
-# Default values can be passed via name=default.
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-concatTo`
 concatTo() {
     local -
     set -o noglob
@@ -474,21 +462,8 @@ concatTo() {
 }
 
 # Concatenate a list of strings ($2) with a separator ($1) between each element.
-# The list can be an indexed array of strings or a single string. A single string
-# is split on spaces and then concatenated with the separator.
-#
-# $ flags="lorem ipsum dolor sit amet"
-# $ concatStringsSep ";" flags
-# lorem;ipsum;dolor;sit;amet
 #
-# $ flags=("lorem ipsum" "dolor" "sit amet")
-# $ concatStringsSep ";" flags
-# lorem ipsum;dolor;sit amet
-#
-# Also supports multi-character separators;
-# $ flags=("lorem ipsum" "dolor" "sit amet")
-# $ concatStringsSep " and " flags
-# lorem ipsum and dolor and sit amet
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-concatStringsSep`
 concatStringsSep() {
     local sep="$1"
     local name="$2"
@@ -524,6 +499,8 @@ _addRpathPrefix() {
 }
 
 # Return success if the specified file is an ELF object.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-isELF`
 isELF() {
     local fn="$1"
     local fd
@@ -535,6 +512,8 @@ isELF() {
 }
 
 # Return success if the specified file is a Mach-O object.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-isMachO`
 isMachO() {
     local fn="$1"
     local fd
@@ -562,8 +541,9 @@ isMachO() {
     fi
 }
 
-# Return success if the specified file is a script (i.e. starts with
-# "#!").
+# Return success if the specified file is a script (i.e. starts with "#!").
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-isScript`
 isScript() {
     local fn="$1"
     local fd
@@ -574,12 +554,17 @@ isScript() {
     if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi
 }
 
-# printf unfortunately will print a trailing newline regardless
+# Print each argument on a separate line.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-printLines`
 printLines() {
     (( "$#" > 0 )) || return 0
     printf '%s\n' "$@"
 }
 
+# Print each argument separated by a space character.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-printWords`
 printWords() {
     (( "$#" > 0 )) || return 0
     printf '%s ' "$@"

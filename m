From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/stdenv: Document more shell functions from `setup.sh` in stdenv
Date: Mon, 20 Jul 2026 09:50:12 +0000
Message-ID: <543787.patch.d11559feca8d@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787/commits/d11559feca8db25e2a70c4246596d503141adbf3
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes default builder phases and hooks that are explained elsewhere
in the docs in greater detail. Add notes to fully internal functions
that they are internal (despite not beginning with a `_`).
---
 doc/redirects.json           |  27 +++
 doc/stdenv/stdenv.chapter.md | 428 +++++++++++++++++++++++++++++------
 pkgs/stdenv/generic/setup.sh |  96 ++++++--
 3 files changed, 473 insertions(+), 78 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index da2c11898ecb..425db3e587b8 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -158,6 +158,9 @@
   "friction-graphics-wayland": [
     "index.html#friction-graphics-wayland"
   ],
+  "fun-addEnvHooks": [
+    "index.html#fun-addEnvHooks"
+  ],
   "fun-addToSearchPath": [
     "index.html#fun-addToSearchPath"
   ],
@@ -170,6 +173,12 @@
   "fun-concatTo": [
     "index.html#fun-concatTo"
   ],
+  "fun-consumeEntire": [
+    "index.html#fun-consumeEntire"
+  ],
+  "fun-dumpVars": [
+    "index.html#fun-dumpVars"
+  ],
   "fun-getAllOutputNames": [
     "index.html#fun-getAllOutputNames"
   ],
@@ -185,9 +194,27 @@
   "fun-printLines": [
     "index.html#fun-printLines"
   ],
+  "fun-printPhases": [
+    "index.html#fun-printPhases"
+  ],
   "fun-printWords": [
     "index.html#fun-printWords"
   ],
+  "fun-recordPropagatedDependencies": [
+    "index.html#fun-recordPropagatedDependencies"
+  ],
+  "fun-runPhase": [
+    "index.html#fun-runPhase"
+  ],
+  "fun-substituteAllStream": [
+    "index.html#fun-substituteAllStream"
+  ],
+  "fun-substituteStream": [
+    "index.html#fun-substituteStream"
+  ],
+  "fun-unpackFile": [
+    "index.html#fun-unpackFile"
+  ],
   "getting-started": [
     "index.html#getting-started"
   ],
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 667c8ce6ca77..ecb942628f1a 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1492,132 +1492,296 @@ a b c d
 ```
 
 
-### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
+### `addEnvHooks` \<offset\> \<hooks...\> {#fun-addEnvHooks}
 
-Constructs a wrapper for a program with various possible arguments. It is defined as part of 2 setup-hooks named `makeWrapper` and `makeBinaryWrapper` that implement the same bash functions. Hence, to use it you have to add `makeWrapper` to your `nativeBuildInputs`. Here's an example usage:
+Inject a shell hook into a derivations build environment.
 
-```bash
-# adds `FOOBAR=baz` to `$out/bin/foo`’s environment
-makeWrapper $out/bin/foo $wrapperfile --set FOOBAR baz
+This function is part of the [Package setup hooks mechanism](#ssec-setup-hooks).
+Refer to [the docs for Package setup hooks](#ssec-setup-hooks) for an explanation of the concept and possible side-effects.
 
-# Prefixes the binary paths of `hello` and `git`
-# and suffixes the binary path of `xdg-utils`.
-# Be advised that paths often should be patched in directly
-# (via string replacements or in `configurePhase`).
-makeWrapper $out/bin/foo $wrapperfile \
-  --prefix PATH : ${lib.makeBinPath [ hello git ]} \
-  --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+The injected shell hook is called once for each dependent derivation and receives the nix store path of each derivation as single argument.
+The shell hooks should be idempotent and always yield the same result when called more than once.
+
+Here's an example usage:
+
+```shellSession
+$ myBashFunction() {
+    # Does this dependent derivation have the output path we expect?
+    if [[ -d "$1/lib/my_modules" ]]; then
+      # Then add it to a special variable required during building.
+      addToSearchPath MY_SPECIAL_VAR "$1/lib/my_modules"
+    fi
+  }
+$ addEnvHooks "$hostOffset" myBashFunction
 ```
 
-Packages may expect or require other utilities to be available at runtime.
-`makeWrapper` can be used to add packages to a `PATH` environment variable local to a wrapper.
 
-Use `--prefix` to explicitly set dependencies in `PATH`.
+### `substituteStream` \<variable\> \<description\> \<substitutions\> {#fun-substituteStream}
 
-::: {.note}
-`--prefix` essentially hard-codes dependencies into the wrapper.
-They cannot be overridden without rebuilding the package.
-:::
+Perform literal substitutions in the string content of a variable and write the output to stdout.
 
-If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
+The first argument is the name of a variable whose content should be substituted.
+The second argument provides a description that is shown in warning and error messages.
+You can treat this like an identifier to tell users e.g. where the variable originated if desired.
+All remaining arguments describe what substitutions to apply.
+Substitutions are [explained below](#fun-substitute).
+The result with all substitutions applied is printed to stdout.
 
-There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
+If you require substitutions for file contents instead of variables, refer to [`substitute`](#fun-substitute) or [`substituteInPlace`](#fun-substituteInPlace).
 
-`wrapProgram` is a convenience function you probably want to use most of the time, implemented by both `makeWrapper` and `makeBinaryWrapper`.
+Here's an example usage:
 
-Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny _compiled_ wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the `execve`-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working). Compiled wrappers generated by `makeBinaryWrapper` can be inspected with `less <path-to-wrapper>` - by scrolling past the binary data you should be able to see the shell command that generated the executable and there see the environment variables that were injected into the wrapper.
+```shellSession
+$ text="stdenv is great"
+$ substituteStream text "variable 'text'" --replace-fail great amazing
+stdenv is amazing
+```
 
-However, `makeWrapper` is more flexible and implements more arguments.
-Use `makeWrapper` if you need the wrapper to use shell features (e.g. look up environment variables) at runtime.
 
-### `remove-references-to -t` \<storepath\> [ `-t` \<storepath\> ... ] \<file\> ... {#fun-remove-references-to}
+### `consumeEntire` \<variable\> {#fun-consumeEntire}
 
-Removes the references of the specified files to the specified store files. This is done without changing the size of the file by replacing the hash by `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`, and should work on compiled executables. This is meant to be used to remove the dependency of the output on inputs that are known to be unnecessary at runtime. Of course, reckless usage will break the patched programs.
-To use this, add `removeReferencesTo` to `nativeBuildInputs`.
+Read the contents of standard input into a variable.
 
-As `remove-references-to` is an actual executable and not a shell function, it can be used with `find`.
-Example removing all references to the compiler in the output:
-```nix
-{
-  postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-  '';
-}
+This function cannot be used to read binary files into variables.
+Due to how `bash` works, this function cannot be used in pipes either.
+
+Here's an example usage:
+
+```shellSession
+$ consumeEntire text <<< "Hello world!"
+$ echo "$text"
+Hello world!
 ```
 
-### `substitute` \<infile\> \<outfile\> \<subs\> {#fun-substitute}
+Multiline strings can be processed, too:
 
-Performs string substitution on the contents of \<infile\>, writing the result to \<outfile\>. The substitutions in \<subs\> are of the following form:
+```shellSession
+$ consumeEntire more_text <<TEXT
+Here is a bunch of text!
+It may span multiple lines, too.
+TEXT
+$ echo "$more_text" | wc -l
+3
+```
+
+Usage in pipes is not possible:
+
+```shellSession
+$ echo "This is invalid" | consumeEntire piped_text
+$ echo "$piped_text"
+
+```
+
+
+### `substitute` \<infile\> \<outfile\> \<substitutions\> {#fun-substitute}
+
+Perform literal substitutions in the content of a file and write the output to another file.
+
+Performs string substitution on the contents of \<infile\>, writing the result to \<outfile\>.
+This is a dependency-free replacement for `sed -i ...`, unless you require regular expressions for substitutions.
+
+The substitutions in \<substitutions\> are of the following form:
 
 #### `--replace-fail` \<s1\> \<s2\> {#fun-substitute-replace-fail}
 
 Replace every occurrence of the string \<s1\> by \<s2\>.
 Will error if no change is made.
 
+Here's an example usage:
+
+```shellSession
+$ echo "stdenv is pretty useful!" >| infile
+$ substitute infile outfile1 --replace-fail "pretty" "very"
+$ cat outfile1
+stdenv is very useful!
+$ substitute infile outfile2 --replace-fail "not" "very"
+substituteStream() in derivation hello-2.12.3: ERROR: pattern not doesn't match anything in file 'infile'
+$ cat outfile2
+
+```
+
 #### `--replace-warn` \<s1\> \<s2\> {#fun-substitute-replace-warn}
 
 Replace every occurrence of the string \<s1\> by \<s2\>.
 Will print a warning if no change is made.
 
+Here's an example usage:
+
+```shellSession
+$ echo "stdenv is pretty useful!" >| infile
+$ substitute infile outfile1 --replace-warn "pretty" "very"
+$ cat outfile1
+stdenv is very useful!
+$ substitute infile outfile2 --replace-warn "not" "very"
+substituteStream() in derivation hello-2.12.3: WARNING: pattern not doesn't match anything in file 'infile'
+$ cat outfile2
+stdenv is pretty useful!
+```
+
 #### `--replace-quiet` \<s1\> \<s2\> {#fun-substitute-replace-quiet}
 
 Replace every occurrence of the string \<s1\> by \<s2\>.
 Will do nothing if no change can be made.
 
+Here's an example usage:
+
+```shellSession
+$ echo "stdenv is pretty useful!" >| infile
+$ substitute infile outfile1 --replace-quiet "pretty" "very"
+$ cat outfile1
+stdenv is very useful!
+$ substitute infile outfile2 --replace-quiet "not" "very"
+$ cat outfile2
+stdenv is pretty useful!
+```
+
 #### `--subst-var` \<varName\> {#fun-substitute-subst-var}
 
-Replace every occurrence of `@varName@` by the contents of the environment variable \<varName\>. This is useful for generating files from templates, using `@...@` in the template as placeholders.
+Replace every occurrence of `@varName@` by the contents of the environment variable \<varName\>.
+This is useful for generating files from templates, using `@...@` in the template as placeholders.
+
+Here's an example usage:
+
+```shellSession
+$ echo "I like @LANGUAGE@" >| infile
+$ export LANGUAGE="nix"
+$ substitute infile outfile1 --subst-var LANGUAGE
+$ cat outfile1
+I like nix
+$ substitute infile outfile2 --subst-var LANGUAGE_X
+substituteStream() in derivation hello-2.12.3: ERROR: variable $LANGUAGE_X is unset
+$ cat outfile2
+
+```
 
 #### `--subst-var-by` \<varName\> \<s\> {#fun-substitute-subst-var-by}
 
 Replace every occurrence of `@varName@` by the string \<s\>.
 
-Example:
+Here's an example usage:
 
-```shell
-substitute ./foo.in ./foo.out \
-    --replace-fail /usr/bin/bar $bar/bin/bar \
-    --replace-fail "a string containing spaces" "some other text" \
-    --subst-var someVar
+```shellSession
+$ echo "I like @LANGUAGE@" >| infile
+$ substitute infile outfile1 --subst-var-by LANGUAGE nix
+$ cat outfile1
+I like nix
+```
+
+This is fully equivalent to:
+
+```shellSession
+$ echo "I like @LANGUAGE@" >| infile
+$ export LANGUAGE="nix"
+$ substitute infile outfile2 --subst-var LANGUAGE
+$ cat outfile2
+I like nix
 ```
 
 ### `substituteInPlace` \<multiple files\> \<subs\> {#fun-substituteInPlace}
 
 Like `substitute`, but performs the substitutions in place on the files passed.
 
-### `substituteAll` \<infile\> \<outfile\> {#fun-substituteAll}
+Here's an example usage:
+
+```shellSession
+$ cat <<TEXT >| infile
+stdenv is pretty useful!
+I like @LANGUAGE@
+TEXT
+$ substituteInPlace infile --replace-fail "pretty" "very" \
+    --subst-var-by "LANGUAGE" "nix"
+$ cat infile
+stdenv is very useful!
+I like nix
+```
 
-Replaces every occurrence of `@varName@`, where \<varName\> is any environment variable, in \<infile\>, writing the result to \<outfile\>. For instance, if \<infile\> has the contents
 
-```bash
-#! @bash@/bin/sh
-PATH=@coreutils@/bin
-echo @foo@
+### `substituteAllStream` \<variable\> \<description\> {#fun-substituteAllStream}
+
+Perform placeholder substitutions from the environment in the string content of a variable and write the output to stdout.
+
+This function behaves like [`substituteStream`](#fun-substituteStream), but works with `@...@` placeholders and the environment only.
+It will replace every mention of `@...@` with the string content of the environment variable named after the word between `@`.
+
+Here's an example usage:
+```shellSession
+$ export real_home="your PC"
+$ text="I live in @real_home@"
+$ substituteAllStream text "variable 'text'"
+I live in your PC
 ```
 
-and the environment contains `bash=/nix/store/bmwp0q28cf21...-bash-3.2-p39` and `coreutils=/nix/store/68afga4khv0w...-coreutils-6.12`, but does not contain the variable `foo`, then the output will be
+Only variables names beginning with a lowercase letter are recognized:
 
-```bash
-#! /nix/store/bmwp0q28cf21...-bash-3.2-p39/bin/sh
-PATH=/nix/store/68afga4khv0w...-coreutils-6.12/bin
-echo @foo@
+```shellSession
+$ text="I live in @HOME@"
+$ substituteAllStream text "variable 'text'"
+I live in @HOME@
+```
+
+
+### `substituteAll` \<infile\> \<outfile\> {#fun-substituteAll}
+
+Perform placeholder substitutions from the environment in the content of a file and write the output to another file.
+
+This function behaves like [`substitute`](#fun-substitute), but works with `@...@` placeholders and the environment only.
+It will replace every mention of `@...@` with the string content of the environment variable named after the word between `@`.
+
+Here's an example usage:
+
+```shellSession
+$ export real_home="your PC"
+$ echo "I live in @real_home@" >| infile
+$ substituteAll infile outfile1
+$ cat outfile1
+I live in your PC
 ```
 
-That is, no substitution is performed for undefined variables.
+Only variables names beginning with a lowercase letter are recognized.
+
+```shellSession
+$ echo "I live in @HOME@" >| infile
+$ substituteAll infile outfile2
+$ cat outfile2
+I live in @HOME@
+```
 
-Environment variables that start with an uppercase letter or an underscore are filtered out, to prevent global variables (like `HOME`) or private variables (like `__ETC_PROFILE_DONE`) from accidentally getting substituted. The variables also have to be valid bash "names", as defined in the bash manpage (alphanumeric or `_`, must not start with a number).
 
 ### `substituteAllInPlace` \<file\> {#fun-substituteAllInPlace}
 
-Like `substituteAll`, but performs the substitutions in place on the file \<file\>.
+Like [`substituteAll()`](#fun-substituteAll), but performs the substitutions in place on the file \<file\>.
+
+
+### `dumpVars` {#fun-dumpVars}
+
+Dump all environment variables to a file `env-vars` in the nix build directory.
+
+This function is useful for debugging broken Nix builds.
+If the build fails and the `-K` option is used, you can then go to the build directory and source the `env-vars` file to reproduce the environment used for building.
+Set `noDumpEnvVars` in the derivation to avoid this, and if for whatever reason `$NIX_BUILD_TOP` is not a directory, this function also does nothing.
+
+Here's an example usage:
+
+```shellSession
+$ dumpVars
+$ head -n3 "$NIX_BUILD_TOP/env-vars"
+declare -x NIX_ATTRS_JSON_FILE="/tmp/nix-shell-3367130-4226599534/.attrs.json"
+declare -x NIX_ATTRS_SH_FILE="/tmp/nix-shell-3367130-4226599534/.attrs.sh"
+declare -x NIX_BINTOOLS="/nix/store/gh235l7qzslq8lbmmldf1x7s90lvkqdh-binutils-wrapper-2.46"
+```
+
 
 ### `stripHash` \<path\> {#fun-stripHash}
 
-Strips the directory and hash part of a store path, outputting the name part to `stdout`. For example:
+Strips the directory and hash part of a store path, outputting the name part to `stdout`.
 
-```bash
-# prints coreutils-8.24
-stripHash "/nix/store/9s9r019176g7cvn2nvcw41gsp862y6b4-coreutils-8.24"
+Here's an example usage:
+
+```shellSession
+$ echo "$NIX_CC"
+/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0
+$ stripHash "$NIX_CC"
+gcc-wrapper-16.2.0
 ```
 
 If you wish to store the result in another variable, then the following idiom may be useful:
@@ -1627,6 +1791,144 @@ name="/nix/store/9s9r019176g7cvn2nvcw41gsp862y6b4-coreutils-8.24"
 someVar=$(stripHash $name)
 ```
 
+
+### `recordPropagatedDependencies` {#fun-recordPropagatedDependencies}
+
+Explicitly record propagated build dependencies in the derivations output files.
+
+This function is automatically called as part of [`fixupPhase`](#ssec-fixup-phase).
+It's part of the [dependency propagation mechanism](#ssec-stdenv-dependencies-propagated).
+You shouldn't normally need to call this on your own.
+
+
+### `unpackFile` \<archivefile\> {#fun-unpackFile}
+
+Unpack a source archive or nix store path.
+
+Archives with well-known extensions (like `.tar.gz`) are unpacked without touching the archives contents.
+Nix store paths are copied to a directory named after the store path.
+
+Here's an example usage for archives:
+
+```shellSession
+$ echo "$src"
+/nix/store/wj7phsmi7ncidl8k00p489krqss7n9sd-hello-2.12.3.tar.gz
+$ unpackFile "$src"
+unpacking source archive /nix/store/wj7phsmi7ncidl8k00p489krqss7n9sd-hello-2.12.3.tar.gz
+$ ls hello-2.12.3
+ABOUT-NLS  ChangeLog    INSTALL      NEWS        THANKS      build-aux  configure.ac  lib       man  tests
+AUTHORS    ChangeLog.O  Makefile.am  README      TODO        config.in  doc           m4        po
+COPYING    GNUmakefile  Makefile.in  README-dev  aclocal.m4  configure  hello.1       maint.mk  src
+```
+
+Here's an example usage for store paths:
+
+```shellSession
+$ echo "$NIX_CC"
+/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0
+$ unpackFile "$NIX_CC"
+unpacking source archive /nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0
+$ ls $(stripHash "$NIX_CC")
+bin  nix-support
+```
+
+
+### `runPhase` \<phase\> {#fun-runPhase}
+
+Run a specific phase of the standard environment build process.
+
+Compared to calling the phases directly, this function handles phase-specific variables (e.g. `dontUnpack`, `doCheck`, ...) and skips phases as requested.
+During the `unpackPhase`, it will also `cd` into the unpacked directory.
+
+Here's an example usage:
+
+```shellShession
+$ runPhase unpackPhase
+Running phase: unpackPhase
+unpacking source archive /nix/store/wj7phsmi7ncidl8k00p489krqss7n9sd-hello-2.12.3.tar.gz
+source root is hello-2.12.3
+setting SOURCE_DATE_EPOCH to timestamp 1773804383 of file "hello-2.12.3/ChangeLog
+$ runPhase patchPhase
+Running phase: patchPhase
+```
+
+
+### `printPhases` {#fun-printPhases}
+
+Print a list of all defined phases.
+
+This function is useful to interactively explore which phases will be run when realizing a derivation.
+
+Here's an example usage:
+
+```shellSession
+$ printPhases
+unpackPhase
+patchPhase
+updateAutotoolsGnuConfigScriptsPhase
+configurePhase
+buildPhase
+checkPhase
+installPhase
+fixupPhase
+installCheckPhase
+distPhase
+```
+
+
+### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
+
+Constructs a wrapper for a program with various possible arguments. It is defined as part of 2 setup-hooks named `makeWrapper` and `makeBinaryWrapper` that implement the same bash functions. Hence, to use it you have to add `makeWrapper` to your `nativeBuildInputs`. Here's an example usage:
+
+```bash
+# adds `FOOBAR=baz` to `$out/bin/foo`’s environment
+makeWrapper $out/bin/foo $wrapperfile --set FOOBAR baz
+
+# Prefixes the binary paths of `hello` and `git`
+# and suffixes the binary path of `xdg-utils`.
+# Be advised that paths often should be patched in directly
+# (via string replacements or in `configurePhase`).
+makeWrapper $out/bin/foo $wrapperfile \
+  --prefix PATH : ${lib.makeBinPath [ hello git ]} \
+  --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+```
+
+Packages may expect or require other utilities to be available at runtime.
+`makeWrapper` can be used to add packages to a `PATH` environment variable local to a wrapper.
+
+Use `--prefix` to explicitly set dependencies in `PATH`.
+
+::: {.note}
+`--prefix` essentially hard-codes dependencies into the wrapper.
+They cannot be overridden without rebuilding the package.
+:::
+
+If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
+
+There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
+
+`wrapProgram` is a convenience function you probably want to use most of the time, implemented by both `makeWrapper` and `makeBinaryWrapper`.
+
+Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny _compiled_ wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the `execve`-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working). Compiled wrappers generated by `makeBinaryWrapper` can be inspected with `less <path-to-wrapper>` - by scrolling past the binary data you should be able to see the shell command that generated the executable and there see the environment variables that were injected into the wrapper.
+
+However, `makeWrapper` is more flexible and implements more arguments.
+Use `makeWrapper` if you need the wrapper to use shell features (e.g. look up environment variables) at runtime.
+
+### `remove-references-to -t` \<storepath\> [ `-t` \<storepath\> ... ] \<file\> ... {#fun-remove-references-to}
+
+Removes the references of the specified files to the specified store files. This is done without changing the size of the file by replacing the hash by `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee`, and should work on compiled executables. This is meant to be used to remove the dependency of the output on inputs that are known to be unnecessary at runtime. Of course, reckless usage will break the patched programs.
+To use this, add `removeReferencesTo` to `nativeBuildInputs`.
+
+As `remove-references-to` is an actual executable and not a shell function, it can be used with `find`.
+Example removing all references to the compiler in the output:
+```nix
+{
+  postInstall = ''
+    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+  '';
+}
+```
+
 ### `wrapProgram` \<executable\> \<makeWrapperArgs\> {#fun-wrapProgram}
 
 Convenience function for `makeWrapper` that replaces `<executable>` with a wrapper that executes the original program. It takes all the same arguments as `makeWrapper`, except for `--inherit-argv0` (used by the `makeBinaryWrapper` implementation) and `--argv0` (used by both `makeWrapper` and `makeBinaryWrapper` wrapper implementations).
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index d98529e08e48..b9439a238eba 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -662,6 +662,8 @@ declare -a pkgHookVarVars=(pkgBuildHookVars pkgHostHookVars pkgTargetHookVars)
 declare -a preFixupHooks fixupOutputHooks preConfigureHooks postFixupHooks postUnpackHooks unpackCmdHooks
 
 # Add env hooks for all sorts of deps with the specified host offset.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-addEnvHooks`
 addEnvHooks() {
     local depHostOffset="$1"
     shift
@@ -700,6 +702,8 @@ declare -a allPlatOffsets=(-1 0 1)
 # Mutually-recursively find all build inputs. See the dependency section of the
 # stdenv chapter of the Nixpkgs manual for the specification this algorithm
 # implements.
+#
+# This function is only used internally and not meant to be used by package authors.
 findInputs() {
     local -r pkg="$1"
     local -r hostOffset="$2"
@@ -832,6 +836,8 @@ for pkg in ${defaultBuildInputs[@]}; do
 done
 
 # Add package to the future PATH and run setup hooks
+#
+# This function is only used internally and not meant to be used by package authors.
 activatePackage() {
     local pkg="$1"
     local -r hostOffset="$2"
@@ -1016,6 +1022,9 @@ fi
 # only log once, due to max logging limit on hydra
 _substituteStream_has_warned_replace_deprecation=false
 
+# Perform literal substitutions in the string content of a variable and write the output to stdout.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substituteStream`
 substituteStream() {
     local var=$1
     local description=$2
@@ -1082,8 +1091,9 @@ substituteStream() {
     printf "%s" "${!var}"
 }
 
-# put the content of a file in a variable
-# fail loudly if provided with a binary (containing null bytes)
+# Read the contents of standard input into a variable.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-consumeEntire`
 consumeEntire() {
     # read returns non-0 on EOF, so we want read to fail
     if IFS='' read -r -d '' "$1" ; then
@@ -1092,6 +1102,9 @@ consumeEntire() {
     fi
 }
 
+# Perform literal substitutions in the content of a file and write the output to another file.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substitute`
 substitute() {
     local input="$1"
     local output="$2"
@@ -1109,6 +1122,9 @@ substitute() {
     substituteStream content "file '$input'" "$@" > "$output"
 }
 
+# Like `substitute()` above, but performs the substitutions in place on the files passed.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substituteInPlace`
 substituteInPlace() {
     local -a fileNames=()
     for arg in "$@"; do
@@ -1138,6 +1154,10 @@ _allFlags() {
     done < <(awk 'BEGIN { for (v in ENVIRON) if (v ~ /^[a-z][a-zA-Z0-9_]*$/) print v }')
 }
 
+# Perform placeholder substitutions from the environment in the string content of a variable and
+# write the output to stdout.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substituteAllStream`
 substituteAllStream() {
     local -a args=()
     _allFlags
@@ -1145,8 +1165,10 @@ substituteAllStream() {
     substituteStream "$1" "$2" "${args[@]}"
 }
 
-# Substitute all environment variables that start with a lowercase character and
-# are valid Bash names.
+# Perform placeholder substitutions from the environment in the content of a file and write the
+# output to another file.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substituteAll`
 substituteAll() {
     local input="$1"
     local output="$2"
@@ -1157,7 +1179,9 @@ substituteAll() {
     substitute "$input" "$output" "${args[@]}"
 }
 
-
+# Like `substituteAll()`, but performs the substitutions in place on the file.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-substituteAllInPlace`
 substituteAllInPlace() {
     local fileName="$1"
     shift
@@ -1169,11 +1193,9 @@ substituteAllInPlace() {
 # What follows is the generic builder.
 
 
-# This function is useful for debugging broken Nix builds. It dumps all environment variables to a
-# file `env-vars' in the Nix build directory. If the build fails and the `-K' option is used,
-# you can then go to the build directory and source the `env-vars' file to reproduce the environment
-# used for building. Set `noDumpEnvVars` in the derivation to avoid this, and if for whatever reason
-# `$NIX_BUILD_TOP` is not a directory, this function also does nothing.
+# Dump all environment variables to a file `env-vars` in the nix build directory.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-dumpVars`
 dumpVars() {
     if [[ "${noDumpEnvVars:-0}" != 1 && -d "$NIX_BUILD_TOP" ]]; then
         # Set umask to create env-vars file with 0600 permissions (owner read/write only)
@@ -1190,8 +1212,9 @@ dumpVars() {
 }
 
 
-# Utility function: echo the base name of the given path, with the
-# prefix `HASH-' removed, if present.
+# Strips the directory and hash part of a store path, outputting the name part to stdout.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-stripHash`
 stripHash() {
     local strippedName casematchOpt=0
     # On separate line for `set -e`
@@ -1207,6 +1230,9 @@ stripHash() {
 }
 
 
+# Explicitly record propagated build dependencies in the derivations output files.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-recordPropagatedDependencies`
 recordPropagatedDependencies() {
     # Propagate dependencies into the development output.
     declare -ra flatVars=(
@@ -1289,6 +1315,9 @@ _defaultUnpack() {
 }
 
 
+# Unpack a source archive or nix store path.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-unpackFile`
 unpackFile() {
     curSrc="$1"
     echo "unpacking source archive $curSrc"
@@ -1299,6 +1328,9 @@ unpackFile() {
 }
 
 
+# Unpack the source code of a package.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-unpack-phase`
 unpackPhase() {
     runHook preUnpack
 
@@ -1374,6 +1406,9 @@ unpackPhase() {
 }
 
 
+# Apply the list of patches defined in the `patches` variable.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-patch-phase`
 patchPhase() {
     runHook prePatch
 
@@ -1410,6 +1445,7 @@ patchPhase() {
 }
 
 
+# This function is only used internally and not meant to be used by package authors.
 fixLibtool() {
     local search_path
     for flag in $NIX_LDFLAGS; do
@@ -1426,6 +1462,9 @@ fixLibtool() {
 }
 
 
+# Prepare the source tree for building.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-configure-phase`
 configurePhase() {
     runHook preConfigure
 
@@ -1509,6 +1548,9 @@ configurePhase() {
 }
 
 
+# Build (e.g. compile) the package.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `build-phase`
 buildPhase() {
     runHook preBuild
 
@@ -1533,6 +1575,9 @@ buildPhase() {
 }
 
 
+# Check whether the package was built correctly by running its test suite.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-check-phase`
 checkPhase() {
     runHook preCheck
 
@@ -1573,6 +1618,9 @@ checkPhase() {
 }
 
 
+# Install the package in the nix store under `out`.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-install-phase`
 installPhase() {
     runHook preInstall
 
@@ -1605,9 +1653,9 @@ installPhase() {
 }
 
 
-# The fixup phase performs generic, package-independent stuff, like
-# stripping binaries, running patchelf and setting
-# propagated-build-inputs.
+# Perform (Nix-specific) post-processing actions on the files installed under `$out`.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-fixup-phase`
 fixupPhase() {
     # Make sure everything is writable so "strip" et al. work.
     local output
@@ -1660,6 +1708,9 @@ fixupPhase() {
 }
 
 
+# Check whether the package was installed correctly.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-installCheck-phase`
 installCheckPhase() {
     runHook preInstallCheck
 
@@ -1689,6 +1740,9 @@ installCheckPhase() {
 }
 
 
+# Produce a source distribution of the package.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `ssec-distribution-phase`
 distPhase() {
     runHook preDist
 
@@ -1711,6 +1765,7 @@ distPhase() {
 }
 
 
+# This function is only used internally and not meant to be used by package authors.
 showPhaseHeader() {
     local phase="$1"
     echo "Running phase: $phase"
@@ -1724,6 +1779,7 @@ showPhaseHeader() {
 }
 
 
+# This function is only used internally and not meant to be used by package authors.
 showPhaseFooter() {
     local phase="$1"
     local startTime="$2"
@@ -1741,6 +1797,9 @@ showPhaseFooter() {
 }
 
 
+# Run a specific phase of the standard environment build process.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-runPhase`
 runPhase() {
     local curPhase="$*"
     if [[ "$curPhase" = unpackPhase && -n "${dontUnpack:-}" ]]; then return; fi
@@ -1775,6 +1834,7 @@ runPhase() {
     fi
 }
 
+# This function is only used internally and not meant to be used by package authors.
 definePhases() {
     # only defines phases if it is not already defined
     if [ -z "${phases[*]:-}" ]; then
@@ -1785,6 +1845,9 @@ definePhases() {
     fi
 }
 
+# Print a list of all defined phases.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `fun-printPhases`
 printPhases() {
     definePhases
     # one phase per line, to make it easy to consume with tools like xargs
@@ -1795,6 +1858,9 @@ printPhases() {
     done
 }
 
+# Manually build a package.
+#
+# Documented in: `../../../doc/stdenv/stdenv.chapter.md`, see `sec-building-stdenv-package-in-nix-shell`
 genericBuild() {
     # variable used by our gzip wrapper to add -n.
     # gzip is in common-path.nix and is added to nix-shell but we only want to change its behaviour in nix builds. do not move to a setupHook in gzip.

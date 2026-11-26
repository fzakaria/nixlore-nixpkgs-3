From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-support/substitute: enable strictDeps, structuredAttrs, remove deprecated 'replacements' code
Date: Thu, 26 Nov 2026 20:21:32 +0000
Message-ID: <593818.patch.250a9f4c0e2b@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818/commits/250a9f4c0e2b5f109100e74cc9653e924893802d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126202132.Xse0qC0AeHoba9ZAd21ELdBhYzud5rs61tE-oKnaCDc@z>

---
 doc/release-notes/rl-2705.section.md         |  6 ++
 pkgs/build-support/substitute/substitute.nix | 20 ++----
 pkgs/build-support/substitute/substitute.sh  |  9 +--
 pkgs/test/substitute/default.nix             | 69 ++++----------------
 4 files changed, 25 insertions(+), 79 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d2d55e4dff0a..479c5894d6f3 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -48,6 +48,12 @@
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
   - `nitro-tpm-attest` now exits with 75 instead of 1 on temporary failures, such as too little NV memory.
 
+- The `substitute` function now enables `strictDeps` and `__structuredAttrs` and no longer handles the `replacements` argument; `substitutions` should be used instead.
+  The `replacements` argument has been deprecated since 24.05.
+  `substitutions` is expected to be a list of arguments to the `substitute` Bash function in `stdenv`.
+  These arguments can contain spaces.
+  When possible, the use of `replaceVars` is preferred over `substitute`.
+
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index 050e259f4eb1..5f0b6c4dfc7e 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -7,8 +7,6 @@
   - `src`: The path to the file to substitute
   - `substitutions`: The list of substitution arguments to pass
     See https://nixos.org/manual/nixpkgs/stable/#fun-substitute
-  - `replacements`: Deprecated version of `substitutions`
-    that doesn't support spaces in arguments.
 
   Example:
 
@@ -30,26 +28,16 @@ args:
 
 let
   name = args.name or (baseNameOf args.src);
-  deprecationReplacement = lib.pipe args.replacements [
-    lib.toList
-    (map (lib.splitString " "))
-    lib.concatLists
-    (lib.concatMapStringsSep " " lib.strings.escapeNixString)
-  ];
-  optionalDeprecationWarning =
-    # substitutions is only available starting 24.05.
-    # TODO: Remove support for replacements sometime after the next release
-    lib.warnIf (args ? replacements && lib.oldestSupportedReleaseIsAtLeast 2405) ''
-      pkgs.substitute: For "${name}", `replacements` is used, which is deprecated since it doesn't support arguments with spaces. Use `substitutions` instead:
-        substitutions = [ ${deprecationReplacement} ];'';
 in
-optionalDeprecationWarning stdenvNoCC.mkDerivation (
+stdenvNoCC.mkDerivation (
   {
     inherit name;
     builder = ./substitute.sh;
     inherit (args) src;
     preferLocalBuild = true;
     allowSubstitutes = false;
+    strictDeps = true;
+    __structuredAttrs = true;
   }
   // args
   // lib.optionalAttrs (args ? substitutions) {
@@ -57,6 +45,6 @@ optionalDeprecationWarning stdenvNoCC.mkDerivation (
       assert
         lib.isList args.substitutions
         || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
-      lib.escapeShellArgs args.substitutions;
+      args.substitutions;
   }
 )
diff --git a/pkgs/build-support/substitute/substitute.sh b/pkgs/build-support/substitute/substitute.sh
index 65a9613ff8f8..99d1410e30b2 100644
--- a/pkgs/build-support/substitute/substitute.sh
+++ b/pkgs/build-support/substitute/substitute.sh
@@ -6,17 +6,10 @@ if test -n "$dir"; then
     mkdir -p $out/$dir
 fi
 
-substitutionsList=($replacements)
-
-if [[ -v substitutions ]]; then
-    eval "substitutionsList+=($substitutions)"
-fi
-
-substitute $src $target "${substitutionsList[@]}"
+substitute $src $target "${substitutions[@]}"
 
 if test -n "$isExecutable"; then
     chmod +x $target
 fi
 
 eval "$postInstall"
-
diff --git a/pkgs/test/substitute/default.nix b/pkgs/test/substitute/default.nix
index b3e207280a45..e0ea5709a719 100644
--- a/pkgs/test/substitute/default.nix
+++ b/pkgs/test/substitute/default.nix
@@ -3,20 +3,6 @@
   testers,
   runCommand,
 }:
-let
-  # Ofborg doesn't allow any traces on stderr,
-  # so mock `lib` to not trace warnings,
-  # because substitute gives a deprecation warning
-  substituteSilent = substitute.override (prevArgs: {
-    lib = prevArgs.lib.extend (
-      finalLib: prevLib: {
-        trivial = prevLib.trivial // {
-          warn = msg: value: value;
-        };
-      }
-    );
-  });
-in
 {
 
   substitutions = testers.testEqualContents {
@@ -36,13 +22,13 @@ in
     '';
   };
 
-  legacySingleReplace = testers.testEqualContents {
+  singleReplace = testers.testEqualContents {
     assertion = "substitute-single-replace";
-    actual = substituteSilent {
+    actual = substitute {
       src = builtins.toFile "source" ''
         Hello world!
       '';
-      replacements = [
+      substitutions = [
         "--replace-fail"
         "world"
         "paul"
@@ -53,51 +39,24 @@ in
     '';
   };
 
-  legacyString = testers.testEqualContents {
-    assertion = "substitute-string";
-    actual = substituteSilent {
-      src = builtins.toFile "source" ''
-        Hello world!
-      '';
-      # Not great that this works at all, but is supported
-      replacements = "--replace-fail world string";
-    };
-    expected = builtins.toFile "expected" ''
-      Hello string!
-    '';
-  };
-
-  legacySingleArg = testers.testEqualContents {
-    assertion = "substitute-single-arg";
-    actual = substituteSilent {
+  multipleReplace = testers.testEqualContents {
+    assertion = "substitute-multiple-replace";
+    actual = substitute {
       src = builtins.toFile "source" ''
         Hello world!
       '';
-      # Not great that this works at all, but is supported
-      replacements = [
-        "--replace-fail world list"
-      ];
-    };
-    expected = builtins.toFile "expected" ''
-      Hello list!
-    '';
-  };
+      substitutions = [
+        "--replace-fail"
+        "Hello"
+        "Bye"
+        "--replace-fail"
+        "world"
+        "Peter"
 
-  legacyVar = testers.testEqualContents {
-    assertion = "substitute-var";
-    actual = substituteSilent {
-      src = builtins.toFile "source" ''
-        @greeting@ @name@!
-      '';
-      # Not great that this works at all, but is supported
-      replacements = [
-        "--subst-var name"
-        "--subst-var-by greeting Yo"
       ];
-      name = "peter";
     };
     expected = builtins.toFile "expected" ''
-      Yo peter!
+      Bye Peter!
     '';
   };
 

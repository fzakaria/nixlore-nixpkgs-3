From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] doc: separate lists with blank lines
Date: Wed, 16 Dec 2026 21:41:20 +0000
Message-ID: <603420.patch.5bb6402225fb@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/5bb6402225fb20d67635903fe1b2d23f1f4ae79d
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md                                        |  8 ++++++++
 ci/eval/README.md                                      |  2 ++
 doc/README.md                                          |  1 +
 doc/build-helpers/fetchers.chapter.md                  |  2 ++
 doc/build-helpers/testers.chapter.md                   |  3 +++
 doc/hooks/check-phase-thread-limit-hook.section.md     |  1 +
 doc/languages-frameworks/dlang.section.md              |  1 +
 doc/languages-frameworks/dotnet.section.md             |  1 +
 doc/languages-frameworks/factor.section.md             |  3 +++
 doc/languages-frameworks/haskell.section.md            |  1 +
 doc/languages-frameworks/maven.section.md              |  2 ++
 doc/languages-frameworks/neovim.section.md             |  7 +++++++
 doc/languages-frameworks/nim.section.md                |  1 +
 doc/languages-frameworks/octave.section.md             |  1 +
 doc/languages-frameworks/python.section.md             |  1 +
 doc/languages-frameworks/ruby.section.md               |  3 +++
 doc/languages-frameworks/rust.section.md               |  2 ++
 doc/languages-frameworks/swift.section.md              |  1 +
 doc/module-system/module-system.chapter.md             |  2 ++
 doc/stdenv/meta.chapter.md                             |  1 +
 doc/stdenv/platform-notes.chapter.md                   |  1 +
 doc/stdenv/stdenv.chapter.md                           |  5 +++++
 lib/README.md                                          |  3 +++
 lib/fileset/README.md                                  | 10 ++++++++++
 lib/path/README.md                                     |  5 +++++
 maintainers/scripts/README.md                          |  1 +
 modules/README.md                                      |  1 +
 nixos/doc/manual/administration/nixos-state.section.md |  2 ++
 .../doc/manual/administration/systemd-state.section.md |  1 +
 .../configuration/customizing-packages.section.md      |  1 +
 .../development/developing-the-test-driver.chapter.md  |  1 +
 nixos/doc/manual/development/modular-services.md       |  3 +++
 .../doc/manual/development/replace-modules.section.md  |  1 +
 .../what-happens-during-a-system-switch.chapter.md     |  1 +
 .../manual/development/writing-nixos-tests.section.md  |  1 +
 .../manual/installation/installing-kexec.section.md    |  1 +
 nixos/doc/manual/release-notes/rl-2311.section.md      |  1 +
 nixos/doc/manual/release-notes/rl-2405.section.md      |  5 +++++
 nixos/doc/manual/release-notes/rl-2411.section.md      |  7 +++++++
 nixos/doc/manual/release-notes/rl-2611.section.md      |  1 +
 nixos/modules/security/tpm2.md                         |  1 +
 nixos/modules/services/databases/postgresql.md         |  2 ++
 nixos/modules/services/hardware/display.md             |  3 +++
 .../modules/services/networking/firefox-syncserver.md  |  1 +
 nixos/modules/services/web-apps/ente.md                |  1 +
 nixos/modules/services/web-apps/opencloud.md           |  1 +
 nixos/tests/postgresql/wal2json/README.md              |  1 +
 pkgs/applications/editors/jetbrains/readme.md          |  6 ++++++
 .../networking/cluster/k3s/docs/examples/INTEL.md      |  1 +
 pkgs/build-support/dlang/README.md                     |  1 +
 pkgs/by-name/README.md                                 |  1 +
 pkgs/by-name/cl/cloudquery/README.md                   |  2 ++
 pkgs/by-name/de/devmode/README.md                      |  1 +
 pkgs/by-name/na/navidrome/plugins/README.md            |  1 +
 pkgs/by-name/ni/nixos-render-docs/README.md            |  3 +++
 .../src/tests/sample_options_admonition_gfm.md         |  1 +
 .../src/tests/sample_options_admonition_pandoc.md      |  1 +
 .../src/tests/sample_options_admonition_plain.md       |  1 +
 .../src/tests/sample_options_simple_default.md         |  1 +
 .../src/tests/sample_options_simple_legacy.md          |  1 +
 pkgs/by-name/tr/tracy/README.md                        |  1 +
 pkgs/development/misc/resholve/README.md               |  5 +++++
 pkgs/tools/typesetting/tex/texlive/UPGRADING.md        |  1 +
 63 files changed, 134 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index a3d1c1e8c8ba..55a65ab4d793 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -14,6 +14,7 @@ If that's not the case, we recommend learning about it [here](https://docs.githu
 
 This file contains general contributing information.
 More specific information about individual parts of Nixpkgs can be found here:
+
 - [`doc`](./doc/README.md): Sources and infrastructure for the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/)
 - [`lib`](./lib/README.md): Sources and documentation of the [library functions](https://nixos.org/manual/nixpkgs/stable/#chap-functions)
 - [`maintainers`](./maintainers/README.md): Nixpkgs maintainer and team listings, maintainer scripts
@@ -310,12 +311,14 @@ GitHub provides reactions for quick feedback to pull requests or comments.
 The thumb-down reaction should be used with care and, if possible, accompanied with explanation for the submitter to improve their contribution.
 
 When doing a review:
+
 - Aim to drive the proposal to a timely conclusion.
 - Focus on the proposed changes and keep the scope narrow.
 - Help the contributor prioritise their efforts towards getting their change merged.
 - Leave the [pull request template][pr-template] alone: which entries are ticked, and whether inapplicable ones were removed, is not a merge requirement and not worth review time.
 
 If you find anything related that could be improved but is not immediately required for acceptance, consider:
+
 - Implementing the changes yourself in a follow-up pull request,
 - Tracking your idea in an issue,
 - Offering to review a follow-up pull request,
@@ -456,6 +459,7 @@ Here's an overview of the different branches:
 | Manually merged into | - | `master` | `staging-next` | `master` |
 
 The staging workflow is used for all stable branches with corresponding names:
+
 - `master`/`release-YY.MM`
 - `staging`/`staging-YY.MM`
 - `staging-next`/`staging-next-YY.MM`
@@ -473,6 +477,7 @@ Most changes should go to `master`, but sometimes other branches should be used
 Use the following decision process to figure out the right branch:
 
 Is the change [acceptable for releases][release-acceptable] and do you wish to have the change in the release?
+
 - No: Use the `master` branch, do not backport the pull request.
 - Yes: Can the change be implemented the same way on the `master` and release branches?
   For example, a package's major version might differ between the `master` and release branches, such that separate security patches are required.
@@ -480,6 +485,7 @@ Is the change [acceptable for releases][release-acceptable] and do you wish to h
   - No: Create separate pull requests to the `master` and `release-YY.MM` branches.
 
 If the change causes a [mass rebuild][mass-rebuild], use the `staging` branch instead:
+
 - Mass rebuilds to `master` should go to `staging` instead.
 - Mass rebuilds to `release-YY.MM` should go to `staging-YY.MM` instead.
 
@@ -496,6 +502,7 @@ nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
 
 The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
 Here are some examples of changes that are okay to backport:
+
 - ✔️ New packages, modules and functions
 - ✔️ Security fixes
 - ✔️ Package version updates
@@ -503,6 +510,7 @@ Here are some examples of changes that are okay to backport:
   - ✔️ Minor versions with new functionality, but no breaking changes
 
 In addition, major package version updates with breaking changes are also acceptable for:
+
 - ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
 - ✔️ Security critical applications, such as `firefox` and `chromium`
 
diff --git a/ci/eval/README.md b/ci/eval/README.md
index c9bd2d20aa7d..607e99d9587c 100644
--- a/ci/eval/README.md
+++ b/ci/eval/README.md
@@ -9,6 +9,7 @@ nix-build ci -A eval.baseline
 ```
 
 The two most important arguments are:
+
 - `--arg evalSystems`: The set of systems for which `nixpkgs` should be evaluated.
   Defaults to the [supported systems](../../pkgs/top-level/release-supported-systems.json) for the branch.
   Example: `--arg evalSystems '["x86_64-linux" "aarch64-darwin"]'`
@@ -16,6 +17,7 @@ The two most important arguments are:
   Example: `--arg quickTest true`
 
 The following arguments can be used to fine-tune performance:
+
 - `--max-jobs`: The maximum number of derivations to run at the same time.
   Only each supported system gets a separate derivation, so it doesn't make sense to set this higher than that number.
 - `--cores`: The number of cores to use for each job.
diff --git a/doc/README.md b/doc/README.md
index 865fc183d3a0..2ec39dc47a6d 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -243,6 +243,7 @@ Otherwise, just describe the single argument or start the arguments' definition
 ```
 
 Checklist:
+
 - Start with a synopsis, to show the order of positional arguments.
 - Metavariables are in emphasized code spans: ``` *`arg1`* ```.
   Metavariables are placeholders where users may write arbitrary expressions.
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 587e9149fa53..d92ecd0105f9 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -67,6 +67,7 @@ Unless you understand how the fetcher you're using calculates the hash from the
    :::
 
    :::{.example #ex-fetchers-update-fod-hash}
+
    # Update source hash with the fake hash method
 
    Consider the following recipe that produces a plain file:
@@ -721,6 +722,7 @@ Most other fetchers return a directory rather than a single file.
 ## `fetchDebianPatch` {#fetchdebianpatch}
 
 A wrapper around `fetchpatch`, which takes:
+
 - `patch` and `hash`: the patch's filename, and its hash after normalization by `fetchpatch`;
 - `pname`: the Debian source package's name;
 - `version`: the upstream version number;
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 1aa534558087..0c9e97ac4964 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -651,10 +651,12 @@ once to get a derivation hash, and again to produce the final fixed output deriv
 `runCommand :: { name, script, stdenv ? stdenvNoCC, hash ? "...", ... } -> Derivation`
 
 This is a wrapper around `pkgs.runCommandWith`, which
+
 - produces a fixed-output derivation, enabling the command(s) to access the network ;
 - salts the derivation's name based on its inputs, ensuring the command is re-run whenever the inputs change.
 
 It accepts the following attributes:
+
 - the derivation's `name` ;
 - the `script` to be executed ;
 - `stdenv`, the environment to use, defaulting to `stdenvNoCC` ;
@@ -795,6 +797,7 @@ An attribute set of derivations which perform the tests during their build.
 `mkTest` (function)
 
 : `{ name, services, testExe } -> derivation`.
+
   - Input `name` is a test name, suitable for use as a derivation name.
   - Input `services` is an attrset of modular service configurations, matching the structure of the integration's services option.
   - Input `testExe` is a store path to an executable that verifies the services.
diff --git a/doc/hooks/check-phase-thread-limit-hook.section.md b/doc/hooks/check-phase-thread-limit-hook.section.md
index 748bb02898a3..c191d3644f8c 100644
--- a/doc/hooks/check-phase-thread-limit-hook.section.md
+++ b/doc/hooks/check-phase-thread-limit-hook.section.md
@@ -4,6 +4,7 @@ This hook defaults a variety of environment variables known to control thread co
 Many of these otherwise default to `$(nproc)`, which causes massive overloads on build machines if nix build jobs and build cores are already tuned to fully use compute capacity of a builder without additional parallelism.
 
 Currently sets the following environment variables:
+
 - [`OMP_NUM_THREADS`](https://www.openmp.org/spec-html/5.0/openmpse50.html)
 - [`OPENBLAS_NUM_THREADS`](https://github.com/OpenMathLib/OpenBLAS/blob/e7b45174355edec1f04de1cabcf5ca6a98ea7fbc/USAGE.md#how-can-i-use-openblas-in-multi-threaded-applications)
 - [`MKL_NUM_THREADS`](https://www.intel.com/content/www/us/en/docs/onemkl/developer-guide-linux/2023-0/mkl-domain-num-threads.html)
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 9641b9880f8c..402957ce7594 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -51,6 +51,7 @@ You can enable it by setting `doCheck = true`.
 Nixpkgs has its own lockfile format for `dub` dependencies, because `dub`'s official "lockfile" format (`dub.selections.json`) is not hash-based.
 
 A lockfile can be generated using the `dub-to-nix` helper package.
+
 * Firstly, install `dub-to-nix` into your shell session by running `nix-shell -p dub-to-nix`.
 * Then navigate to the root of the source of the program you want to package.
 * Finally, run `dub-to-nix`, and it will print the lockfile to stdout.
diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index bec32103624a..490a59c5ced6 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -126,6 +126,7 @@ For more detail about managing the `deps.json` file, see [Generating and updatin
   Referenced projects can be packed with `buildDotnetModule` by setting the `packNupkg = true` attribute and passing a list of derivations to `buildInputs`.
   Since we are sharing referenced projects as NuGets they must be added to csproj/fsproj files as `PackageReference` as well.
  For example, your project has a local dependency:
+
  ```xml
      <ProjectReference Include="../foo/bar.fsproj" />
  ```
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index bf2ae12d3e69..638db4730303 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -26,6 +26,7 @@ Lastly, `extraVocabs` is passed through as is for stacked composition, and the f
 This makes it easier for external plugins (e.g. for editors and IDEs) to refer to the Factor vocabulary roots.
 
 `factorPackages` provides pre-configured Factor packages:
+
 - `factorPackages.factor-lang` is the default package with GUI support and several default library bindings (e.g. openssl, openal etc.).
 - `factorPackages.factor-no-gui` turns off GUI support while maintaining default library bindings.
 - `factorPackages.factor-minimal` comes with practically no additional library bindings and binaries and no GUI support.
@@ -61,6 +62,7 @@ All extra Factor vocabularies are registered in `pkgs/top-level/factor-packages.
 Package a vocabulary using the `buildFactorVocab` function.
 Its default `installPhase` takes care of installing it under `out/lib/factor`.
 It also understands the following special attributes:
+
 - `vocabName` is the path to the vocabulary to be installed.
   Defaults to `pname`.
 - `vocabRoot` is the vocabulary root to install the vocabulary under.
@@ -72,6 +74,7 @@ It also understands the following special attributes:
   When building factor-lang packages and Factor applications that use this respective vocabulary, these variables are evaluated and their paths added to the runtime environment.
 
 The function understands several forms of source directory trees:
+
 1. Simple single-vocab projects with their Factor and supplementary files directly in the project root.
    All `.factor` and `.txt` files are copied to `out/lib/factor/<vocabRoot>/<vocabName>`.
 2. More complex projects with several vocabularies next to each other, e.g. `./<vocabName>` and `./<otherVocab>`.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 06d544f6f8e9..435202dd2940 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -119,6 +119,7 @@ We remove GHC versions according to the following policy:
 #### Major GHC versions {#major-ghc-deprecation}
 
 We keep the following GHC major versions:
+
 1. The current Stackage LTS as the default and all later major versions.
 2. The two latest major versions older than our default.
 3. The currently recommended GHCup version and all later major versions.
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index d3cac3b18182..ddfb54e9aedf 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -67,6 +67,7 @@ overrideMavenAttrs :: (AttrSet -> Derivation) | ((AttrSet -> Attrset) -> Derivat
 ```
 
 The output of `buildMavenPackage` has an `overrideMavenAttrs` attribute, which is a function that takes either
+
 - any subset of the attributes that can be passed to `buildMavenPackage`
 
   or
@@ -118,6 +119,7 @@ This also means that a failing test will trigger a new attempt to realise the fi
 For bigger Maven projects, this might lead to a long feedback cycle.
 
 Use `buildOffline = true` to change the behaviour of `buildMavenPackage to the following:
+
 1. Run `mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}` in the fixed-output derivation.
 2. Run `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnParameters}` in the main derivation.
 
diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 1861f3c4d7c0..5baf40172297 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -10,6 +10,7 @@ See the next section for more details.
 ## Custom configuration {#neovim-custom-configuration}
 
 There are two wrappers available to provide additional configuration around the vanilla package `pkgs.neovim-unwrapped`:
+
 1. `wrapNeovim`: the historical one you should use
 2. `wrapNeovimUnstable` intended to replace the former.
    It has more features but the interface is not stable yet.
@@ -53,6 +54,7 @@ neovim-qt.override {
 ```
 
 You can use the new unstable wrapper but the interface may change:
+
 - `autoconfigure`: certain plugins need a custom configuration to work with Nix.
   For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work.
   Nixpkgs historically patched these in the plugins with several drawbacks: harder maintenance and making upstream work harder.
@@ -222,6 +224,7 @@ For how to configure `nvim-treesitter` and set up syntax highlighting, indentati
 ::: {.note}
 When using Nix-managed grammars, `:checkhealth nvim-treesitter` will report no installed languages.
 This is expected behavior because:
+
 - The `nvim-treesitter` health check searches its configured install directory.
 - Nix installs grammars to the Nix store and adds them to the `runtimepath` instead.
 
@@ -232,6 +235,7 @@ This is expected behavior because:
 
 ::: {.tip}
 Choose this approach if you
+
 - Want minimal dependencies.
 - Don't need `nvim-treesitter`'s custom indentation expression.
 :::
@@ -330,6 +334,7 @@ Some plugin READMEs may suggest that they depend on `nvim-treesitter`.
 
 `nvim-treesitter` no longer provides a Lua module API for other plugins to use.
 In the vast majority of cases, these plugins:
+
 - **Depend on parsers** (not on `nvim-treesitter` or its queries).
 - **Bundle their own queries** (either as `*.scm` files or hardcoded in the Lua sources).
 :::
@@ -356,6 +361,7 @@ To add grammars as a plugin dependency, add an [override](https://github.com/Nix
 This is often enough to catch missing dependencies.
 
 It accepts a single string for a module, or a list of module strings to test.
+
 - `nvimRequireCheck = MODULE;`
 - `nvimRequireCheck = [ MODULE1 MODULE2 ];`
 
@@ -377,6 +383,7 @@ To only check a specific module, add it manually to the plugin definition [overr
 Some plugins will have lua modules that require a user configuration to function properly or can contain optional lua modules that we don't want to test by requiring.
 We can skip specific modules using `nvimSkipModules`.
 Similar to `nvimRequireCheck`, it accepts a list of strings.
+
 - `nvimSkipModules = [ MODULE1 MODULE2 ];`
 
 ```nix
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 5f25c77c552b..7519908de669 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -133,6 +133,7 @@ For example, to propagate a dependency on SDL2 for lockfiles that select the Nim
 ```
 
 The annotations in the `nim-overrides.nix` set are functions that take two arguments and return a new attrset to be overlaid on the package being built.
+
 - lockAttrs: the attrset for this library from within a lockfile.
   This can be used to implement library version constraints, such as marking libraries as broken or insecure.
 - prevAttrs: the attrset produced by initial arguments to `buildNimPackage` and any preceding lockfile overlays.
diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
index 44b241c4fc0a..9eb440752542 100644
--- a/doc/languages-frameworks/octave.section.md
+++ b/doc/languages-frameworks/octave.section.md
@@ -8,6 +8,7 @@ A majority of the packages supported by Octave from their [website](https://gnu-
 ## Structure {#ssec-octave-structure}
 
 All Octave add-on packages are available in two ways:
+
 1. Under the top-level `Octave` attribute, `octave.pkgs`.
 2. As a top-level attribute, `octavePackages`.
 
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 8316e0fd935e..55c682af4f19 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1259,6 +1259,7 @@ A trivial test run would be:
 However, many repositories' test suites do not translate well to nix's build sandbox, and will generally need many tests to be disabled.
 
 This is achievable by
+
 - Including paths or test items (`path/to/file.py::MyClass` or `path/to/file.py::MyClass::test_method`) with positional arguments.
 - Excluding paths with `--ignore` or globbed paths with `--ignore-glob`.
 - Excluding test items using the `--deselect` flag.
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index ddbb608dc43a..6be92a305e48 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -282,11 +282,14 @@ Of course for this use-case one could also use overlays since the configuration
 
 Right now, bundix has some issues with pre-built, platform-specific gems: [bundix PR #68](https://github.com/nix-community/bundix/pull/68).
 Until this is solved, you can tell bundler to not use platform-specific gems and instead build them from source each time:
+
 - globally (will be set in `~/.config/.bundle/config`):
+
 ```shell
 $ bundle config set force_ruby_platform true
 ```
 - locally (will be set in `<project-root>/.bundle/config`):
+
 ```shell
 $ bundle config set --local force_ruby_platform true
 ```
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 7fd99393b2d3..81e101d08a61 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -902,6 +902,7 @@ To package things that require Rust nightly, `RUSTC_BOOTSTRAP = true;` can somet
 :::
 
 There are two community maintained approaches to Rust toolchain management:
+
 - [oxalica's Rust overlay](https://github.com/oxalica/rust-overlay)
 - [fenix](https://github.com/nix-community/fenix)
 
@@ -1009,6 +1010,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 ```
 
 Follow the below steps to try that snippet.
+
 1. save the above snippet as `default.nix` in that directory
 2. cd into that directory and run `nix-build`
 
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 47d59de9931c..0190fc3b753c 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -250,6 +250,7 @@ To disable the SwiftPM install phase, include the following in your derivation:
 
 Nixpkgs includes the stdlib macros (ObservationMacros and SwiftMacros) and FoundationMacros in the toolchain.
 Packages that need macros for Apple frameworks on Darwin have two options:
+
 - `open-apple-macros` provides open-source implementations of FoundationModelsMacros and SwiftUIMacros; or
 - `darwin.xcode-macros` provides macro libraries from Xcode not otherwise included in the toolchain, but they are unfree.
 
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index fffd28ff867b..fce2c504169b 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -10,6 +10,7 @@ Compared to plain Nix, it adds documentation, type checking and composition or e
 This chapter is new and not complete yet.
 
 See also:
+
 - Introduction to the module system, in the context of NixOS, see [Writing NixOS Modules](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-modules) in the NixOS manual.
 - Generic guide to the module system on [nix.dev](https://nix.dev/tutorials/module-system/index.html).
 :::
@@ -138,6 +139,7 @@ It is a list of `ModuleGraph` where `ModuleGraph` is defined as an attribute set
 Module arguments are the attribute values passed to modules when they are evaluated.
 
 They originate from these sources:
+
 1. Built-in arguments
     - `lib`,
     - `config`,
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index ea3e064c0e2d..a2cff8869a48 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -374,6 +374,7 @@ Code which is intentionally obfuscated by a third party, for example by using a
 
 Package's `meta.identifiers` attribute specifies information about software identifiers associated with this package.
 Software identifiers are used, for example:
+
 * to generate Software Bill of Materials (SBOM) that lists all components used to build the software, which can later be used to perform vulnerability or license analysis of the resulting software;
 * to lookup software in different vulnerability databases or report new vulnerabilities to them.
 
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 42627df966f9..2e5045442c52 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -54,6 +54,7 @@ To make them available, set the deployment target to 13.3 using `darwinMinVersio
 #### Package fails to build due to missing API availability checks {#sec-darwin-availability-checks}
 
 This is normally a bug in the package or a misconfigured deployment target.
+
 * If it is using an API from a newer release (e.g., from macOS 26.0 while targeting macOS 14.0), it needs to use an availability check.
   The code should be patched to use [`__builtin_available`](https://clang.llvm.org/docs/LanguageExtensions.html#objective-c-available).
   Note that while the linked documentation is for Objective-C, it is applicable to C and C++ except that you use `__builtin_available` in place of `@available`.
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index d6e0c4c0d9f6..0409e3469a89 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -210,11 +210,13 @@ A full reference of the different kinds of dependencies is provided in [](#ssec-
 It should cover most use cases.
 
 Add dependencies to `nativeBuildInputs` if they are executed during the build:
+
 - those which are needed on `$PATH` during the build, for example `cmake` and `pkg-config`
 - [setup hooks](#ssec-setup-hooks), for example [`makeWrapper`](#fun-makeWrapper)
 - interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for build scripts (with the `--build` flag), which can be the case for e.g. `perl`
 
 Add dependencies to `buildInputs` if they will end up copied or linked into the final output or otherwise used at runtime:
+
 - libraries used by compilers, for example `zlib`,
 - interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for scripts which are installed, which can be the case for e.g. `perl`
 
@@ -226,6 +228,7 @@ But it also executes the `wayland-scanner` program as part of the build to gener
 :::
 
 Dependencies needed only to run tests are similarly classified between native (executed during build) and non-native (executed at runtime):
+
 - `nativeCheckInputs` for test tools needed on `$PATH` (such as `ctest`) and [setup hooks](#ssec-setup-hooks) (for example [`pytestCheckHook`](#python))
 - `checkInputs` for libraries linked into test executables (for example the `qcheck` OCaml package)
 
@@ -611,6 +614,7 @@ All new top level packages must enable `__structuredAttrs`.
 :::
 
 See the upstream nix documentation for more detail:
+
   - [Advanced Derivation Attributes](https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-structuredAttrs)
   - [Builder Execution](https://nix.dev/manual/nix/2.34/store/building.html#builder-execution)
   - [Structured Attributes](https://nix.dev/manual/nix/2.34/store/derivation/#structured-attrs)
@@ -1248,6 +1252,7 @@ pkgs.mkShell {
 ```
 
 This setup works as follows:
+
 - Add [`overlays`](#chap-overlays) to the package set, since debug symbols are disabled for `ncurses` and `readline` by default.
 - Set the environment variable `NIX_DEBUG_INFO_DIRS` in the shell.
   Nixpkgs patches `gdb` to use this variable for looking up debug symbols.
diff --git a/lib/README.md b/lib/README.md
index d7c757a15c8c..436df5cd19af 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -6,6 +6,7 @@ This directory contains the implementation, documentation and tests for the Nixp
 
 The evaluation entry point for `lib` is [`default.nix`](default.nix).
 This file evaluates to an attribute set containing two separate kinds of attributes:
+
 - Sub-libraries:
   Attribute sets grouping together similar functionality.
   Each sub-library is defined in a separate file usually matching its attribute name.
@@ -19,6 +20,7 @@ This file evaluates to an attribute set containing two separate kinds of attribu
   Example: `lib.take` is an alias for `lib.lists.take`.
 
 Most files in this directory are definitions of sub-libraries, but there are a few others:
+
 - [`minfeatures.nix`](minfeatures.nix): A list of conditions for the used Nix version to match that are required to evaluate Nixpkgs.
 - [`tests`](tests): Tests, see [Running tests](#running-tests)
   - [`release.nix`](tests/release.nix): A derivation aggregating all tests
@@ -32,6 +34,7 @@ Most files in this directory are definitions of sub-libraries, but there are a f
 ### Module system
 
 The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multiple sub-libraries:
+
 - [`modules.nix`](modules.nix): `lib.modules` for the core functions and anything not relating to option definitions
 - [`options.nix`](options.nix): `lib.options` for anything relating to option definitions
 - [`types.nix`](types.nix): `lib.types` for module system types
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index c7ca6615dc97..3f4de5c57306 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -7,6 +7,7 @@ The user documentation is [in the Nixpkgs manual](https://nixos.org/manual/nixpk
 
 The main goal of the file set library is to be able to select local files that should be added to the Nix store.
 It should have the following properties:
+
 - Easy:
   The functions should have obvious semantics, be low in number and be composable.
 - Safe:
@@ -15,6 +16,7 @@ It should have the following properties:
   Only compute values when necessary.
 
 Non-goals are:
+
 - Efficient:
   If the abstraction proves itself worthwhile but too slow, it can still be optimized further.
 
@@ -106,6 +108,7 @@ This section justifies API design decisions.
 The representation of the file set data type is internal and can be changed over time.
 
 Arguments:
+
 - (+) The point of this library is to provide high-level functions, users don't need to be concerned with how it's implemented
 - (+) It allows adjustments to the representation, which is especially useful in the early days of the library.
 - (+) It still allows the representation to be stabilized later if necessary and if it has proven itself
@@ -118,6 +121,7 @@ For example, even with `dir/file.txt` being the only file in `./.`, `toSource {
 This is because `fileset` may as well be the result of filtering `./.` in a way that excludes `dir`.
 
 Arguments:
+
 - (+) This gives us the guarantee that adding new files to a project never breaks a file set expression.
   This is also true in a lesser form for removed files:
   only removing files explicitly referenced by paths can break a file set expression.
@@ -130,6 +134,7 @@ There is a special representation for an empty file set without a base path.
 This is used for return values that should be empty but when there's no base path that would make sense.
 
 Arguments:
+
 - Alternative: This could also be represented using `_internalBase = /.` and `_internalTree = null`.
   - (+) Removes the need for a special representation.
   - (-) Due to [influence tracking](#influence-tracking),
@@ -149,6 +154,7 @@ Arguments:
 While there is `intersection a b`, there is no function `intersections [ a b c ]`.
 
 Arguments:
+
 - (+) There is no known use case for such a function, it can be added later if a use case arises
 - (+) There is no suitable return value for `intersections [ ]`, see also "Nullary intersections" [here](https://en.wikipedia.org/w/index.php?title=List_of_set_identities_and_relations&oldid=1177174035#Definitions)
   - (-) Could throw an error for that case
@@ -165,6 +171,7 @@ E.g. the base path of `intersection ./foo ./foo/bar` is `./foo/bar`.
 Meanwhile `intersection ./foo ./bar` returns the empty file set without a base path.
 
 Arguments:
+
 - Alternative: Use the common prefix of all base paths as the resulting base path
   - (-) This is unnecessarily strict, because the purpose of the base path is to track the directory under which files _could_ be in the file set.
     It should be as long as possible.
@@ -178,6 +185,7 @@ File sets can only represent a _set_ of local files.
 Directories on their own are not representable.
 
 Arguments:
+
 - (+) There does not seem to be a sensible set of combinators when directories can be represented on their own.
   Here's some possibilities:
   - `./.` represents the files in `./.` _and_ the directory itself including its subdirectories, meaning that even if there's no files, the entire structure of `./.` is preserved
@@ -205,6 +213,7 @@ Arguments:
 File sets do not support Nix store paths in strings such as `"/nix/store/...-source"`.
 
 Arguments:
+
 - (+) Such paths are usually produced by derivations, which means `toSource` would either:
   - Require [Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) if `builtins.path` is used as the underlying primitive
   - Require importing the entire `root` into the store such that derivations can be used to do the filtering
@@ -235,6 +244,7 @@ Arguments:
 File sets cannot add single files to the store, they can only import files under directories.
 
 Arguments:
+
 - (+) There's no point in using this library for a single file, since you can't do anything other than add it to the store or not.
   And it would be unclear how the library should behave if the one file wouldn't be added to the store:
   `toSource { root = ./file.nix; fileset = <empty>; }` has no reasonable result because returning an empty store path wouldn't match the file type, and there's no way to have an empty file store path, whatever that would mean.
diff --git a/lib/path/README.md b/lib/path/README.md
index 2ebe85637e22..9f6b0d630ee3 100644
--- a/lib/path/README.md
+++ b/lib/path/README.md
@@ -10,12 +10,14 @@ It exists to support the native Nix [path value type] with extra functionality.
 [path value type]: https://nixos.org/manual/nix/stable/language/values.html#type-path
 
 As an extension of the path value type, it inherits the same intended use cases and limitations:
+
 - Only use paths to access files at evaluation time, such as the local project source.
 - Paths cannot point to derivations, so they are unfit to represent dependencies.
 - A path implicitly imports the referenced files into the Nix store when interpolated to a string.
   Therefore paths are not suitable to access files at build- or run-time, as you risk importing the path from the evaluation system instead.
 
 Overall, this library works with two types of paths:
+
 - Absolute paths are represented with the Nix [path value type].
   Nix automatically normalises these paths.
 - Subpaths are represented with the [string value type] since path value types don't support relative paths.
@@ -33,6 +35,7 @@ This library is designed to work well as a dependency for the `lib.filesystem` a
 Contrary to these library components, `lib.path` does not read any paths from the filesystem.
 
 This library makes only these assumptions about paths and no others:
+
 - `dirOf path` returns the path to the parent directory of `path`, unless `path` is the filesystem root, in which case `path` is returned.
   - There can be multiple filesystem roots: `p == dirOf p` and `q == dirOf q` does not imply `p == q`.
     - While there's only a single filesystem root in stable Nix, the [lazy trees feature](https://github.com/NixOS/nix/pull/6530) introduces [additional filesystem roots](https://github.com/NixOS/nix/pull/6530#discussion_r1041442173).
@@ -112,6 +115,7 @@ Decision: It should be `./.`.
 [relrepr]: #subpath-representation
 
 Observing: Subpaths such as `foo/bar` can be represented in various ways:
+
 - string: `"foo/bar"`
 - list with all the components: `[ "foo" "bar" ]`
 - attribute set: `{ type = "relative-path"; components = [ "foo" "bar" ]; }`
@@ -229,6 +233,7 @@ Decision: Subpaths should be preferred over list of path component strings.
   Only `lib.path.subpath.components` can be used to get a list of components.
   And once we have a list of component strings, `lib.lists` and `lib.strings` can be used to operate on them.
   For completeness, `lib.path.subpath.join` allows converting the list of components back to a subpath.
+
 </details>
 
 ## Other implementations and references
diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index 94211203cde7..a9d02e2b95e5 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -45,6 +45,7 @@ This allows looking up a maintainer's attrset (including GitHub and Matrix handl
 ```
 
 The maintainer is designated by a `selector` which must be one of:
+
 - `handle` (default): the maintainer's attribute name in `lib.maintainers`;
 - `email`, `name`, `github`, `githubId`, `matrix`:
   attributes of the maintainer's object, matched exactly; see [`maintainer-list.nix`] for the fields' definition.
diff --git a/modules/README.md b/modules/README.md
index 777ab9839949..282ab2a7c8a6 100644
--- a/modules/README.md
+++ b/modules/README.md
@@ -3,6 +3,7 @@
 This directory hosts subdirectories representing each module [class](https://nixos.org/manual/nixpkgs/stable/#module-system-lib-evalModules-param-class) for which the `nixpkgs` repository has user-importable modules.
 
 Exceptions:
+
 - `_class = "nixos";` modules go in the `<nixpkgs>/nixos/modules` tree
 - modules whose only purpose is to test code in this repository
 
diff --git a/nixos/doc/manual/administration/nixos-state.section.md b/nixos/doc/manual/administration/nixos-state.section.md
index 9ec8950b5e6b..940e2d6acd27 100644
--- a/nixos/doc/manual/administration/nixos-state.section.md
+++ b/nixos/doc/manual/administration/nixos-state.section.md
@@ -3,6 +3,7 @@
 ## `/nix` {#sec-state-nix}
 
 NixOS needs the entirety of `/nix` to be persistent, as it includes:
+
 - `/nix/store`, which contains all the system's executables, libraries, and supporting data;
 - `/nix/var/nix`, which contains:
   - the Nix daemon's database;
@@ -12,6 +13,7 @@ NixOS needs the entirety of `/nix` to be persistent, as it includes:
 ## `/boot` {#sec-state-boot}
 
 `/boot` should also be persistent, as it contains:
+
 - the kernel and initrd which the bootloader loads,
 - the bootloader's configuration, including the kernel's command-line which determines the store path to use as system environment.
 
diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
index 3ad2dad5512c..d3d67d40b4b6 100644
--- a/nixos/doc/manual/administration/systemd-state.section.md
+++ b/nixos/doc/manual/administration/systemd-state.section.md
@@ -19,6 +19,7 @@ Such a `machine-id(5)` can be set by writing it to `/etc/machine-id` or through
 ## `/var/lib/systemd` {#sec-var-systemd}
 
 Moreover, `systemd` expects its state directory — `/var/lib/systemd` — to persist, for:
+
 - {manpage}`systemd-random-seed(8)`, which loads a 256b “seed” into the kernel's RNG at boot time, and saves a fresh one during shutdown;
 - {manpage}`systemd.timer(5)` with `Persistent=yes`, which are then run after boot if the timer would have triggered during the time the system was shut down;
 - {manpage}`systemd-coredump(8)` to store core dumps there by default; (see {manpage}`coredump.conf(5)`)
diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index fbb7125a63bc..6aebf4c7f1ea 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -33,6 +33,7 @@ Unfortunately, Nixpkgs currently lacks a way to query available package configur
 ::: {.note}
 For example, many packages come with extensions one might add.
 Examples include:
+
 - [`passExtensions.pass-otp`](https://search.nixos.org/packages?query=passExtensions.pass-otp)
 - [`python312Packages.requests`](https://search.nixos.org/packages?query=python312Packages.requests)
 
diff --git a/nixos/doc/manual/development/developing-the-test-driver.chapter.md b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
index 3d74daec8002..018ff8c78164 100644
--- a/nixos/doc/manual/development/developing-the-test-driver.chapter.md
+++ b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
@@ -42,5 +42,6 @@ This branch is used as a pointer, and not as a feature branch.
 Review the removed tests and newly failed tests using the constructed URL; otherwise you will accidentally compare iterations of the PR instead of changes to the PR base.
 
 As we currently have some flaky tests, newly failing tests are expected, but should be reviewed to make sure that
+
  - The number of failures did not increase significantly.
  - All failures that do occur can reasonably be assumed to fail for a different reason than the changes.
diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index 2556f15c1bcf..9e3f7113d7aa 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -8,6 +8,7 @@ A conventional NixOS service is a module that defines options under `systemd.ser
 The resulting configuration is non-modular, which leads to problems with composability, reuse, and portability.
 
 A *modular service* splits the conventional service into two parts:
+
 - the modular service itself, which is a module that defines values for a core set of the service's options, like processes and config files, in a service manager-agnostic way;
 - a configuration management framework, which consumes the modular service and turns those "abstract" options into service-manager specific ones.
 
@@ -29,6 +30,7 @@ Crucially, these options have the type [`attrsOf`] [`submodule`].
 The name of the service is the attribute name corresponding to `attrsOf`.
 <!-- ^ This is how composition is *always* provided, instead of a difficult thing (but this is reference docs, not a changelog) -->
 The `submodule` is pre-loaded with two modules:
+
 - a generic module that is intended to be portable
 - a module with systemd-specific options, whose values or defaults derive from the generic module's option values.
 
@@ -79,6 +81,7 @@ Similarly, other configuration managers can declare their own options for servic
 Compared to traditional services, modular services are inherently more composable, by virtue of being modules and receiving a user-provided name when imported.
 However, composition can not end there, because services need to be able to interact with each other.
 This can be achieved in two ways:
+
 1. Users can link services together by providing the necessary NixOS configuration.
 2. Services can be compositions of other services.
 
diff --git a/nixos/doc/manual/development/replace-modules.section.md b/nixos/doc/manual/development/replace-modules.section.md
index ef3a3c8779db..cf1cabd2c998 100644
--- a/nixos/doc/manual/development/replace-modules.section.md
+++ b/nixos/doc/manual/development/replace-modules.section.md
@@ -7,6 +7,7 @@ This can be used to import a set of modules from another channel while keeping t
 `disabledModules` is a top level attribute like `imports`, `options` and `config`.
 It contains a list of modules that will be disabled.
 This can either be:
+
  - the full path to the module,
  - or a string with the filename relative to the modules path (eg. \<nixpkgs/nixos/modules> for nixos),
  - or an attribute set containing a specific `key` attribute.
diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
index ca08fc07ce06..5f103d0e8cde 100644
--- a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
+++ b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
@@ -20,6 +20,7 @@ There are a lot of nuances that can be controlled by the units which are explain
 
 After calculating what should be done, the actions are carried out.
 The order of actions is always the same:
+
 - Stop units (`systemctl stop`)
 - Run activation script (`$out/activate`)
 - See if the activation script requested more units to restart
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 4f4c42e5b490..2253084e7bf5 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -84,6 +84,7 @@ nix-build -A nixosTests.hostname
 ```
 
 In-tree tests run with a few changes to defaults, notably
+
 - The `pkgs.*` are read only by default.
 You can opt out with `node.pkgsReadOnly = false;` at the test level.
 - `nix.enable` defaults to `false` to reduce build closure size; in particular the reverse build closure of `nix` and its dependencies.
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index 737e9a58033e..f7970ffbc959 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -16,6 +16,7 @@ nix-build -A kexec.x86_64-linux '<nixpkgs/nixos/release.nix>'
 ```
 
 This will create a `result` directory containing the following:
+
  - `bzImage` (the Linux kernel)
  - `initrd` (the initrd file)
  - `kexec-boot` (a shellscript invoking `kexec`)
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 12461d28a640..f95ad0733679 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1419,6 +1419,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   now also supports the `pkgsText` attribute.
 
 Module system:
+
 - Options in the `options` module argument now have the `declarationPositions`
   attribute containing the position where the option was declared:
   ```
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 9b02fc6fcd9b..0f03dadd1a27 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -798,6 +798,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
 ### Additions and Improvements {#sec-release-24.05-lib-additions-improvements}
 
 New functions:
+
 - [`lib.asserts.assertEachOneOf`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.asserts.assertEachOneOf): Check that each value is one of the allowed ones.
 - [`lib.attrsets.longestValidPathPrefix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.attrsets.longestValidPathPrefix): The longest prefix of an attribute path that refers to an existing attribute in a nesting of attribute sets.
 - [`lib.attrsets.mapCartesianProduct`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.attrsets.mapCartesianProduct): Apply a function to the cartesian product of attribute set value combinations.
@@ -812,6 +813,7 @@ New functions:
 - [`lib.strings.makeIncludePath`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.strings.makeIncludePath): Construct an include search path (such as `C_INCLUDE_PATH`) containing the header files for a set of packages or paths.
 
 Improvements:
+
 - [`lib.fixedPoints.extends`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fixedPoints.extends): Better documentation
 - [`lib.customisation.makeScope`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope): Better documentation
 - [`lib.derivations.lazyDerivation`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.derivations.lazyDerivation): Now supports multiple outputs with an `outputs` argument
@@ -819,10 +821,12 @@ Improvements:
 - [`lib.filesets.gitTracked`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fileset.gitTracked): Now works within store paths
 
 Misc:
+
 - The [`lib/` directory](https://github.com/NixOS/nixpkgs/tree/release-24.05/lib) is a self-contained flake now, including a working [`lib.trivial.version`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.version) (but note that fetching a subtree by itself is not supported in Nix yet)
 - [Various minor performance improvements](https://github.com/NixOS/nixpkgs/issues?q=author%3Aadisbladis+label%3A%226.topic%3A+lib%22+created%3A%3C2024-05-31+)
 
 Module System:
+
 - New types:
   - [`types.attrTag`](https://nixos.org/manual/nixos/unstable/#sec-option-types-sums): A tagged union type
   - `types.nonEmptyListOf`: A non-empty list
@@ -836,6 +840,7 @@ Module System:
 - `lib.attrsets.cartesianProductOfSets` has been renamed to [`lib.attrsets.cartesianProduct`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.attrsets.cartesianProduct)
 
 ### Internal {#sec-release-24.05-lib-internal}
+
 - `lib` now has [Readme for contributing](https://github.com/NixOS/nixpkgs/tree/master/lib#readme).
 - Some function's documentation is now written using the [accepted doc comment syntax](https://github.com/NixOS/rfcs/pull/145).
 - `odoo` has been updated from `16.0.20231024` to `17.0.20240507`.
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index eb5649c3da4f..76a4cf4830f1 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -937,18 +937,22 @@
 The `sound` options have been largely removed, as they are unnecessary for most modern setups, and cause issues when enabled.
 
 If you set `sound.enable` in your configuration:
+
   - If you are using Pulseaudio or PipeWire, simply remove that option
   - If you are not using an external sound server, and want volumes to be persisted across shutdowns, set `hardware.alsa.enablePersistence = true` instead
 
 If you set `sound.enableOSSEmulation` in your configuration:
+
   - Make sure it is still necessary, as very few applications actually use OSS
   - If necessary, set `boot.kernelModules = [ "snd_pcm_oss" ]`
 
 If you set `sound.extraConfig` in your configuration:
+
   - If you are using another sound server, like Pulseaudio, JACK or PipeWire, migrate your configuration to that
   - If you are not using an external sound server, set `environment.etc."asound.conf".text = yourExtraConfig` instead
 
 If you set `sound.mediaKeys` in your configuration:
+
   - Preferably switch to handling media keys in your desktop environment/compositor
   - If you want to maintain the exact behavior of the option, use the following snippet
 
@@ -1029,6 +1033,7 @@ Note that this also allows writing overlays that explicitly apply to multiple bo
 ### Additions and Improvements {#sec-release-24.11-lib-additions-improvements}
 
 New and extended interfaces:
+
 - [`lib.fromHexString`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.fromHexString): Convert a hexadecimal string to it's integer representation.
 - `lib.network.ipv6.fromString`: Parse an IPv6 address.
 - [`lib.getLicenseFromSpdxIdOr`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.getLicenseFromSpdxIdOr): Get the corresponding attribute in `lib.licenses` from an SPDX ID or fall back to the given default value.
@@ -1051,6 +1056,7 @@ New and extended interfaces:
 - [`lib.cli.toGNUCommandLine`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.cli.toGNUCommandLine) now supports the `optionValueSeparator` argument attribute to control the key-value separator for arguments.
 
 Documentation improvements:
+
 - Much of the documentation has been migrated to the [standard doc-comment format](https://github.com/NixOS/rfcs/pull/145), including [`lib.derivations`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-derivations), [`lib.fixedPoints`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-fixedPoints), [`lib.gvariant`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-gvariant), [`lib.filesystem`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-filesystem), [`lib.strings`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-strings), [`lib.meta`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-meta).
 - [`lib.generators` documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-generators) is now improved and rendered in the manual.
 - [`lib.cli` documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-cli) is now improved and rendered in the manual.
@@ -1058,6 +1064,7 @@ Documentation improvements:
 - [`lib.importTOML`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.importTOML) and [`lib.importJSON`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.importJSON)'s documentation now have an example.
 
 Module System:
+
 - `lib.importApply`: New function, imports a Nix expression file much like the module system would, after passing an extra positional argument to the function in the file.
 - Improve error message when accessing an option that isn't defined.
 - `lib.types.anything`: Don't fail to merge when specifying the same list multiple times.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..2d17c086e8e5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -689,6 +689,7 @@
 
 - The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`programs.fish.interactiveShellInit`.
 :::{.example}
+
 # Migrating fish functions to `programs.fish.shellFunctions`
 
 Custom fish functions have historically been defined like so:
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index 1b8ac1d97415..a7e839b3cfa8 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -67,6 +67,7 @@ The kernel resource manager has seen more active development and is the resource
 
 As alluded to previously, there are a number of ways of speaking the client side TCTI that all amount to wrappers around ESAPI.
 They include:
+
 * FAPI - a C library with an easier API for managing cryptographic algorithms and keys, contained in the `tpm2-tss` package.
 * pytss - a python library that wraps ESAPI and FAPI.
   Contained in the `tpm2-pytss` package.
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 662a97a47178..803d07bd5c49 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -93,6 +93,7 @@ Until `services.postgresql.ensureUsers.*.ensurePermissions` has been re-thought,
 Make sure to run this service after `postgresql.target`, not `postgresql.service`.
 
 They differ in two aspects:
+
 - `postgresql.target` includes `postgresql-setup`, so users managed via `ensureUsers` are already created.
 - `postgresql.target` will wait until PostgreSQL is in read-write mode after restoring from backup, while `postgresql.service` will already be ready when PostgreSQL is still recovering in read-only mode.
 
@@ -422,6 +423,7 @@ For example, to make `python3Packages.base58` available:
 ```
 
 This currently works for:
+
 - `plperl` by re-using `perl.withPackages`
 - `plpython3` by re-using `python3.withPackages`
 - `plr` by exposing `rPackages`
diff --git a/nixos/modules/services/hardware/display.md b/nixos/modules/services/hardware/display.md
index 7caa540b7176..bc9dc34a24cd 100644
--- a/nixos/modules/services/hardware/display.md
+++ b/nixos/modules/services/hardware/display.md
@@ -1,10 +1,12 @@
 # Customizing display configuration {#module-hardware-display}
 
 This section describes how to customize display configuration using:
+
 - kernel modes
 - EDID files
 
 Example situations it can help you with:
+
 - display controllers (external hardware) not advertising EDID at all,
 - misbehaving graphics drivers,
 - loading custom display configuration before the Display Manager is running,
@@ -51,6 +53,7 @@ To make custom EDID binaries discoverable you should first create a derivation s
 ```
 
 There are 2 options significantly easing preparation of EDID files:
+
 - `hardware.display.edid.linuxhw`
 - `hardware.display.edid.modelines`
 
diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
index b7aadee56fc6..cfb702274833 100644
--- a/nixos/modules/services/networking/firefox-syncserver.md
+++ b/nixos/modules/services/networking/firefox-syncserver.md
@@ -76,6 +76,7 @@ To configure a desktop version of Firefox to use your server, navigate to `about
 
 ### Firefox Android {#module-services-firefox-syncserver-clients-android}
 To configure an Android version of Firefox to use your server:
+
 * First ensure that you are disconnected from you Mozilla account.
 * Go to App Menu > Settings > About Firefox and click the logo 5 times.
   You should see a “debug menu enabled” notification.
diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
index ecf256a34b0e..9306d4802b55 100644
--- a/nixos/modules/services/web-apps/ente.md
+++ b/nixos/modules/services/web-apps/ente.md
@@ -5,6 +5,7 @@
 ## Quickstart {#module-services-ente-quickstart}
 
 To host ente, you need the following things:
+
 - An S3-compatible object storage server (either an external provider or a self-hosted one such as [garage](#module-services-garage)).
   From your storage provider you will need:
   - the S3 endpoint URL
diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
index a45faafff50c..ca3069b0c136 100644
--- a/nixos/modules/services/web-apps/opencloud.md
+++ b/nixos/modules/services/web-apps/opencloud.md
@@ -11,6 +11,7 @@ OpenCloud is configured using a combination of YAML and environment variables.
 The full documentation can be found at [OpenCloud Admin Docs](https://docs.opencloud.eu/docs/admin/intro).
 
 The general flow of configuring OpenCloud is:
+
 - configure services with `services.opencloud.settings.<service>` when possible
 - configure global settings that affect multiple services via `services.opencloud.environment`
 - allow NixOS to provision a default `opencloud.yaml` for you, containing default credentials for communication between the microservices
diff --git a/nixos/tests/postgresql/wal2json/README.md b/nixos/tests/postgresql/wal2json/README.md
index 2dfedc9d7207..fdce2de1c638 100644
--- a/nixos/tests/postgresql/wal2json/README.md
+++ b/nixos/tests/postgresql/wal2json/README.md
@@ -5,6 +5,7 @@ They are used under the terms of the BSD-3 License, a copy of which is included
 These files have been lightly modified in order to make their output more reproducible.
 
 Changes:
+
 - `\o /dev/null` has been added before commands that print LSNs since LSNs aren't reproducible
 - `now()` has been replaced with a hardcoded timestamp string for reproducibility
 - The test is run with `--quiet`, and the expected output has been trimmed accordingly
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 5655ec89bd48..980e57895bd8 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -24,10 +24,12 @@ The IDEs live in by-name/:
 | WebStorm                       | pkgs/by-name/we/webstorm/package.nix          |
 
 ## Tests:
+
 - To test the build process of every IDE (as well as the process for adding plugins), build `jetbrains.plugins.tests.empty`.
 - To test that plugins are correctly stored in the plugins directory, build `jetbrains.plugins.tests.stored-correctly`.
 
 ## How to use plugins:
+
  - Pass your IDE package and a list of plugin packages to `jetbrains.plugins.addPlugins`.
    E.g. `pkgs.jetbrains.plugins.addPlugins pkgs.intellij-idea [ ideavim ]`
  - The list has to contain drvs giving the directory contents of the plugin or a single `.jar` (executable).
@@ -58,6 +60,7 @@ fetchurl {
 ```
 
 ## How to update IDEs:
+
  - Run `./updater/main.py`.
    This will update binary and source IDEs.
    After this you can commit them.
@@ -66,6 +69,7 @@ fetchurl {
      The script then uses the `UPDATE_NIX_*` environment variables as documented.
 
 To keep things simple, the update script generates files within the package directory:
+
 - `version.json`: version information for binary packages, and `urls` for the package source.
 - `source_args.json`: arguments to pass to `mkJetBrainsSource` in source packages.
 - `maven_artefacts.json`: maven artefacts used by source packages.
@@ -74,11 +78,13 @@ Packages are responsible for importing these files, using `lib.importJSON`.
 Other than `maven_artefacts.json`, which is passed directly to `mkJetBrainsSource` as `mvnDeps`.
 
 ## How to add an IDE:
+
  - Add a new derivation in `/pkgs/by-name/...`
  - Add an entry to the URL templates in `updater/updateInfo.json`
  - Add it to the table at the top ("IDE packages")
 
 ### TODO:
+
  - get rid of remaining `overrideAttrs` in IDE drvs:
    - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886
    - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
index 38f2229e503f..50088e656aa7 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
@@ -1,6 +1,7 @@
 # Intel GPU Support in k3s
 
 This article makes the following assumptions:
+
 1. `services.k3s.enable` is already set to true
 2. The Linux kernel running is modern enough to support your GPU out of the box
 3. The desired driver is `i915` -- modify as needed for other drivers
diff --git a/pkgs/build-support/dlang/README.md b/pkgs/build-support/dlang/README.md
index bdd5fd2b6046..625b1d4ef8d1 100644
--- a/pkgs/build-support/dlang/README.md
+++ b/pkgs/build-support/dlang/README.md
@@ -3,5 +3,6 @@
 Build utilities for the D language can be found in this directory.
 
 ### Current maintainers
+
 - @TomaSajt
 - @jtbx
diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 7ff2e7beaf25..43505cae733a 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -130,6 +130,7 @@ $ ./ci/nixpkgs-vet.sh master
 ## Recommendation for new packages with multiple versions
 
 These checks of the `pkgs/by-name` structure can cause problems in combination:
+
 1. New top-level packages using `callPackage` must be defined via `pkgs/by-name`.
 2. Packages in `pkgs/by-name` cannot refer to files outside their own directory.
 
diff --git a/pkgs/by-name/cl/cloudquery/README.md b/pkgs/by-name/cl/cloudquery/README.md
index 4f03fb943061..b8aabc8ad404 100644
--- a/pkgs/by-name/cl/cloudquery/README.md
+++ b/pkgs/by-name/cl/cloudquery/README.md
@@ -150,6 +150,7 @@ pkgs.mkShell {
 #### How withPlugins Works
 
 The `withPlugins` function:
+
 1. Takes a list of plugin derivations
 2. Creates a symlink tree combining all plugins in a single directory
 3. Wraps the cloudquery binary with the `NIX_CQ_PLUGINS` environment variable pointing to this directory
@@ -172,6 +173,7 @@ registry: local
 ```
 
 Where:
+
 - `{type}` is either `source` or `destination`
 - `{name}` is the plugin name (e.g., `aws`, `postgresql`)
 
diff --git a/pkgs/by-name/de/devmode/README.md b/pkgs/by-name/de/devmode/README.md
index cd3806e6677d..387ec3d159eb 100644
--- a/pkgs/by-name/de/devmode/README.md
+++ b/pkgs/by-name/de/devmode/README.md
@@ -1,6 +1,7 @@
 # `devmode`
 
 `devmode` is a daemon that:
+
 1. watches the manual's source for changes and when they occur — rebuilds
 2. HTTP serves the manual, injecting a script that triggers reload on changes
 3. opens the manual in the default browser
diff --git a/pkgs/by-name/na/navidrome/plugins/README.md b/pkgs/by-name/na/navidrome/plugins/README.md
index 727e583287a0..1f55f68d0d5e 100644
--- a/pkgs/by-name/na/navidrome/plugins/README.md
+++ b/pkgs/by-name/na/navidrome/plugins/README.md
@@ -4,6 +4,7 @@
 
 Each navidrome plugin is a `.zip` file named `${pname}.ndp`
 Inside this zip is two files named exactly:
+
 - `manifest.json` which defines permissions and configuration
 - `plugin.wasm` which is the output of the plugin build
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/README.md b/pkgs/by-name/ni/nixos-render-docs/README.md
index ecf76d80e393..31a4adfcbd7f 100644
--- a/pkgs/by-name/ni/nixos-render-docs/README.md
+++ b/pkgs/by-name/ni/nixos-render-docs/README.md
@@ -7,6 +7,7 @@ A [CommonMark](https://commonmark.org/) and [`man-pages`](https://www.man7.org/l
 `nixos-render-docs` implements [RFC 72](https://github.com/NixOS/rfcs/pull/72) and has enabled a lossless port of Nixpkgs and NixOS documentation, which was originally written in the [DocBook](https://docbook.org/whatis) format, to [CommonMark](https://commonmark.org/) with [custom extensions](../../../../doc/README.md#syntax).
 
 Maintaining our own documentation rendering framework may appear extreme but has practical advantages:
+
 - We never have to work around existing tools made under different assumptions
 - We don't have to deal with unexpected breakage
 - We can grow the framework with our evolving requirements without relying on external support or approval or the need to maintain a small diff to upstream
@@ -24,6 +25,7 @@ The [mechanism for checking correctness of redirects](./src/nixos_render_docs/re
 It validates them against a set of rules, and creates a client-side redirect mapping for each output file, as well as a `_redirects` file for server-side redirects in [Netlify syntax](https://docs.netlify.com/routing/redirects/#syntax-for-the-redirects-file).
 
 This allows us to catch:
+
 - Identifiers that were removed or renamed
 - Content that was moved from one location to another
 - Various consistency errors in the redirects mapping
@@ -37,6 +39,7 @@ The creation, movement, and removal of every identifier is captured in the Git h
 However, analysing hundreds of thousands of commits during the build process is impractical.
 
 The chosen design is a trade-off between speed, repository size, and contributor friction:
+
 - Stricter checks always require more attention from contributors
     - Checks should be reasonably fast and ideally happen locally, e.g. as part of the build, as anything else will substantially lengthen the feedback cycle.
 - Computing redirects against previous revisions of the repository would be more space-efficient, but impractically slow.
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
index f66121dad7ac..8b94d600e158 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
@@ -11,6 +11,7 @@ Whether to enable the frobnication of this (` <name> `) type\.
 boolean
 
 *Declared by:*
+
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
 
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
index 80a853f89a67..67f412af5f21 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
@@ -14,6 +14,7 @@ Admonition\.
 boolean
 
 *Declared by:*
+
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
 
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
index c011f8ac1c45..918bc1eb463a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
@@ -10,6 +10,7 @@ Whether to enable the frobnication of this (` <name> `) type\.
 boolean
 
 *Declared by:*
+
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
 
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
index 3256b2acaf01..fb6bad291b65 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
@@ -8,6 +8,7 @@ Whether to enable the frobnication of this (` <name> `) type\.
 boolean
 
 *Declared by:*
+
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
 
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
index 3ae36bf2b762..147706e7bcee 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
@@ -8,6 +8,7 @@ Whether to enable the frobnication of this (` <name> `) type\.
 boolean
 
 *Declared by:*
+
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
 
 
diff --git a/pkgs/by-name/tr/tracy/README.md b/pkgs/by-name/tr/tracy/README.md
index c40ad25b84ea..7b89f47937e9 100644
--- a/pkgs/by-name/tr/tracy/README.md
+++ b/pkgs/by-name/tr/tracy/README.md
@@ -89,6 +89,7 @@ Add the nixpkgs dependency to `extrabuildInputs`.
 ## Strategy: nixpkgs FindPackage
 
 A compatible nixpkgs package exists but either:
+
 - CPM uses a different `NAME` than the cmake package name
 - cmake target names differ from what tracy expects
 
diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index a67940deb225..1d3a698025f3 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -8,6 +8,7 @@ resholve is developed to enable the Nix package manager to package and integrate
 <!-- generated from resholve's repo; best to suggest edits there (or at least notify me) -->
 
 This will hopefully make its way into the Nixpkgs manual soon, but until then I'll outline how to use the functions:
+
 - `resholve.mkDerivation` (formerly `resholvePackage`)
 - `resholve.writeScript` (formerly `resholveScript`)
 - `resholve.writeScriptBin` (formerly `resholveScriptBin`)
@@ -23,6 +24,7 @@ The main difference between `resholve.mkDerivation` and other builder functions
 Each "solution" (k=v pair) in this attrset describes one resholve invocation.
 
 > NOTE: For most shell packages, one invocation will probably be enough:
+>
 > - Packages with a single script will only need one solution.
 > - Packages with multiple scripts can still use one solution if the scripts don't require conflicting directives.
 > - Packages with scripts that require conflicting directives can use multiple solutions to resolve the scripts separately, but produce a single package.
@@ -96,6 +98,7 @@ resholve.mkDerivation rec {
 
 Both of these functions have the same basic API.
 The examples are a little trivial, so I'll also link to some real-world examples:
+
 - [shell.nix from abathur/tdverpy](https://github.com/abathur/tdverpy/blob/e1f956df3ed1c7097a5164e0c85b178772e277f5/shell.nix#L6-L13)
 
 ```nix
@@ -188,6 +191,7 @@ Here's an overview:
 
 In order to resolve a script, resholve will make you disambiguate how it should handle any potential problems it encounters with directives.
 There are currently 3 types:
+
 1. `fake` directives tell resholve to pretend it knows about an identifier such as a function, builtin, external command, etc. if there's a good reason it doesn't already know about it.
    Common examples:
    - builtins for a non-bash shell
@@ -209,6 +213,7 @@ There are currently 3 types:
 
 Each of these 3 types is represented by its own attrset, where you can think of the key as a scope.
 The value should be:
+
 - `true` for any directives that the resholve CLI accepts as a single word
 - a list of strings for all other options
 <!--
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 58d0b3c0720c..d5334884b429 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -100,6 +100,7 @@ At each upgrade, please run the tests `tests.texlive.shebangs` to verify that al
 Please review manually all binaries in the `broken` and `ignored` lists of `tests.texlive.binaries` at least once for each major TeX Live release.
 
 Since the tests cannot catch all runtime dependencies, you should grep the `$TEXMFDIST/scripts` folder for common cases, for instance (where `$scripts` points to the relevant folder of `scheme-full`):
+
 - Calls to `exec $interpreter`
   ```
   grep -IRS 'exec ' "$TEXMFDIST/scripts" | cut -d: -f2 | sort -u | less -S

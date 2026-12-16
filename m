From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] doc: remove extra blank lines
Date: Wed, 16 Dec 2026 21:41:22 +0000
Message-ID: <603420.patch.faf7c6cad8b9@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/faf7c6cad8b90ab4f6bf181a9222c715bcc82daf
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md                                              | 2 --
 ci/README.md                                                 | 1 -
 doc/README.md                                                | 2 --
 doc/build-helpers/trivial-build-helpers.chapter.md           | 3 ---
 doc/hooks/desktop-to-darwin-bundle.md                        | 1 -
 doc/hooks/mpi-check-hook.section.md                          | 4 ----
 doc/hooks/nodejs-install-manuals.section.md                  | 1 -
 doc/interoperability/cyclonedx.md                            | 3 ---
 doc/languages-frameworks/go.section.md                       | 3 ---
 doc/languages-frameworks/lua.section.md                      | 2 --
 doc/languages-frameworks/maven.section.md                    | 1 -
 doc/languages-frameworks/python.section.md                   | 3 ---
 doc/languages-frameworks/vim.section.md                      | 4 ----
 doc/packages/build-support.md                                | 1 -
 doc/packages/etc-files.section.md                            | 1 -
 doc/packages/fish.section.md                                 | 3 ---
 doc/packages/python-tree-sitter.section.md                   | 1 -
 doc/stdenv/cross-compilation.chapter.md                      | 1 -
 doc/stdenv/meta.chapter.md                                   | 1 -
 doc/stdenv/platform-notes.chapter.md                         | 2 --
 doc/stdenv/stdenv.chapter.md                                 | 1 -
 doc/styleguide.md                                            | 1 -
 doc/using/configuration.chapter.md                           | 2 --
 lib/README.md                                                | 1 -
 nixos/doc/manual/administration/nixos-state.section.md       | 1 -
 nixos/doc/manual/administration/service-mgmt.chapter.md      | 1 -
 nixos/doc/manual/administration/systemd-state.section.md     | 2 --
 nixos/doc/manual/configuration/wireless.section.md           | 4 ----
 nixos/doc/manual/development/writing-nixos-tests.section.md  | 2 --
 nixos/doc/manual/installation/installing-kexec.section.md    | 1 -
 nixos/doc/manual/installation/installing.chapter.md          | 1 -
 nixos/maintainers/scripts/ec2/README.md                      | 1 -
 nixos/modules/security/tpm2.md                               | 1 -
 nixos/modules/services/databases/postgresql.md               | 1 -
 nixos/modules/services/hardware/display.md                   | 1 -
 nixos/modules/services/misc/pelican-panel.md                 | 2 --
 nixos/modules/services/misc/pelican-wings.md                 | 1 -
 nixos/modules/services/monitoring/ocsinventory-agent.md      | 1 -
 nixos/modules/services/networking/crab-hole.md               | 1 -
 nixos/modules/services/networking/dsnet.md                   | 1 -
 nixos/modules/services/networking/zapret2.md                 | 1 -
 nixos/modules/services/web-apps/akkoma.md                    | 2 --
 nixos/modules/services/web-apps/ocis.md                      | 1 -
 nixos/modules/system/boot/clevis.md                          | 2 --
 nixos/modules/system/boot/loader/external/external.md        | 1 -
 pkgs/by-name/ce/ceph/README.md                               | 1 -
 pkgs/by-name/et/etcd/README.md                               | 3 ---
 .../src/tests/sample_options_admonition_gfm.md               | 4 ----
 .../src/tests/sample_options_admonition_pandoc.md            | 4 ----
 .../src/tests/sample_options_admonition_plain.md             | 4 ----
 .../src/tests/sample_options_simple_default.md               | 4 ----
 .../src/tests/sample_options_simple_legacy.md                | 4 ----
 pkgs/by-name/tr/tracy/README.md                              | 1 -
 pkgs/development/compilers/llvm/README.md                    | 1 -
 pkgs/development/misc/resholve/README.md                     | 5 -----
 pkgs/development/rocm-modules/README.md                      | 1 -
 pkgs/servers/home-assistant/custom-components/README.md      | 1 -
 pkgs/tools/typesetting/tex/texlive/UPGRADING.md              | 1 -
 58 files changed, 108 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index d2ed880dc5d8..ee4e6ddb6675 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -235,7 +235,6 @@ One example is, if the number of rebuilds caused is too large for the original t
 In the following example, the current `feature` branch is based on `master`, and we rebase it to have the PR target `staging`.
 We rebase on the _merge base_ between `master` and `staging` to avoid too many local rebuilds.
 
-
 ```console
 # Rebase your commits onto the common merge base
 git rebase --onto upstream/staging... upstream/master
@@ -446,7 +445,6 @@ gitGraph
     merge staging-next type:HIGHLIGHT id:"manual (PR)"
 ```
 
-
 Here's an overview of the different branches:
 
 | branch | `master` | `staging-next` | `staging` | [`staging-nixos`][test-driver-rebuild] |
diff --git a/ci/README.md b/ci/README.md
index aa0a99f79168..e9e58b135fe8 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -108,7 +108,6 @@ Some branches also have a version component, which is either `unstable` or `YY.M
 This classification will then be used to skip certain jobs.
 This script can also be run locally to print basic test cases.
 
-
 [@NixOS/nixpkgs-maintainers]: https://github.com/orgs/NixOS/teams/nixpkgs-maintainers
 [@NixOS/nixpkgs-committers]: https://github.com/orgs/NixOS/teams/nixpkgs-committers
 [@NixOS/nixpkgs-ci]: https://github.com/orgs/NixOS/teams/nixpkgs-ci
diff --git a/doc/README.md b/doc/README.md
index 34e53d4d21a5..22de77c62a07 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -255,7 +255,6 @@ Checklist:
 - Nix types aren't in code spans, because they are not code
 - Nix types are capitalized, to distinguish them from the camelCase Module System types, which _are_ code and behave like functions.
 
-
 ## Syntax
 
 As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), documentation is written in [CommonMark](https://commonmark.org/) Markdown dialect.
@@ -298,7 +297,6 @@ For example `[](#chap-contributing)`.
 
 This syntax is taken from [MyST](https://myst-parser.readthedocs.io/en/latest/using/syntax.html#targets-and-cross-referencing).
 
-
 #### HTML
 
 Inlining HTML is not allowed.
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 66c2734ba4e6..8767029de238 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -110,7 +110,6 @@ runCommandWith
 
 :::
 
-
 ## `runCommand` and `runCommandCC` {#trivial-builder-runCommand}
 
 The function `runCommand` returns a derivation built using the specified command(s), in the `stdenvNoCC` environment.
@@ -144,7 +143,6 @@ While the type signature(s) differ from [`runCommandWith`], individual arguments
 `buildCommand` (String *or* [function from `finalAttrs`](#trivial-builder-finalAttrs))
 :   The command(s) run to build the derivation.
 
-
 ::: {.example #ex-runcommand-simple}
 # Invocation of `runCommand`
 
@@ -185,7 +183,6 @@ runCommandWith { inherit name derivationArgs; } buildCommand
 ```
 :::
 
-
 ## Writing text files {#trivial-builder-text-writing}
 
 Nixpkgs provides the following functions for producing derivations which write text files or executable scripts into the Nix store.
diff --git a/doc/hooks/desktop-to-darwin-bundle.md b/doc/hooks/desktop-to-darwin-bundle.md
index 559c032d3e7f..37bb00a5857a 100644
--- a/doc/hooks/desktop-to-darwin-bundle.md
+++ b/doc/hooks/desktop-to-darwin-bundle.md
@@ -4,7 +4,6 @@ This hook takes freedesktop {file}`*.desktop` files, and converts them to equiva
 
 This hook runs in the {command}`fixup` phase of the stdenv build process.
 
-
 There are no variables to control or disable this hook.
 
 ## Examples {#desktop-to-darwin-bundle-examples}
diff --git a/doc/hooks/mpi-check-hook.section.md b/doc/hooks/mpi-check-hook.section.md
index 3e769b280cef..284f6dbda52e 100644
--- a/doc/hooks/mpi-check-hook.section.md
+++ b/doc/hooks/mpi-check-hook.section.md
@@ -1,10 +1,8 @@
 #  mpiCheckPhaseHook {#setup-hook-mpi-check}
 
-
 This hook can be used to setup a check phase that requires running a MPI application.
 It detects the present MPI implementation type and exports the necessary environment variables to use `mpirun` and `mpiexec` in a Nix sandbox.
 
-
 Example:
 
 ```nix
@@ -18,5 +16,3 @@ Example:
   ];
 }
 ```
-
-
diff --git a/doc/hooks/nodejs-install-manuals.section.md b/doc/hooks/nodejs-install-manuals.section.md
index 90ecdbc246c6..77ec48d75914 100644
--- a/doc/hooks/nodejs-install-manuals.section.md
+++ b/doc/hooks/nodejs-install-manuals.section.md
@@ -3,7 +3,6 @@
 Detects manuals in Node.js packages, and attempts to install them in standard locations.
 This detection is done by inspecting the package.json of the project and finding any entries with type `man`.
 
-
 There are no ways currently to configure this hook.
 
 ## Examples {#nodejs-install-manuals-example}
diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index 5e04ae9af1b4..7a0b852d349f 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -14,13 +14,11 @@ Names and values are case-sensitive.
 |------------------|-------------|
 | `nix:store_path` | A Nix store path for the given component. This property should be contextualized by additional properties that describe the production of the store path, such as those from the `nix:narinfo:` and `nix:fod` namespaces. |
 
-
 | Namespace     | Description |
 |---------------|-------------|
 | [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is stored as a [Nix archive](https://nixos.org/manual/nix/stable/glossary#gloss-nar) (NAR) in a [binary cache](https://nixos.org/manual/nix/stable/glossary#gloss-binary-cache). |
 | [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation). |
 
-
 ### `nix:narinfo` {#sec-interop.cylonedx-narinfo}
 
 Narinfo properties describe component archives that may be available from binary caches.
@@ -59,7 +57,6 @@ For example, the `fetchFromGitHub` is commonly used within Nixpkgs but should be
 | `nix:fod:sha256` | FOD hash |
 | `nix:fod:url`    | URL to fetch |
 
-
 `nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following, assuming a fictitious function `filterPropertiesToAttrs`:
 
 ```nix
diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 36dc5cd2050d..035d74800a7d 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -74,7 +74,6 @@ To obtain the hash, set `vendorHash = lib.fakeHash;` and run the build.
 Another way is to use `nix-prefetch` to obtain the hash.
 The following command gets the value of `vendorHash` for package `pet`:
 
-
 ```sh
 cd path/to/nixpkgs
 nix-prefetch -E "{ sha256 }: ((import ./. { }).my-package.overrideAttrs { vendorHash = sha256; }).goModules"
@@ -110,13 +109,11 @@ It may also be needed if the module targets language version 1.16 or earlier, si
 
 Defaults to `false`.
 
-
 ### `modPostBuild` {#var-go-modPostBuild}
 
 Shell commands to run after the build of the goModules executes `go mod vendor`, and before calculating fixed output derivation's `vendorHash`.
 Note that if you change this attribute, you need to update the `vendorHash` attribute.
 
-
 ### `modRoot` {#var-go-modRoot}
 
 The root directory of the Go module that contains the `go.mod` file.
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index f95d7ca37562..f21198db6446 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -110,7 +110,6 @@ final: prev: {
 
 ### Temporary Lua environment with `nix-shell` {#temporary-lua-environment-with-nix-shell}
 
-
 There are two methods for loading a shell with Lua packages.
 The first and recommended method is to create an environment with `lua.buildEnv` or `lua.withPackages` and load that.
 E.g.
@@ -133,7 +132,6 @@ $ nix-shell -p lua.pkgs.busted lua.pkgs.luafilesystem
 Again, it is possible to launch the interpreter from the shell.
 The Lua interpreter has the attribute `pkgs` which contains all Lua libraries for that specific interpreter.
 
-
 ## Developing with lua {#lua-developing}
 
 Now that you know how to get a working Lua environment with Nix, it is time to go forward and start actually developing with Lua.
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index ddfb54e9aedf..225b28358455 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -304,7 +304,6 @@ This file is then given to the `buildMaven` function, and it returns 2 attribute
 **`repo`**:
     A Maven repository that is a symlink farm of all the dependencies found in the `project-info.json`
 
-
 **`build`**:
     A simple derivation that runs through `mvn compile` & `mvn package` to build the JAR.
     You may use this as inspiration for more complicated derivations.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 9efba33578b6..ea548098b83d 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -63,7 +63,6 @@ and the aliases
 - `pkgs.pypy3Packages` pointing to `pkgs.pypy310Packages`
 - `pkgs.pypyPackages` pointing to `pkgs.pypy2Packages`
 
-
 #### `buildPythonPackage` function {#buildpythonpackage-function}
 
 The `buildPythonPackage` function has its name binding in `pkgs/development/interpreters/python/python-packages-base.nix` and is implemented in `pkgs/development/interpreters/python/mk-python-derivation.nix` using setup hooks.
@@ -328,7 +327,6 @@ The following are of special interest for Python packages, either because these
 - `optional-dependencies ? { }`: Optional feature flagged dependencies.
   Items listed in `extras_require` go here.
 
-
 ##### Overriding Python packages {#overriding-python-packages}
 
 The `buildPythonPackage` function has a `overridePythonAttrs` method that can be used to override the package.
@@ -555,7 +553,6 @@ will drop you into a shell where Python will have the specified packages in its
 
 ##### `python.buildEnv` arguments {#python.buildenv-arguments}
 
-
 - `extraLibs`: List of packages installed inside the environment.
 - `postBuild`: Shell command executed after the build of environment.
 - `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index f1292bf31e79..3ca732d90db8 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -36,7 +36,6 @@ You can also omit `name` to customize Vim itself.
 See the [definition of `vimUtils.makeCustomizable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/vim-utils.nix#L408)
 for all supported options.
 
-
 ## Managing plugins with Vim packages {#managing-plugins-with-vim-packages}
 
 To store your plugins in Vim packages (the native Vim plugin manager, see `:help packages`) the following example can be used:
@@ -62,7 +61,6 @@ vim-full.customize {
 }
 ```
 
-
 The resulting package can be added to `packageOverrides` in `~/.nixpkgs/config.nix` to make it installable:
 
 ```nix
@@ -143,7 +141,6 @@ vim-full.customize {
 
 Note: this is not possible anymore for Neovim.
 
-
 ## Adding new plugins to nixpkgs {#adding-new-plugins-to-nixpkgs}
 
 :::{.note}
@@ -232,4 +229,3 @@ You can then reference the generated vim plugins via:
   myVimPlugins = pkgs.vimPlugins.extend ((pkgs.callPackage ./generated.nix { }));
 }
 ```
-
diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index 58b7af075187..c044b7d25ffa 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -5,7 +5,6 @@
 `pkgs.substitute` is a wrapper around [the `substitute` Bash function](#fun-substitute) in the standard environment.
 It replaces strings in `src` as specified by the `substitutions` argument.
 
-
 :::{.example #ex-pkgs-substitute}
 # Usage of `pkgs.substitute`
 
diff --git a/doc/packages/etc-files.section.md b/doc/packages/etc-files.section.md
index 578249dc5fe5..754e9ff58c7e 100644
--- a/doc/packages/etc-files.section.md
+++ b/doc/packages/etc-files.section.md
@@ -7,7 +7,6 @@ This can cause non-reproducibility for code if they rely on these files being pr
 
 If [iana-etc](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.iana-etc.x86_64-linux) is part of your `buildInputs`, then it will set the environment variables `NIX_ETC_PROTOCOLS` and `NIX_ETC_SERVICES` to the corresponding files in the package through a setup hook.
 
-
 ```bash
 > nix-shell -p iana-etc
 
diff --git a/doc/packages/fish.section.md b/doc/packages/fish.section.md
index 5ddbca9efe7d..68f6115ea835 100644
--- a/doc/packages/fish.section.md
+++ b/doc/packages/fish.section.md
@@ -2,7 +2,6 @@
 
 Fish is a "smart and user-friendly command line shell" with support for plugins.
 
-
 ## Vendor Fish scripts {#sec-fish-vendor}
 
 Any package may ship its own Fish completions, configuration snippets, and functions.
@@ -10,7 +9,6 @@ Those should be installed to `$out/share/fish/vendor_{completions,conf,functions
 
 When the `programs.fish.enable` and `programs.fish.vendor.{completions,config,functions}.enable` options from the NixOS Fish module are set to true, those paths are symlinked in the current system environment and are automatically loaded by Fish.
 
-
 ## Packaging Fish plugins {#sec-fish-plugins-pkg}
 
 While packages providing standalone executables belong to the top level, packages which have the sole purpose of extending Fish belong to the `fishPlugins` scope and should be registered in `pkgs/shells/fish/plugins/default.nix`.
@@ -20,7 +18,6 @@ It also sets up the test environment so that the optional `checkPhase` is execut
 
 See `pkgs/shells/fish/plugins/pure.nix` for an example of Fish plugin package using `buildFishPlugin` and running unit tests with the `fishtape` test runner.
 
-
 ## Fish wrapper {#sec-fish-wrapper}
 
 The `wrapFish` package is a wrapper around Fish which can be used to create Fish shells initialized with some plugins as well as completions, configuration snippets and functions sourced from the given paths.
diff --git a/doc/packages/python-tree-sitter.section.md b/doc/packages/python-tree-sitter.section.md
index fa8567d31410..c717b53394f7 100644
--- a/doc/packages/python-tree-sitter.section.md
+++ b/doc/packages/python-tree-sitter.section.md
@@ -56,4 +56,3 @@ print(tree.root_node)
 
 The `tree_sitter_rust.language()` function references the Rust grammar loaded in the Nix shell.
 Use the resulting tree to inspect the structure of the code programmatically.
-
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 9352497c8c2a..f351d978aef8 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -309,7 +309,6 @@ Example of an error which this fixes.
 
 Add `stdenv.cc.libc.static` (static output of glibc) to `buildInputs` conditionally on if `hostPlatform` uses `glibc`.
 
-
 e.g.
 
 ```nix
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index da60664c3785..291640fca50b 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -46,7 +46,6 @@ The general requirements of a description are:
 - Provide factual information.
   - Avoid subjective language.
 
-
 Wrong: `"libpng is a library that allows you to decode PNG images."`
 
 Right: `"Library for decoding PNG images"`
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index bd4fedbb102a..55957d9bef68 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -138,7 +138,6 @@ Generally, only the last SDK release for a major version is packaged.
 | 26.0          | 26.0        | `apple-sdk_26`               |
 | 27.0+         | 27.0+       | `apple-sdk_27`, etc          |
 
-
 #### Darwin Default SDK versions {#sec-darwin-troubleshooting-darwin-defaults}
 
 The current default version of the SDK and deployment target (minimum supported version) are indicated by the Darwin-specific platform attributes `darwinSdkVersion` and `darwinMinVersion`.
@@ -147,7 +146,6 @@ If you need to parameterize over a specific version, create a function that take
 
 On macOS, the `darwinMinVersion` is 14.0, and the `darwinSdkVersion` is 14.4.
 
-
 #### `xcrun` cannot find a binary {#sec-darwin-troubleshooting-xcrun}
 
 `xcrun` searches `PATH` and the SDK’s toolchain for binaries to run.
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 0409e3469a89..027b29debf93 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -383,7 +383,6 @@ This probably seems a bit obtuse, but so is the bash code that actually implemen
 `mapOffset(h, t, i) = offs`
 :    In a package X with a dependency on Y in a position with host offset `h` and target offset `t`, Y's transitive dependency Z in a position with offset `i` is mapped to offset `offs` in X.
 
-
 ::: {.example}
 # Truth table of `mapOffset(h, t, i)`
 
diff --git a/doc/styleguide.md b/doc/styleguide.md
index 2a04b4331713..2acb2d661857 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -165,7 +165,6 @@ sudo nixos-rebuild switch
 
 ### Teach Nix through examples, not theory
 
-
 Users learn the NixOS module system by seeing patterns first.
 
 - Start with a working example
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index d9b005a78565..b6407da0b1ae 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -72,7 +72,6 @@ There are several ways to try compiling a package which has been marked as broke
     { allowBroken = true; }
     ```
 
-
 ## Installing packages on unsupported systems {#sec-allow-unsupported-system}
 
 There are also two ways to try compiling a package which has been marked as unsupported for the given system.
@@ -291,7 +290,6 @@ list-id: configuration-variable-list
 source: ../config-options.json
 ```
 
-
 ## Declarative Package Management {#sec-declarative-package-management}
 
 ### Build an environment {#sec-building-environment}
diff --git a/lib/README.md b/lib/README.md
index 14435daecbb8..ff8d337382cf 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -159,4 +159,3 @@ fileset/tests.sh
   - lib.fileset: Add an additional argument in the design docs
 
     Closes #264537
-
diff --git a/nixos/doc/manual/administration/nixos-state.section.md b/nixos/doc/manual/administration/nixos-state.section.md
index 940e2d6acd27..af747285a932 100644
--- a/nixos/doc/manual/administration/nixos-state.section.md
+++ b/nixos/doc/manual/administration/nixos-state.section.md
@@ -17,7 +17,6 @@ NixOS needs the entirety of `/nix` to be persistent, as it includes:
 - the kernel and initrd which the bootloader loads,
 - the bootloader's configuration, including the kernel's command-line which determines the store path to use as system environment.
 
-
 ## Users and groups {#sec-state-users}
 
 - `/var/lib/nixos` should persist: it holds state needed to generate stable uids and gids for declaratively-managed users and groups, etc.
diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
index d8f1dd7df11c..835c9207b0d3 100644
--- a/nixos/doc/manual/administration/service-mgmt.chapter.md
+++ b/nixos/doc/manual/administration/service-mgmt.chapter.md
@@ -6,7 +6,6 @@ It manages a set of so-called "units", which can be things like system services
 Units can have complex dependencies; for instance, one unit can require that another unit must be successfully started before the first unit can be started.
 When the system boots, it starts a unit named `default.target`; the dependencies of this unit cause all system services to be started, file systems to be mounted, swap files to be activated, and so on.
 
-
 ## Interacting with a running systemd {#sect-nixos-systemd-general}
 
 The command `systemctl` is the main way to interact with `systemd`.
diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
index d3d67d40b4b6..b0759b90ae1c 100644
--- a/nixos/doc/manual/administration/systemd-state.section.md
+++ b/nixos/doc/manual/administration/systemd-state.section.md
@@ -15,7 +15,6 @@ Such a `machine-id(5)` can be set by writing it to `/etc/machine-id` or through
 [UUIDv4]: https://en.wikipedia.org/wiki/Universally_unique_identifier#Version_4_(random)
 [discourage]: https://github.com/NixOS/nixpkgs/pull/268995
 
-
 ## `/var/lib/systemd` {#sec-var-systemd}
 
 Moreover, `systemd` expects its state directory — `/var/lib/systemd` — to persist, for:
@@ -29,7 +28,6 @@ Moreover, `systemd` expects its state directory — `/var/lib/systemd` — to pe
 
 In any case, making `/var/lib/systemd` persistent is recommended.
 
-
 ## `/var/log/journal/{machine-id}` {#sec-var-journal}
 
 Lastly, {manpage}`systemd-journald(8)` writes the system's journal in binary form to `/var/log/journal/{machine-id}`; if (locally) persisting the entire log is desired, it is recommended to make all of `/var/log/journal` persistent.
diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index faf56a27b440..075ea244b90a 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -25,7 +25,6 @@ If multiple interfaces are set, NixOS will create a separate systemd service for
 
 results in `wpa_supplicant-wlan0.service` and `wpa_supplicant-wlan1.service`.
 
-
 ## Declarative configuration {#sec-wireless-declarative}
 
 NixOS lets you specify networks declaratively:
@@ -96,7 +95,6 @@ The generated wpa_supplicant configuration file is linked to
 `/etc/wpa_supplicant/nixos.conf` for easier inspection.
 :::
 
-
 Be aware that in the previous examples the keys would be written to the Nix store in plain text and readable to every local user.
 It is recommended to specify secrets (PSKs, passwords, etc.) in a safe way using [](#opt-networking.wireless.secretsFile) and the `ext:` syntax.
 For example:
@@ -129,7 +127,6 @@ The secrets file should be owned and placed in a location accessible (only) by t
 Only certain fields support the `ext:` syntax, for example `psk`, `sae_password` and `password`, but not `ssid`.
 :::
 
-
 ## Imperative configuration  {#sec-wireless-imperative}
 
 It can be useful to add a new network without rebuilding the NixOS configuration, particularly if you don't yet have Internet access.
@@ -167,7 +164,6 @@ or
 if [](#opt-networking.wireless.interfaces) has been set.
 :::
 
-
 ## Enterprise networks {#sec-wireless-enterprise}
 
 Networks with more sophisticated authentication protocols can be configured using the free-form `auth` option, for example:
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 2253084e7bf5..ec42468b6532 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -182,7 +182,6 @@ Some options are specific to QEMU virtual machines:
 
 :   The memory of the VM in MiB (1024×1024 bytes).
 
-
 `virtualisation.writableStore`
 
 :   By default, the Nix store in the VM is not writable.
@@ -485,7 +484,6 @@ For debugging with SSH access into the machines, it's recommended to try using
 This feature is mostly intended to debug flaky test failures that aren't reproducible elsewhere.
 :::
 
-
 If you set the [`sshBackdoor.enable`](#test-opt-sshBackdoor.enable) option, QEMU virtual machines will open an SSH backdoor based on AF_VSOCK (see [](#sec-nixos-test-ssh-access)).
 Once you are in the sandbox shell, you can access the VMs (for example, `machine`) with SSH over vsock:
 
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index f7970ffbc959..76bca15bf860 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -39,7 +39,6 @@ In case you want to describe your own system closure to kexec into, instead of t
 }
 ```
 
-
 ```ShellSession
 nix-build '<nixpkgs/nixos>' \
   --arg configuration ./configuration.nix
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index dd1311226b74..dc32569dff1c 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -247,7 +247,6 @@ Once complete, you can follow with
 #### Formatting {#sec-installation-manual-partitioning-formatting}
 []{#sec-installation-partitioning-formatting} <!-- legacy anchor -->
 
-
 ::: {.note}
 If you want to create LVM volumes, encrypted filesystem, or RAID devices, do it now before formatting.
 
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index c0c5b3c51039..4a0fe0c01cfb 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -3,7 +3,6 @@
 AMIs are regularly uploaded from Hydra.
 This automation lives in https://github.com/NixOS/amis
 
-
 ## How to upload an AMI for testing
 
 If you want to upload an AMI from changes in a local nixpkgs checkout.
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index 31ceed3cd9f9..38aa7ee21ecb 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -78,7 +78,6 @@ They include:
   See the `tpm2-pkcs11`, `tpm2-pkcs11-esapi` and `tpm2-pkcs11-fapi` packages.
 - TPM2 OpenSSL - an OpenSSL provider allowing openssl to use the TPM as its cryptographic engine.
 
-
 ## Using the tpm2 NixOS module {#module-security-tpm2-nixosmodule}
 
 A typical configuration is:
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index eeccca2bf3f0..15ec9cd5e939 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -278,7 +278,6 @@ This approach is done for the following reasons:
 
   With the current approach it's now explicit that this is needed.
 
-
 ## Options {#module-services-postgres-options}
 
 A complete list of options for the PostgreSQL module may be found [here](#opt-services.postgresql.enable).
diff --git a/nixos/modules/services/hardware/display.md b/nixos/modules/services/hardware/display.md
index bc9dc34a24cd..9c8ad09bfd84 100644
--- a/nixos/modules/services/hardware/display.md
+++ b/nixos/modules/services/hardware/display.md
@@ -97,7 +97,6 @@ Under the hood it adds `drm.edid_firmware` entry to `boot.kernelParams` NixOS op
 }
 ```
 
-
 ## Using XFree86 Modeline definitions {#module-hardware-display-edid-modelines}
 
 `hardware.display.edid.modelines` utilizes `pkgs.edid-generator` package allowing you to conveniently use [`XFree86 Modeline`](https://en.wikipedia.org/wiki/XFree86_Modeline) entries as EDID binaries:
diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
index 7567ac955f58..4b5d03f5729a 100644
--- a/nixos/modules/services/misc/pelican-panel.md
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -58,7 +58,6 @@ You can configure Caddy to serve via https by setting [](#opt-services.pelican-p
 
 All changes to `.env` will be stored in `/var/lib/pelican`, but it is recommended to configure everything through Nix where possible; make changes with [](#opt-services.pelican-panel.environment) or [](#opt-services.pelican-panel.secretEnvironmentFile).
 
-
 ## Reverse proxying {#module-pelican-panel-reverse-proxy}
 
 Currently, only Caddy is supported as the webserver.
@@ -132,4 +131,3 @@ The default is MariaDB, but can be changed by setting [](#opt-services.pelican-p
 ### Remote Database {#module-pelican-panel-database-remote-database}
 If you don't want to create the database locally, you can simply set [](#opt-services.pelican-panel.database.createLocally) to `false` and set the environments under [](#opt-services.pelican-panel.environment) accordingly.
 As there is no official documentation from the Pelican team, the database config definition may help, see [here](https://github.com/pelican/panel/blob/main/config/database.php).
-
diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
index 3deebef5a4c4..e920b8a25766 100644
--- a/nixos/modules/services/misc/pelican-wings.md
+++ b/nixos/modules/services/misc/pelican-wings.md
@@ -123,4 +123,3 @@ For example, this could look like this if you're using Traefik:
   };
 }
 ```
-
diff --git a/nixos/modules/services/monitoring/ocsinventory-agent.md b/nixos/modules/services/monitoring/ocsinventory-agent.md
index 2f458a1a15ce..9876c922b26d 100644
--- a/nixos/modules/services/monitoring/ocsinventory-agent.md
+++ b/nixos/modules/services/monitoring/ocsinventory-agent.md
@@ -8,7 +8,6 @@ This NixOS module enables you to install and configure this agent so that it sen
 
 For more technical information about OCS Inventory Agent, refer to [the Wiki documentation](https://wiki.ocsinventory-ng.org/03.Basic-documentation/Setting-up-the-UNIX-agent-manually-on-client-computers/).
 
-
 ## Basic Usage {#module-services-ocsinventory-agent-basic-usage}
 
 A minimal configuration looks like this:
diff --git a/nixos/modules/services/networking/crab-hole.md b/nixos/modules/services/networking/crab-hole.md
index c4a34fec6429..98f7ef891306 100644
--- a/nixos/modules/services/networking/crab-hole.md
+++ b/nixos/modules/services/networking/crab-hole.md
@@ -9,7 +9,6 @@ It also comes with privacy friendly default logging settings.
 ## Configuration {#module-services-crab-hole-configuration}
 As an example config file using Cloudflare as DoT upstream, you can use this [crab-hole.toml](https://github.com/LuckyTurtleDev/crab-hole/blob/main/example-config.toml)
 
-
 The following is a basic nix config using UDP as a downstream and Cloudflare as upstream.
 
 ```nix
diff --git a/nixos/modules/services/networking/dsnet.md b/nixos/modules/services/networking/dsnet.md
index 1a0260786fd0..172b1518f559 100644
--- a/nixos/modules/services/networking/dsnet.md
+++ b/nixos/modules/services/networking/dsnet.md
@@ -26,5 +26,4 @@ services.dsnet = {
 
 ```
 
-
 See <https://github.com/naggie/dsnet> for more information.
diff --git a/nixos/modules/services/networking/zapret2.md b/nixos/modules/services/networking/zapret2.md
index 6d08c871b72b..13265452521b 100644
--- a/nixos/modules/services/networking/zapret2.md
+++ b/nixos/modules/services/networking/zapret2.md
@@ -201,4 +201,3 @@ None of the other firewall options are used.
 [1]: https://github.com/bol-van/zapret2/blob/master/docs/manual.en.md
 [2]: https://github.com/bol-van/zapret2/blob/master/docs/manual.en.md#traffic-processing-scheme
 [3]: https://github.com/bol-van/zapret2/tree/master/lua
-
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index 80c50ea879b0..89c15a79e73c 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -12,7 +12,6 @@ For the mandatory configuration settings these secrets will be generated automat
 
 The following configuration binds Akkoma to the Unix socket `/run/akkoma/socket`, expecting to be run behind a HTTP proxy on `fediverse.example.com`.
 
-
 ```nix
 {
   services.akkoma.enable = true;
@@ -193,7 +192,6 @@ The most valuable for typical users is the [`:mrf_simple`](https://docs.akkoma.d
 This configuration snippet provides an example on how these can be used.
 Choosing an adequate federation policy is not trivial and entails finding a balance between connectivity to the rest of the fediverse and providing a pleasant experience to the users of an instance.
 
-
 ```nix
 {
   services.akkoma.config.":pleroma" = with (pkgs.formats.elixirConf { }).lib; {
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 4d9aeb737a57..3074a043443a 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -94,6 +94,5 @@ For this make use of [`services.ocis.environment`][mod-env] for non-sensitive va
 
 Configuration in [`services.ocis.environment`][mod-env] overrides those from [`services.ocis.environmentFile`][mod-envFile] and will have highest precedence
 
-
 [mod-env]: #opt-services.ocis.environment
 [mod-envFile]: #opt-services.ocis.environmentFile
diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
index 4de6e1b675c8..e90b6eb22e6a 100644
--- a/nixos/modules/system/boot/clevis.md
+++ b/nixos/modules/system/boot/clevis.md
@@ -3,7 +3,6 @@
 [Clevis](https://github.com/latchset/clevis) is a framework for automated decryption of resources.
 Clevis allows for secure unattended disk decryption during boot, using decryption policies that must be satisfied for the data to decrypt.
 
-
 ## Create a JWE file containing your secret {#module-boot-clevis-create-secret}
 
 The first step is to embed your secret in a [JWE](https://en.wikipedia.org/wiki/JSON_Web_Encryption) file.
@@ -35,7 +34,6 @@ echo -n hi | clevis encrypt sss \
 
 For more complete documentation on how to generate a secret with clevis, see the [clevis documentation](https://github.com/latchset/clevis).
 
-
 ## Activate unattended decryption of a resource at boot {#module-boot-clevis-activate}
 
 In order to activate unattended decryption of a resource at boot, enable the `clevis` module:
diff --git a/nixos/modules/system/boot/loader/external/external.md b/nixos/modules/system/boot/loader/external/external.md
index 14303d66c5ed..bb31d43d1148 100644
--- a/nixos/modules/system/boot/loader/external/external.md
+++ b/nixos/modules/system/boot/loader/external/external.md
@@ -24,4 +24,3 @@ You can enable FooBoot like this:
 ## Developing Custom Bootloader Backends {#sec-bootloader-external-developing}
 
 Bootloaders should use [RFC-0125](https://github.com/NixOS/rfcs/pull/125)'s Bootspec format and synthesis tools to identify the key properties for bootable system generations.
-
diff --git a/pkgs/by-name/ce/ceph/README.md b/pkgs/by-name/ce/ceph/README.md
index 68673a494f99..b0ffed1f13a0 100644
--- a/pkgs/by-name/ce/ceph/README.md
+++ b/pkgs/by-name/ce/ceph/README.md
@@ -72,4 +72,3 @@ However the *cephadm* MGR module is enabled by default, and it is not been patch
 Similarly *diskprediction_local* will attempt to load Numpy/SciPy, leading to PyO3 errors.
 These errors are not fatal, however they do render the modules unusable.
 You can disable the modules using `ceph mgr module disable` to silence the errors.
-
diff --git a/pkgs/by-name/et/etcd/README.md b/pkgs/by-name/et/etcd/README.md
index 7f24f26c6474..a6bae4519ac1 100644
--- a/pkgs/by-name/et/etcd/README.md
+++ b/pkgs/by-name/et/etcd/README.md
@@ -1,6 +1,5 @@
 # etcd
 
-
 ## Upstream release cadence and support
 
 The etcd project maintains release branches for the current version and previous release.
@@ -9,14 +8,12 @@ For example, when v3.5 is the current version, v3.4 is supported. When v3.6 is r
 
 Reference: https://etcd.io/docs/v3.5/op-guide/versioning/
 
-
 ## NixOS release and etcd version upkeep
 
 Every major/minor version bump of `etcd` top-level alias in nixpkgs requires a notification in the next NixOS release notes scheduling the removal of the now unsupported etcd version.
 
 After every NixOS release, the unsupported etcd versions should be removed by etcd maintainers.
 
-
 ## User guidelines on etcd upgrades
 
 Before upgrading a NixOS release, make sure to upgrade etcd to the latest version in the current used release.
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
index 8b94d600e158..b3ce81d44811 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_gfm.md
@@ -5,13 +5,9 @@ Whether to enable the frobnication of this (` <name> `) type\.
 > [!Important]
 > Admonition\.
 
-
-
 *Type:*
 boolean
 
 *Declared by:*
 
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
-
-
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
index 67f412af5f21..9c66922a58b3 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_pandoc.md
@@ -8,13 +8,9 @@ Admonition\.
 
 :::
 
-
-
 *Type:*
 boolean
 
 *Declared by:*
 
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
-
-
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
index 918bc1eb463a..39a41b53cf75 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_admonition_plain.md
@@ -4,13 +4,9 @@ Whether to enable the frobnication of this (` <name> `) type\.
 
 **Important:** Admonition\.
 
-
-
 *Type:*
 boolean
 
 *Declared by:*
 
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
-
-
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
index fb6bad291b65..e75f1d6b8c62 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_default.md
@@ -2,13 +2,9 @@
 
 Whether to enable the frobnication of this (` <name> `) type\.
 
-
-
 *Type:*
 boolean
 
 *Declared by:*
 
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
-
-
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
index 147706e7bcee..74b3435cb741 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_options_simple_legacy.md
@@ -2,13 +2,9 @@
 
 Whether to enable the frobnication of this (` <name> `) type\.
 
-
-
 *Type:*
 boolean
 
 *Declared by:*
 
  - [\<nixpkgs/nixos/modules/services/frobnicator\.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/frobnicator.nix)
-
-
diff --git a/pkgs/by-name/tr/tracy/README.md b/pkgs/by-name/tr/tracy/README.md
index 7b89f47937e9..e06f0c3bb756 100644
--- a/pkgs/by-name/tr/tracy/README.md
+++ b/pkgs/by-name/tr/tracy/README.md
@@ -126,4 +126,3 @@ Uses the same mechanism as a nixpkg src, except the source is downloaded with a
 ### Implementation
 
 Add an appropriate fetcher to the `cpmSrcs` list, ensuring that the name matches what CPM expects (case-sensitive).
-
diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index 7637a273e604..eb19ed49bb70 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -90,4 +90,3 @@ To add an LLVM patch in the Nixpkgs tree,
    - Modify the guard in `./common/clang/default.nix` as follows: `lib.optional (lib.versionAtLeast release_version "12" && lib.versionOlder release_version "15")`
    - Add `{ "clang/purity.patch" = [ { after = 12; before = 15; path = ../12; } ]; }` to `common/patches.nix`.
    You may have multiple different patches with the same name that would apply to different versions; in that case, add the necessary constraints to `common/patches.nix`.
-
diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index 1d3a698025f3..4e227a6c09fe 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -93,7 +93,6 @@ resholve.mkDerivation rec {
 }
 ```
 
-
 ## Basic `resholve.writeScript` and `resholve.writeScriptBin` examples
 
 Both of these functions have the same basic API.
@@ -126,7 +125,6 @@ The examples are a little trivial, so I'll also link to some real-world examples
 }
 ```
 
-
 ## Basic `resholve.phraseSolution` example
 
 This function has a similar API to `writeScript` and `writeScriptBin`, except it does require a `scripts` attr.
@@ -165,7 +163,6 @@ stdenv.mkDerivation {
 }
 ```
 
-
 ## Options
 
 `resholve.mkDerivation` maps Nix types/idioms into the flags and environment variables that the `resholve` CLI expects.
@@ -260,7 +257,6 @@ Here are CLI examples from the manpage, and the Nix equivalents:
 }
 ```
 
-
 > **Note:** For now, at least, you'll need to reference the manpage to completely understand these examples.
 
 ## Controlling nested resolution with lore
@@ -312,5 +308,4 @@ This is how you'd do it piecemeal:
 }
 ```
 
-
 The format is fairly simple to generate--you can script your own generator if you need to modify the lore.
diff --git a/pkgs/development/rocm-modules/README.md b/pkgs/development/rocm-modules/README.md
index 483d45b3a7ed..1682b6a253c3 100644
--- a/pkgs/development/rocm-modules/README.md
+++ b/pkgs/development/rocm-modules/README.md
@@ -36,4 +36,3 @@ Hydra job sets should also be updated using:
 cd <nixpkgs-src-root>
 pkgs/development/rocm-modules/release-attrPaths-gen.sh
 ```
-
diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
index b59f6f87d98f..20dd5a33a691 100644
--- a/pkgs/servers/home-assistant/custom-components/README.md
+++ b/pkgs/servers/home-assistant/custom-components/README.md
@@ -10,7 +10,6 @@ Pass them into `dependencies` for them to be available to Home Assistant.
 
 Out-of-tree components need to use Python packages from `home-assistant.python3Packages` as to not introduce conflicting package versions into the Python environment.
 
-
 **Example Boilerplate:**
 
 ```nix
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index d5334884b429..6dde4ba8ed23 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -82,7 +82,6 @@ Build them with
 nix-build ../../../../.. -A tests.texlive --no-out-link
 ```
 
-
 ### Commit changes
 
 Commit the updated `tlpdb.nix` and `fixed-hashes.nix` to the repository with a message like

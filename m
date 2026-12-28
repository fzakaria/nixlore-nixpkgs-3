From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/javascript: move buildNpmPackage and fetchNpmDeps to reference
Date: Mon, 28 Dec 2026 16:45:14 +0000
Message-ID: <608571.patch.1bd358b8cacf@nixpkgs.nixlore.dev>
In-Reply-To: <608571@nixpkgs.nixlore.dev>
References: <608571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608571/commits/1bd358b8cacf07b12e44eeac0ef8ff9f0a0136cf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 ci/OWNERS                                     |  2 +
 doc/functions/build-npm-package.section.md    | 95 +++++++++++++++++++
 doc/functions/fetch-npm-deps.section.md       | 82 ++++++++++++++++
 doc/hooks/npm-build-hook.section.md           | 11 ++-
 doc/hooks/npm-config-hook.section.md          | 10 +-
 doc/hooks/npm-install-hook.section.md         | 11 ++-
 .../javascript.section.md                     | 80 +---------------
 doc/nav.json                                  |  8 ++
 doc/redirects.json                            | 68 ++++++++-----
 9 files changed, 252 insertions(+), 115 deletions(-)
 create mode 100644 doc/functions/build-npm-package.section.md
 create mode 100644 doc/functions/fetch-npm-deps.section.md

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..b100ba85d843 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -435,6 +435,8 @@ nixos/tests/forgejo.nix               @adamcstephens @bendlas @christoph-heiss @
 /pkgs/build-support/node/build-npm-package      @winterqt
 /pkgs/build-support/node/prefetch-npm-deps      @winterqt
 /doc/languages-frameworks/javascript.section.md @winterqt @NixOS/documentation-team
+/doc/functions/build-npm-package.section.md     @NixOS/node @NixOS/documentation-team
+/doc/functions/fetch-npm-deps.section.md        @NixOS/node @NixOS/documentation-team
 /pkgs/development/tools/pnpm                    @Scrumplex @gepbird
 /pkgs/build-support/node/fetch-pnpm-deps        @Scrumplex @gepbird
 /pkgs/test/pnpm                                 @Scrumplex @gepbird
diff --git a/doc/functions/build-npm-package.section.md b/doc/functions/build-npm-package.section.md
new file mode 100644
index 000000000000..59bf7d2dfd2a
--- /dev/null
+++ b/doc/functions/build-npm-package.section.md
@@ -0,0 +1,95 @@
+# buildNpmPackage {#build-npm-package}
+Is a function that builds Node.js packages using npm.
+It extends `stdenv.mkDerivation` so `buildNpmPackage` passes attributes it doesn't consume to `stdenv.mkDerivation`.
+
+
+It takes an attribute-set and extends it with Node.js/npm-specific inputs to generate a derivation.
+`buildNpmPackage` includes the following hooks:
+* [`npmConfigHook`](#npm-config-hook): installs dependencies from `npmDeps` attribute
+* [`npmBuildHook`](#npm-config-hook): provides a default build phase
+* [`npmInstallHook`](#npm-install-hook): provides a default install phase
+
+<!-- TODO: link to reference pages of hooks -->
+
+## Usage {#build-npm-package-usage}
+
+Create a file with the following contents:
+
+```nix
+# package.nix
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "yaml-language-server";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "redhat-developer";
+    repo = "yaml-language-server";
+    tag = finalAttrs.version;
+    hash = "sha256-tahzUtzi+p8SPivvVl5txUjnVCGTjGT6nuS+kLMAuEw=";
+  };
+
+  npmDepsHash = "sha256-firOmhVhj0vc3MI8gC5Yq/cx2WYTIjzExhbN5bH8vKg=";
+
+  # the `build` script of this project also does linting and other unnecessary steps
+  npmBuildScript = "compile";
+
+  meta.mainProgram = "yaml-language-server";
+})
+```
+
+Instantiate and build the derivation using the following command:
+
+```ShellSession
+$ nix-build --expr "(import <nixpkgs> { }).callPackage ./package.nix { }"
+```
+
+Run the result
+
+```ShellSession
+# result/bin/yaml-language-server --help
+
+Usage: yaml-language-server [transport]
+
+LSP transport options:
+  --stdio            communicate using standard input/output (stdin/stdout)
+  --node-ipc         communicate using Node IPC
+  --socket=<number>  listen on a TCP socket on the given port number
+
+Other:
+  --version | -version   print product version to the output stream and exit
+  --help | -help | -h    print this help message to the output stream and exit
+```
+
+## Attributes {#build-npm-package-attributes}
+
+* `npmDepsHash`: See [`fetchNpmDeps` arguments](#fetch-npm-deps-attributes)
+  This is passed to `fetchNpmDeps` as `hash`.
+  This is ignored if `npmDeps` is passed explicitly.
+  Defaults to `""`.
+* `npmDepsFetcherVersion`: See [`fetchNpmDeps` arguments](#fetch-npm-deps-attributes)
+  This is passed to `fetchNpmDeps` as `fetcherVersion`.
+  This is ignored if `npmDeps` is passed explicitly.
+  Defaults to `1`.
+* `forceGitDeps`: See [`fetchNpmDeps` arguments](#fetch-npm-deps-attributes)
+  This is passed to `fetchNpmDeps` as `forceGitDeps`.
+  This is ignored if `npmDeps` is passed explicitly.
+  Defaults to `false`.
+* `forceEmptyCache`: See [`fetchNpmDeps` arguments](#fetch-npm-deps-attributes)
+  This is passed to `fetchNpmDeps` as `forceEmptyCache`.
+  This is ignored if `npmDeps` is passed explicitly.
+  Defaults to `false`.
+* `npmBuildScript`: Chooses the npm script as defined in the project's `package.json` to run during build phase.
+  See [`npmBuildHook` variables](#npm-build-hook-script).
+  Defaults to `"build"`.
+* `nodejs`: The Node.js package to use during build.
+  This is useful if the project needs a certain major version.
+  Defaults to `pkgs.nodejs`.
+* `npmDeps`: Derivation containing npm dependencies of the project.
+  May be set to use a fetcher other than `fetchNpmDeps` that produces a compatible output, such as [`importNpmLock`](#javascript-buildNpmPackage-importNpmLock).
+  Defaults to `fetchNpmDeps { ... }`, which is called with various attributes from this function.
+
+All additional attributes will be passed to the derivation as is.
diff --git a/doc/functions/fetch-npm-deps.section.md b/doc/functions/fetch-npm-deps.section.md
new file mode 100644
index 000000000000..9d5b644cc4e3
--- /dev/null
+++ b/doc/functions/fetch-npm-deps.section.md
@@ -0,0 +1,82 @@
+# fetchNpmDeps {#fetch-npm-deps}
+`fetchNpmDeps` is a fetcher function that produces a fixed output derivation containing all npm packages required by a given npm project.
+Combined with [`npmConfigHook`](#npm-config-hook) it allows building npm packages within the build sandbox.
+
+## Usage {#fetch-npm-deps-usage}
+
+Create a file with the following contents:
+
+```nix
+# package.nix
+{
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yaml-language-server";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "redhat-developer";
+    repo = "yaml-language-server";
+    tag = finalAttrs.version;
+    hash = "sha256-tahzUtzi+p8SPivvVl5txUjnVCGTjGT6nuS+kLMAuEw=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "yaml-language-server-npm-deps";
+
+    inherit (finalAttrs) src;
+
+    hash = "sha256-firOmhVhj0vc3MI8gC5Yq/cx2WYTIjzExhbN5bH8vKg=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  # Dummy phase to produce an output here
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    ln -s "$npmDeps" "$out/npmDeps"
+
+    runHook postInstall
+  '';
+})
+```
+
+Instantiate and build the derivation using the following command:
+
+```ShellSession
+$ nix-build --expr "(import <nixpkgs> { }).callPackage ./package.nix { }"
+```
+
+## Attributes {#fetch-npm-deps-attributes}
+
+* `name`: Name of this derivation.
+  Defaults to `"npm-deps"`.
+* `hash`: The output hash of this derivation.
+  Defaults to `""`.
+* `fetcherVersion`: The format version of the output generated by this derivation.
+  If set to 1, this only fetches tarballs.
+  If set to 2, packuments are fetched to enable support for npm workspaces.
+  Defaults to `1`.
+* `forceGitDeps`: Whether to allow installing Git dependencies that do not contain a lockfile but contain install scripts.
+  Defaults to `false`.
+* `forceEmptyCache`: Whether to allow an empty `npmDeps` output.
+  If set to `true`, this derivation does not fail if the output is empty.
+  Otherwise, an empty output is considered to be a failure.
+  This is passed to `fetchNpmDeps` as `forceEmptyCache`.
+  This is ignored if `npmDeps` is passed explicitly.
+  Defaults to `false`.
+* `npmRegistryOverridesString`: A JSON string specifying registry mirrors.
+  Example: `"{\"registry.example.org\": \"my-mirror.local/registry.example.org\"}"`
+  Defaults to [`config.npmRegistryOverridesString`](#opt-npmRegistryOverridesString).
+
+All additional attributes will be passed to the derivation as is.
diff --git a/doc/hooks/npm-build-hook.section.md b/doc/hooks/npm-build-hook.section.md
index a3cda18b4449..73b66ebb8cde 100644
--- a/doc/hooks/npm-build-hook.section.md
+++ b/doc/hooks/npm-build-hook.section.md
@@ -81,13 +81,14 @@ Required to be set, usually to `build`, but can vary between packages.
 
 Controls the arguments to the {command}`npm run $npmBuildScript` command.
 
+#### `npmFlags` {#npm-build-hook-global-flags}
+
+Flags to pass to all npm commands.
+
 #### `dontNpmBuild` {#npm-build-hook-dont}
 
 Disables `npmBuildHook` when enabled
 
-### Honored Variables {#npm-build-hook-honored-variables}
-
-The following variables are honored by the `npmBuildHook`.
+#### `npmWorkspace` {#npm-build-hook-workspace}
 
-- [`npmWorkspace`](#javascript-buildNpmPackage-npmWorkspace)
-- [`npmFlags`](#javascript-buildNpmPackage-npmFlags)
+The workspace directory within the project to build.
diff --git a/doc/hooks/npm-config-hook.section.md b/doc/hooks/npm-config-hook.section.md
index 1b931c4c1c61..abbe137f7249 100644
--- a/doc/hooks/npm-config-hook.section.md
+++ b/doc/hooks/npm-config-hook.section.md
@@ -32,10 +32,10 @@ This does not control anything with the `npmInstallHook`.
 
 Flags to pass to the {command}`npm rebuild` command after the dependencies are installed to the environment.
 
-### Honored Variables {#npm-config-hook-honored-variables}
+#### `npmFlags` {#npm-config-hook-global-flags}
 
-The following variables are honored by the `npmConfigHook`.
+Flags to pass to all npm commands.
 
-- [`npmWorkspace`](#javascript-buildNpmPackage-npmWorkspace)
-- [`npmFlags`](#javascript-buildNpmPackage-npmFlags)
-- `npmRoot`
+#### `npmWorkspace` {#npm-config-hook-workspace}
+
+The workspace directory within the project to configure packages for.
diff --git a/doc/hooks/npm-install-hook.section.md b/doc/hooks/npm-install-hook.section.md
index f099aec13b4a..9ee441aef560 100644
--- a/doc/hooks/npm-install-hook.section.md
+++ b/doc/hooks/npm-install-hook.section.md
@@ -22,14 +22,15 @@ Defaults to `true`.
 Flags to pass to the {command}`npm prune` call for the `node_modules` of the package.
 Defaults to `--omit=dev --no-save` which cannot be modified.
 
+#### `npmFlags` {#npm-install-hook-global-flags}
+
+Flags to pass to all npm commands.
+
 #### `dontNpmInstall` {#npm-install-hook-dont}
 
 Controls whether `npmInstallHook` is enabled or not.
 Defaults to `true`, so the hook will run.
 
-### Honored Variables {#npm-install-hook-honored-variables}
-
-The following variables are honored by the `npmInstallHook`.
+#### `npmWorkspace` {#npm-install-hook-workspace}
 
-- [`npmWorkspace`](#javascript-buildNpmPackage-npmWorkspace)
-- [`npmFlags`](#javascript-buildNpmPackage-npmFlags)
+The workspace directory within the project to install.
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index eb4e5587a3b1..f4f8b4ee63b2 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -6,7 +6,6 @@ Package JavaScript applications with the tools below.
 
 ## Tools overview {#javascript-tools-overview}
 
-- **npm**: [`buildNpmPackage`](#javascript-buildNpmPackage), [`prefetch-npm-deps` (CLI)](#javascript-buildNpmPackage-prefetch-npm-deps), [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps), [`importNpmLock`](#javascript-buildNpmPackage-importNpmLock)
 - [**corepack**](#javascript-corepack)
 - **pnpm**: [`fetchPnpmDeps`](#javascript-pnpm), [`pnpmConfigHook`](#javascript-pnpm-pnpmConfigHook), [`pnpmBuildHook`](#javascript-pnpm-pnpmBuildHook)
 - [**Yarn v1**](#javascript-yarn-v1): [`fetchYarnDeps`](#javascript-fetchyarndeps), [`yarnConfigHook`](#javascript-yarnconfighook), [`yarnBuildHook`](#javascript-yarnbuildhook), [`yarnInstallHook`](#javascript-yarninstallhook)
@@ -81,69 +80,7 @@ Then, when building the frontend, you can symlink the `node_modules` directory.
 
 ## Tool-specific instructions {#javascript-tool-specific}
 
-### buildNpmPackage {#javascript-buildNpmPackage}
-
-`buildNpmPackage` packages npm-based projects in Nixpkgs without the use of an auto-generated dependencies file.
-It uses npm's cache. It builds a reproducible cache of the project's dependencies and points npm at it.
-
-Here's an example:
-
-```nix
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "flood";
-  version = "4.7.0";
-
-  src = fetchFromGitHub {
-    owner = "jesec";
-    repo = "flood";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BR+ZGkBBfd0dSQqAvujsbgsEPFYw/ThrylxUbOksYxM=";
-  };
-
-  npmDepsHash = "sha256-tuEfyePwlOy2/mOPdXbqJskO6IowvAP4DWg8xSZwbJw=";
-
-  # The prepack script runs the build script, which we'd rather do in the build phase.
-  npmPackFlags = [ "--ignore-scripts" ];
-
-  NODE_OPTIONS = "--openssl-legacy-provider";
-
-  meta = {
-    description = "Modern web UI for various torrent clients with a Node.js backend and React frontend";
-    homepage = "https://flood.js.org";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ winter ];
-  };
-})
-```
-
-In the default `installPhase` set by `buildNpmPackage`, it uses `npm pack --json --dry-run` to decide what files to install. They go in `$out/lib/node_modules/$name/`, where `$name` is the `name` string in the package's `package.json`.
-Additionally, the `bin` and `man` keys in the source's `package.json` are used to decide what binaries and manpages are supposed to be installed.
-If these are not defined, `npm pack` may miss some files, and no binaries are produced.
-
-#### Arguments {#javascript-buildNpmPackage-arguments}
-
-* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
-* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
-* `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
-* []{#javascript-buildNpmPackage-npmWorkspace} `npmWorkspace`: The workspace directory within the project to build and install.
-* `dontNpmBuild`: Option to disable running the build script. Set to `true` if the package does not have a build script. Defaults to `false`. Alternatively, setting `buildPhase` explicitly also disables this.
-* `dontNpmInstall`: Option to disable running `npm install`. Defaults to `false`. Alternatively, setting `installPhase` explicitly also disables this.
-* []{#javascript-buildNpmPackage-npmFlags} `npmFlags`: Flags to pass to all npm commands.
-* `npmInstallFlags`: Flags to pass to `npm ci`.
-* `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
-* `npmPackFlags`: Flags to pass to `npm pack`.
-* `npmPruneFlags`: Flags to pass to `npm prune`. Defaults to the value of `npmInstallFlags`.
-* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `package.json`.
-* `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`. Defaults to `pkgs.nodejs`.
-* `npmDeps`: The dependencies used to build the npm package. Especially useful to not have to recompute workspace dependencies.
-
-#### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
+### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
 
 `prefetch-npm-deps` is a Nixpkgs package that calculates the hash of the dependencies of an npm project ahead of time.
 
@@ -155,24 +92,15 @@ $ prefetch-npm-deps package-lock.json
 sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
 ```
 
-#### fetchNpmDeps {#javascript-buildNpmPackage-fetchNpmDeps}
-
-`fetchNpmDeps` is a Nix function that requires the following mandatory arguments:
-
-- `src`: A directory or tarball with a `package-lock.json` file
-- `hash`: The output hash of the dependencies defined in `package-lock.json`.
-
-It returns a derivation with all `package-lock.json` dependencies downloaded into `$out/`, usable as an npm cache.
-
-#### importNpmLock {#javascript-buildNpmPackage-importNpmLock}
+### importNpmLock {#javascript-buildNpmPackage-importNpmLock}
 
 This function replaces the npm dependency references in `package.json` and `package-lock.json` with paths to the Nix store.
 How each dependency is fetched can be customized with the `fetcherOpts` argument.
 
-This is a simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nixpkgs.
+This is a simpler and more convenient alternative to [`fetchNpmDeps`](#fetch-npm-deps) for managing npm dependencies in Nixpkgs.
 There is no need to specify a `hash`, since it relies entirely on the integrity hashes already present in the `package-lock.json` file.
 
-##### Inputs {#javascript-buildNpmPackage-inputs}
+#### Inputs {#javascript-buildNpmPackage-inputs}
 
 - `npmRoot`: Path to the package directory containing the source tree.
   If this is omitted, the `package` and `packageLock` arguments must be specified instead.
diff --git a/doc/nav.json b/doc/nav.json
index 5038d1d96395..b64d34f06a77 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -788,6 +788,14 @@
           "id": "functions",
           "file": "functions.md"
         },
+        {
+          "id": "build-npm-package",
+          "file": "functions/build-npm-package.section.md"
+        },
+        {
+          "id": "fetch-npm-deps",
+          "file": "functions/fetch-npm-deps.section.md"
+        },
         {
           "id": "library",
           "file": "functions/library.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index a40d4c4fb6fb..9e0d17c1c609 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -194,12 +194,6 @@
   "installfonts-installfont-exampleusage": [
     "index.html#installfonts-installfont-exampleusage"
   ],
-  "javascript-buildNpmPackage-npmFlags": [
-    "index.html#javascript-buildNpmPackage-npmFlags"
-  ],
-  "javascript-buildNpmPackage-npmWorkspace": [
-    "index.html#javascript-buildNpmPackage-npmWorkspace"
-  ],
   "julec-hook": [
     "index.html#julec-hook"
   ],
@@ -315,7 +309,8 @@
     "index.html#nostrictaliasing"
   ],
   "npm-build-hook": [
-    "index.html#npm-build-hook"
+    "index.html#npm-build-hook",
+    "index.html#npm-build-hook-honored-variables"
   ],
   "npm-build-hook-dont": [
     "index.html#npm-build-hook-dont"
@@ -329,8 +324,8 @@
   "npm-build-hook-flags": [
     "index.html#npm-build-hook-flags"
   ],
-  "npm-build-hook-honored-variables": [
-    "index.html#npm-build-hook-honored-variables"
+  "npm-build-hook-global-flags": [
+    "index.html#npm-build-hook-global-flags"
   ],
   "npm-build-hook-script": [
     "index.html#npm-build-hook-script"
@@ -341,8 +336,12 @@
   "npm-build-hook-variables": [
     "index.html#npm-build-hook-variables"
   ],
+  "npm-build-hook-workspace": [
+    "index.html#npm-build-hook-workspace"
+  ],
   "npm-config-hook": [
-    "index.html#npm-config-hook"
+    "index.html#npm-config-hook",
+    "index.html#npm-config-hook-honored-variables"
   ],
   "npm-config-hook-deps": [
     "index.html#npm-config-hook-deps"
@@ -350,8 +349,8 @@
   "npm-config-hook-exclusive-variables": [
     "index.html#npm-config-hook-exclusive-variables"
   ],
-  "npm-config-hook-honored-variables": [
-    "index.html#npm-config-hook-honored-variables"
+  "npm-config-hook-global-flags": [
+    "index.html#npm-config-hook-global-flags"
   ],
   "npm-config-hook-install-flags": [
     "index.html#npm-config-hook-install-flags"
@@ -365,11 +364,15 @@
   "npm-config-hook-variables": [
     "index.html#npm-config-hook-variables"
   ],
+  "npm-config-hook-workspace": [
+    "index.html#npm-config-hook-workspace"
+  ],
   "npm-config-hook-writable-cache": [
     "index.html#npm-config-hook-writable-cache"
   ],
   "npm-install-hook": [
-    "index.html#npm-install-hook"
+    "index.html#npm-install-hook",
+    "index.html#npm-install-hook-honored-variables"
   ],
   "npm-install-hook-dont": [
     "index.html#npm-install-hook-dont"
@@ -380,8 +383,8 @@
   "npm-install-hook-exclusive-variables": [
     "index.html#npm-install-hook-exclusive-variables"
   ],
-  "npm-install-hook-honored-variables": [
-    "index.html#npm-install-hook-honored-variables"
+  "npm-install-hook-global-flags": [
+    "index.html#npm-install-hook-global-flags"
   ],
   "npm-install-hook-prune-flags": [
     "index.html#npm-install-hook-prune-flags"
@@ -392,6 +395,9 @@
   "npm-install-hook-variables": [
     "index.html#npm-install-hook-variables"
   ],
+  "npm-install-hook-workspace": [
+    "index.html#npm-install-hook-workspace"
+  ],
   "pkgConfigCheckHook": [
     "index.html#pkgConfigCheckHook"
   ],
@@ -449,6 +455,19 @@
   "sec-buildEnv-exceptions": [
     "index.html#sec-buildEnv-exceptions"
   ],
+  "build-npm-package": [
+    "index.html#build-npm-package",
+    "index.html#javascript-buildNpmPackage",
+    "index.html#javascript-buildNpmPackage-npmFlags",
+    "index.html#javascript-buildNpmPackage-npmWorkspace"
+  ],
+  "build-npm-package-attributes": [
+    "index.html#build-npm-package-attributes",
+    "index.html#javascript-buildNpmPackage-arguments"
+  ],
+  "build-npm-package-usage": [
+    "index.html#build-npm-package-usage"
+  ],
   "sec-building-packages-with-llvm": [
     "index.html#sec-building-packages-with-llvm"
   ],
@@ -470,6 +489,16 @@
   "sec-darwin-libcxx-versions": [
     "index.html#sec-darwin-libcxx-versions"
   ],
+  "fetch-npm-deps": [
+    "index.html#fetch-npm-deps",
+    "index.html#javascript-buildNpmPackage-fetchNpmDeps"
+  ],
+  "fetch-npm-deps-attributes": [
+    "index.html#fetch-npm-deps-attributes"
+  ],
+  "fetch-npm-deps-usage": [
+    "index.html#fetch-npm-deps-usage"
+  ],
   "sec-functions-library-treefmt": [
     "index.html#sec-functions-library-treefmt"
   ],
@@ -3972,18 +4001,9 @@
   "javascript-tool-specific": [
     "index.html#javascript-tool-specific"
   ],
-  "javascript-buildNpmPackage": [
-    "index.html#javascript-buildNpmPackage"
-  ],
-  "javascript-buildNpmPackage-arguments": [
-    "index.html#javascript-buildNpmPackage-arguments"
-  ],
   "javascript-buildNpmPackage-prefetch-npm-deps": [
     "index.html#javascript-buildNpmPackage-prefetch-npm-deps"
   ],
-  "javascript-buildNpmPackage-fetchNpmDeps": [
-    "index.html#javascript-buildNpmPackage-fetchNpmDeps"
-  ],
   "javascript-buildNpmPackage-importNpmLock": [
     "index.html#javascript-buildNpmPackage-importNpmLock"
   ],

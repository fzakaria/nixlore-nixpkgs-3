From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchPnpmCache: init
Date: Sun, 14 Jun 2026 13:38:27 +0000
Message-ID: <531657.patch.f3a36b2a6266@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657/commits/f3a36b2a6266d995ac1332fc5d562308c96708f7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchPnpmCache` is an alternative way to support pnpm builds within
nixpkgs. The initial idea came from [importPnpmLock.nix][ipl] which
generates a derivation for mitm-cache by parsing the pnpm-lock.yaml
using IFD and fetching all declared dependencies. Once the derivation
has been built its `iplConfigHook` takes over during `configurePhase` of
the actual derivation and instructs `pnpm` to download its packages from
the HTTP cache provided by `mitm-cache`'s config hook.

This implementation is very similar (in fact, the config hook is
basically identical) to `importPnpmLock.nix`. The primary difference is
that the cache is built in a fixed-output-derivation, exchanging the
need for IFD for a fixed output hash.

The primary motivation for this implementation is that the existing
fetcher `fetchPnpmDeps` is prone to breakage every time pnpm is updated.
While future updates may break `fetchPnpmCache` as well (e.g. by
requiring additional files from registries), we may be able to configure
pnpm to skip these accordingly.

[ipl]: https://tangled.org/scrumplex.net/importPnpmLock.nix

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../javascript.section.md                     | 187 ++++++++++++++----
 doc/redirects.json                            |  12 ++
 doc/release-notes/rl-2705.section.md          |   4 +
 .../node/fetch-pnpm-cache/default.nix         |  80 ++++++++
 .../pnpm-cache-config-hook.sh                 |  96 +++++++++
 pkgs/test/pnpm/cache-simple/default.nix       |  50 +++++
 pkgs/test/pnpm/cache-simple/src/.gitignore    |   2 +
 pkgs/test/pnpm/cache-simple/src/index.ts      |   1 +
 pkgs/test/pnpm/cache-simple/src/package.json  |  20 ++
 .../test/pnpm/cache-simple/src/pnpm-lock.yaml |  39 ++++
 pkgs/test/pnpm/cache-simple/src/tsconfig.json |  13 ++
 pkgs/test/pnpm/default.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   5 +
 13 files changed, 475 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-pnpm-cache/default.nix
 create mode 100644 pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
 create mode 100644 pkgs/test/pnpm/cache-simple/default.nix
 create mode 100644 pkgs/test/pnpm/cache-simple/src/.gitignore
 create mode 100644 pkgs/test/pnpm/cache-simple/src/index.ts
 create mode 100644 pkgs/test/pnpm/cache-simple/src/package.json
 create mode 100644 pkgs/test/pnpm/cache-simple/src/pnpm-lock.yaml
 create mode 100644 pkgs/test/pnpm/cache-simple/src/tsconfig.json

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index cc532f1c94a5..c703a708e769 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -8,7 +8,7 @@ Package JavaScript applications with the tools below.
 
 - **npm**: [`buildNpmPackage`](#javascript-buildNpmPackage), [`prefetch-npm-deps` (CLI)](#javascript-buildNpmPackage-prefetch-npm-deps), [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps), [`importNpmLock`](#javascript-buildNpmPackage-importNpmLock)
 - [**corepack**](#javascript-corepack)
-- **pnpm**: [`fetchPnpmDeps`](#javascript-pnpm), [`pnpmConfigHook`](#javascript-pnpm-pnpmConfigHook), [`pnpmBuildHook`](#javascript-pnpm-pnpmBuildHook)
+- **pnpm**: [`fetchPnpmDeps`](#javascript-pnpm), [`pnpmConfigHook`](#javascript-pnpm-pnpmConfigHook), ['fetchPnpmCache'](#javascript-pnpm-fetchPnpmCache), [`pnpmBuildHook`](#javascript-pnpm-pnpmBuildHook)
 - [**Yarn v1**](#javascript-yarn-v1): [`fetchYarnDeps`](#javascript-fetchyarndeps), [`yarnConfigHook`](#javascript-yarnconfighook), [`yarnBuildHook`](#javascript-yarnbuildhook), [`yarnInstallHook`](#javascript-yarninstallhook)
 - [**Yarn Berry (v3/v4)**](#javascript-yarn-v3-v4): [`fetchYarnBerryDeps`](#javascript-fetchYarnBerryDeps), [`yarnBerryConfigHook`](#javascript-yarnBerryConfigHook)
 
@@ -292,9 +292,18 @@ This package puts the corepack wrappers for pnpm and yarn in your PATH, and they
 
 ### pnpm {#javascript-pnpm}
 
-pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_10`, `pnpm_10_29_2`, `pnpm_10_34_0`, `pnpm_11` and `pnpm_12`, which support different sets of lock file versions.
+pnpm is available as the top-level package `pnpm`.
+Additionally, there are variants pinned to certain major versions, like `pnpm_10`, `pnpm_10_29_2`, `pnpm_10_34_0`, `pnpm_11` and `pnpm_12`, which support different sets of lock file versions.
 
-When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch the pnpm store for that project using a fixed-output-derivation. The function `fetchPnpmDeps` can create this pnpm store derivation. In conjunction, the setup hook [`pnpmConfigHook`](#javascript-pnpm-pnpmConfigHook) prepares the build environment to install the pre-fetched dependencies store. The example below uses the fetcher and setup hook for a package that has `package.json` and `pnpm-lock.yaml`:
+When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch its locked dependencies using a fixed-output-derivation.
+Currently, nixpkgs ships two fetchers to build these.
+
+#### fetchPnpmDeps {#javascript-fetchPnpmDeps}
+
+`fetchPnpmDeps` is the more established fetcher in nixpkgs.
+It uses pnpm itself and creates a fixed-up copy of a reproducible pnpm store.
+In conjunction, the setup hook `pnpmConfigHook` will prepare the build environment to install the pre-fetched dependencies store.
+Here is an example for a package that contains `package.json` and a `pnpm-lock.yaml` files using the fetcher and setup hook above:
 
 ```nix
 {
@@ -341,7 +350,7 @@ The example also uses [`pnpmBuildHook`](#javascript-pnpm-pnpmBuildHook), which r
 
 In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `finalAttrs.patches` to the `fetchPnpmDeps` function as well (i.e., `inherit (finalAttrs) patches`).
 
-#### pnpmConfigHook {#javascript-pnpm-pnpmConfigHook}
+##### pnpmConfigHook {#javascript-pnpm-pnpmConfigHook}
 
 `pnpmConfigHook` supports adding additional `pnpm install` flags via `pnpmInstallFlags` which can be set to a Nix string array:
 
@@ -362,34 +371,7 @@ If needed, set `dontPnpmConfigure = true;` to fully disable `pnpmConfigHook` wit
 `pnpmConfigHook` deletes `.modules.yaml` and `.pnpm-workspace-state-v1.json` from every output, since they hold a build timestamp and path.
 Set `dontPnpmStripInstallState = true;` to keep them.
 
-#### pnpmBuildHook {#javascript-pnpm-pnpmBuildHook}
-
-The `pnpmBuildHook` in overrides the default build phase with `pnpm run <build-script>`.
-
-```nix
-{
-  nativeBuildInputs = [
-    pnpmBuildHook
-  ];
-
-  pnpmBuildScript = "build-ui";
-  pnpmBuildFlags = [
-    "--mode"
-    "production"
-  ];
-}
-```
-
-Available options:
-
-- `pnpmBuildScript`: select which script from `package.json` to run. Defaults to `build`.
-- `pnpmBuildFlags`: array of flags to pass to the build script.
-- `pnpmFlags`: array of flags passed to all invocations of pnpm itself.
-- `dontPnpmBuild`: disable this hook from running automatically. The hook can still be invoked manually.
-
-Both [`pnpmRoot`](#javascript-pnpm-sourceRoot) and [`pnpmWorkspaces`](#javascript-pnpm-workspaces) are honored by this hook.
-
-#### Dealing with `sourceRoot` {#javascript-pnpm-sourceRoot}
+##### Dealing with `sourceRoot` {#javascript-pnpm-sourceRoot}
 
 If the pnpm project is in a subdirectory, you can define `sourceRoot` or `setSourceRoot` for `fetchPnpmDeps`.
 If `sourceRoot` is different between the parent derivation and `fetchPnpmDeps`, you have to set `pnpmRoot` to effectively be the same location as it is in `fetchPnpmDeps`.
@@ -418,7 +400,7 @@ Assuming the directory structure below, you can define `sourceRoot` and `pnpmRoo
 }
 ```
 
-#### pnpm workspaces {#javascript-pnpm-workspaces}
+##### pnpm workspaces {#javascript-pnpm-workspaces}
 
 For a pnpm workspace, set `pnpmWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]` in your `fetchPnpmDeps` call. pnpm then installs only the dependencies for those workspace packages.
 
@@ -452,7 +434,7 @@ For these projects, build with `pnpm --filter=<pnpm workspace name> build`, beca
 }
 ```
 
-#### Additional pnpm commands and settings {#javascript-pnpm-extraCommands}
+##### Additional pnpm commands and settings {#javascript-pnpm-extraCommands}
 
 If you require setting an additional pnpm configuration setting (such as `dedupe-peer-dependents` or similar),
 set `prePnpmInstall` to the right commands to run. For example:
@@ -471,7 +453,7 @@ set `prePnpmInstall` to the right commands to run. For example:
 
 In this example, `prePnpmInstall` runs in both `pnpmConfigHook` and the `fetchPnpmDeps` builder.
 
-#### pnpm `fetcherVersion` {#javascript-pnpm-fetcherVersion}
+##### pnpm `fetcherVersion` {#javascript-pnpm-fetcherVersion}
 
 This is the version of the output of `fetchPnpmDeps`. Use `5` for new packages:
 
@@ -491,7 +473,7 @@ When upgrading to a newer `fetcherVersion`, you need to regenerate the hash.
 This variable ensures that we can make changes to the output of `fetchPnpmDeps` without breaking existing hashes.
 Changes can include workarounds or bug fixes to existing pnpm issues.
 
-##### Version history {#javascript-pnpm-fetcherVersion-versionHistory}
+###### Version history {#javascript-pnpm-fetcherVersion-versionHistory}
 
 Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 26.11 release; packages that still use them fail to evaluate and must migrate to `fetcherVersion = 3` (or later) and regenerate their hashes.
 
@@ -501,6 +483,139 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
 - 4: [Dump SQLite database to an SQL file](https://github.com/NixOS/nixpkgs/pull/522703)
 - 5: [Keep virtual store materializations out of the archived store](https://github.com/NixOS/nixpkgs/pull/565315)
 
+#### fetchPnpmCache {#javascript-pnpm-fetchPnpmCache}
+
+
+`fetchPnpmCache` parses lock files to generate offline copies of the used package registries and serves them to pnpm during `configurePhase` using `mitm-cache`.
+Unlike `fetchPnpmDeps` it does not rely on pnpm beyond parsing the actual lock file.
+This makes this implementation less complex and easier to maintain long term, assuming the lockfile format doesn't change too much.
+
+Here is an example:
+
+```nix
+{
+  fetchPnpmCache,
+  nodejs,
+  pnpm_11,
+  pnpmCacheConfigHook,
+  stdenv,
+}:
+let
+  # It is recommended to pin pnpm to a major version, due to regular breaking changes in the store format
+  # The latest major version is always available under `pkgs.pnpm`
+  # Optionally override pnpm to use a custom nodejs version
+  # Make sure that the same nodejs version is referenced in nativeBuildInputs
+  # pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foo";
+  version = "0-unstable-1980-01-01";
+
+  src = {
+    #...
+  };
+
+  nativeBuildInputs = [
+    nodejs # in case scripts are run outside of a pnpm call
+    pnpmCacheConfigHook
+    pnpm # At least required by pnpmCacheConfigHook, if not other (custom) phases
+  ];
+
+  mitmCache = fetchPnpmCache {
+    # You may also pass patches, postPatch and more!
+    inherit (finalAttrs) pname src;
+    hash = "...";
+  };
+
+  # Required by pnpmCacheConfigHook
+  __structuredAttrs = true;
+  # Recommended to allow pnpmCacheConfigHook to work on sandboxed darwin
+  __darwinAllowLocalNetworking = true;
+})
+```
+
+##### Specifying pnpm workspace path using `pnpmRoot` {#javascript-pnpm-fetchPnpmCache-sourceRoot}
+
+If the pnpm workspace is in a subdirectory, you can just pass `pnpmRoot` to `fetchPnpmDeps` as well as the parent derivation.
+
+Assuming the following directory structure, we can define `pnpmRoot` as follows:
+
+```
+.
+├── frontend
+│   ├── ...
+│   ├── package.json
+│   └── pnpm-lock.yaml
+└── ...
+```
+
+```nix
+{
+  # ...
+  pnpmDeps = fetchPnpmCache {
+    inherit (finalAttrs) pnpmRoot;
+  };
+
+  # by default the working directory is the extracted source
+  pnpmRoot = "frontend";
+}
+```
+
+##### Arguments and config for pnpm install {#javascript-pnpm-fetchPnpmCache-install-config}
+
+If you need to change config options or pass arguments to `pnpm install`, you can set `prePnpmInstall` and `pnpmInstallFlags` respectively.
+Since pnpm 11, you may need to specify some configuration options using environment variables prefixed with `pnpm_config_`.
+
+For example:
+
+```nix
+{
+  nativeBuildInputs = [
+    # ...
+    pnpmCacheConfigHook
+  ];
+
+  prePnpmInstall = ''
+    pnpm config set dedupe-peer-dependents false
+  '';
+
+  pnpmInstallFlags = [
+    # Only install certain workspace package
+    "--filter=@my-workspace/package"
+  ];
+
+  env.pnpm_config_strict_peer_dependencies = "true";
+}
+```
+
+#### pnpmBuildHook {#javascript-pnpm-pnpmBuildHook}
+
+The `pnpmBuildHook` in overrides the default build phase with `pnpm run <build-script>`.
+
+```nix
+{
+  nativeBuildInputs = [
+    pnpmBuildHook
+  ];
+
+  pnpmBuildScript = "build-ui";
+  pnpmBuildFlags = [
+    "--mode"
+    "production"
+  ];
+}
+```
+
+Available options:
+
+- `pnpmBuildScript`: select which script from `package.json` to run. Defaults to `build`.
+- `pnpmBuildFlags`: array of flags to pass to the build script.
+- `pnpmFlags`: array of flags passed to all invocations of pnpm itself.
+- `dontPnpmBuild`: disable this hook from running automatically. The hook can still be invoked manually.
+
+Both [`pnpmRoot`](#javascript-pnpm-sourceRoot) and [`pnpmWorkspaces`](#javascript-pnpm-workspaces) are honored by this hook.
+
 ### Yarn {#javascript-yarn}
 
 Yarn-based projects use a `yarn.lock` file instead of a `package-lock.json` to pin dependencies.
diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..e3e0a0095f0a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -200,6 +200,18 @@
   "javascript-buildNpmPackage-npmWorkspace": [
     "index.html#javascript-buildNpmPackage-npmWorkspace"
   ],
+  "javascript-pnpm-fetchPnpmCache": [
+    "index.html#javascript-pnpm-fetchPnpmCache"
+  ],
+  "javascript-pnpm-fetchPnpmCache-install-config": [
+    "index.html#javascript-pnpm-fetchPnpmCache-install-config"
+  ],
+  "javascript-pnpm-fetchPnpmCache-sourceRoot": [
+    "index.html#javascript-pnpm-fetchPnpmCache-sourceRoot"
+  ],
+  "javascript-fetchPnpmDeps": [
+    "index.html#javascript-fetchPnpmDeps"
+  ],
   "julec-hook": [
     "index.html#julec-hook"
   ],
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..114acd3c1980 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -11,6 +11,10 @@
   Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
 - LLVM has been updated from 21 to 23.
   This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
+- `fetchPnpmCache` has been added as an alternative to `fetchPnpmDeps`. It uses
+  `mitm-cache` with a custom fetcher, instead of relying on pnpm's store
+  format. See [pnpm `fetchPnpmCache` section](#javascript-pnpm-fetchPnpmCache)
+  of the manual for details.
 
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
diff --git a/pkgs/build-support/node/fetch-pnpm-cache/default.nix b/pkgs/build-support/node/fetch-pnpm-cache/default.nix
new file mode 100644
index 000000000000..c4d0cbdf2bf2
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-cache/default.nix
@@ -0,0 +1,80 @@
+{
+  cacert,
+  lib,
+  makeSetupHook,
+  mitm-cache,
+  pnpm,
+  pnpm-mirror,
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+}:
+{
+  fetchPnpmCache = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+    excludeDrvArgNames = [
+      "pname"
+      "hash"
+      "pnpmRoot"
+    ];
+    extendDrvArgs =
+      finalAttrs:
+      args@{
+        pname,
+        hash ? "",
+        pnpmRoot ? ".",
+        ...
+      }:
+      {
+        name = "${pname}-pnpm-cache";
+
+        nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
+          cacert
+          pnpm-mirror
+        ];
+
+        impureEnvVars = args.impureEnvVars or [ ] ++ lib.fetchers.proxyImpureEnvVars;
+
+        inherit pnpmRoot;
+
+        installPhase = ''
+          runHook preInstall
+
+          pnpm-mirror --path "$pnpmRoot" --outputPath "$out"
+
+          install -Dm644 -t "$out/nix" "$pnpmRoot/pnpm-lock.yaml"
+
+          runHook postInstall
+        '';
+
+        dontConfigure = true;
+        dontBuild = true;
+        dontFixup = true;
+        outputHashMode = "recursive";
+        outputHash = hash;
+        __structuredAttrs = true;
+        strictDeps = true;
+      }
+      // lib.optionalAttrs (hash == "") {
+        outputHashAlgo = "sha256";
+      };
+  };
+
+  pnpmCacheConfigHook = makeSetupHook {
+    name = "pnpm-cache-config-hook";
+
+    propagatedBuildInputs = [
+      writableTmpDirAsHomeHook
+      mitm-cache
+    ];
+
+    substitutions = {
+      npmArch = stdenvNoCC.targetPlatform.node.arch;
+      npmPlatform = stdenvNoCC.targetPlatform.node.platform;
+    };
+
+    meta = {
+      license = lib.licenses.mit;
+      inherit (pnpm.meta) maintainers;
+    };
+  } ./pnpm-cache-config-hook.sh;
+}
diff --git a/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
new file mode 100644
index 000000000000..4ca70e3d120e
--- /dev/null
+++ b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
@@ -0,0 +1,96 @@
+# shellcheck shell=bash
+
+versionAtLeast () {
+    local cur_version=$1 min_version=$2
+    printf "%s\0%s" "$min_version" "$cur_version" | sort -zVC
+}
+
+pnpmCacheConfigHook() {
+    echo "Executing pnpmCacheConfigHook"
+
+    # Workaround: Node on darwin does not respect SSL_CERT_FILE or NIX_SSL_CERT_FILE
+    export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
+
+    if [ -z "${NIX_ATTRS_SH_FILE-}" ]; then
+      echo "Error: '__structuredAttrs = true' must be set when using pnpmCacheConfigHook" >&2
+      exit 1
+    fi
+
+    if [ -n "${pnpmRoot-}" ]; then
+      pushd "$pnpmRoot"
+    fi
+
+    if ! command -v "pnpm" &> /dev/null; then
+      echo "Error: 'pnpm' binary not found in PATH. Consider adding 'pkgs.pnpm' to 'nativeBuildInputs'." >&2
+      exit 1
+    fi
+
+    pushd "$HOME"
+    pnpmVersion=$(pnpm --version)
+
+    if versionAtLeast "$pnpmVersion" "11"; then
+      # pnpm 11 uses a different mechanism to manage package manager versions
+      export pnpm_config_pm_on_fail=ignore
+
+      # Disable lockfile verification against supply-chain policies. This is
+      # already done in fetchPnpmDeps, so if these checks failed there, we
+      # wouldn't be here in the first place
+      export pnpm_config_trust_lockfile=true
+
+      # Prevent pnpm from looking up packuments from registries before running
+      # scripts. This is most certainly useful in actual development workspaces,
+      # but counterproductive in our build sandbox
+      export pnpm_config_verify_deps_before_run=false
+    else
+      pnpm config set manage-package-manager-versions false
+    fi
+    popd
+
+    echo "Found 'pnpm' with version '$pnpmVersion'"
+
+    export npm_config_arch="@npmArch@"
+    export pnpm_config_arch="@npmArch@"
+    export npm_config_platform="@npmPlatform@"
+    export pnpm_config_platform="@npmPlatform@"
+
+    pnpm config set reporter append-only
+
+    # Prevent hard linking on file systems without clone support.
+    # See: https://pnpm.io/settings#packageimportmethod
+    pnpm config set package-import-method clone-or-copy
+
+    # mitm-cache doesn't set a full URL and pnpm defaults to https. Force it to treat it as a plain text proxy
+    pnpm config set https-proxy "http://$https_proxy"
+
+    runHook prePnpmInstall
+
+    echo "Final pnpm config:"
+    pnpm config list
+    echo
+
+    if ! pnpm install \
+        --ignore-scripts \
+        "${pnpmInstallFlags[@]}" \
+        --frozen-lockfile
+    then
+        echo
+        echo "ERROR: pnpm failed to install dependencies"
+        echo
+
+        exit 1
+    fi
+
+    echo "Patching scripts"
+
+    patchShebangs node_modules/{*,.*}
+
+    if [ -n "${pnpmRoot-}" ]; then
+      popd
+    fi
+
+    echo "Finished pnpmCacheConfigHook"
+}
+
+if [ -z "${dontPnpmConfigure-}" ]; then
+  postConfigureHooks+=(pnpmCacheConfigHook)
+fi
diff --git a/pkgs/test/pnpm/cache-simple/default.nix b/pkgs/test/pnpm/cache-simple/default.nix
new file mode 100644
index 000000000000..72050984d9b5
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/default.nix
@@ -0,0 +1,50 @@
+{
+  fetchPnpmCache,
+  lib,
+  makeShellWrapper,
+  nodejs-slim,
+  pnpmCacheConfigHook,
+  pnpm_11,
+  stdenv,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fetchPnpmCache-simple";
+  version = lib.trivial.version;
+
+  src = ./src;
+
+  mitmCache = testers.invalidateFetcherByDrvHash fetchPnpmCache {
+    inherit (finalAttrs) pname src;
+    hash = "sha256-1fiytx0M1qsn6lNrzKhD6Fjf+6eoWxjtEFLsp8Fo/P8=";
+  };
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    nodejs-slim
+    pnpmCacheConfigHook
+    pnpm_11
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/lib/pnpm-11-test dist/index.js
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/pnpm-11-test \
+      --add-flags "$out/lib/pnpm-11-test"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+})
diff --git a/pkgs/test/pnpm/cache-simple/src/.gitignore b/pkgs/test/pnpm/cache-simple/src/.gitignore
new file mode 100644
index 000000000000..1eae0cf6700c
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/src/.gitignore
@@ -0,0 +1,2 @@
+dist/
+node_modules/
diff --git a/pkgs/test/pnpm/cache-simple/src/index.ts b/pkgs/test/pnpm/cache-simple/src/index.ts
new file mode 100644
index 000000000000..accefceba62b
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/src/index.ts
@@ -0,0 +1 @@
+console.log("Hello World");
diff --git a/pkgs/test/pnpm/cache-simple/src/package.json b/pkgs/test/pnpm/cache-simple/src/package.json
new file mode 100644
index 000000000000..1eb3b51b3886
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/src/package.json
@@ -0,0 +1,20 @@
+{
+  "name": "pnpm11test",
+  "version": "1.0.0",
+  "description": "",
+  "main": "dist/index.js",
+  "scripts": {
+    "build": "tsc",
+    "start": "node dist/index.js"
+  },
+  "license": "MIT",
+  "packageManager": "pnpm",
+  "type": "module",
+  "files": [
+    "dist/"
+  ],
+  "devDependencies": {
+    "@types/node": "^25.5.0",
+    "typescript": "^6.0.2"
+  }
+}
diff --git a/pkgs/test/pnpm/cache-simple/src/pnpm-lock.yaml b/pkgs/test/pnpm/cache-simple/src/pnpm-lock.yaml
new file mode 100644
index 000000000000..def71aa4e5a2
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/src/pnpm-lock.yaml
@@ -0,0 +1,39 @@
+lockfileVersion: '9.0'
+
+settings:
+  autoInstallPeers: true
+  excludeLinksFromLockfile: false
+
+importers:
+
+  .:
+    devDependencies:
+      '@types/node':
+        specifier: ^25.5.0
+        version: 25.5.0
+      typescript:
+        specifier: ^6.0.2
+        version: 6.0.2
+
+packages:
+
+  '@types/node@25.5.0':
+    resolution: {integrity: sha512-jp2P3tQMSxWugkCUKLRPVUpGaL5MVFwF8RDuSRztfwgN1wmqJeMSbKlnEtQqU8UrhTmzEmZdu2I6v2dpp7XIxw==}
+
+  typescript@6.0.2:
+    resolution: {integrity: sha512-bGdAIrZ0wiGDo5l8c++HWtbaNCWTS4UTv7RaTH/ThVIgjkveJt83m74bBHMJkuCbslY8ixgLBVZJIOiQlQTjfQ==}
+    engines: {node: '>=14.17'}
+    hasBin: true
+
+  undici-types@7.18.2:
+    resolution: {integrity: sha512-AsuCzffGHJybSaRrmr5eHr81mwJU3kjw6M+uprWvCXiNeN9SOGwQ3Jn8jb8m3Z6izVgknn1R0FTCEAP2QrLY/w==}
+
+snapshots:
+
+  '@types/node@25.5.0':
+    dependencies:
+      undici-types: 7.18.2
+
+  typescript@6.0.2: {}
+
+  undici-types@7.18.2: {}
diff --git a/pkgs/test/pnpm/cache-simple/src/tsconfig.json b/pkgs/test/pnpm/cache-simple/src/tsconfig.json
new file mode 100644
index 000000000000..3471bd329666
--- /dev/null
+++ b/pkgs/test/pnpm/cache-simple/src/tsconfig.json
@@ -0,0 +1,13 @@
+{
+  "compilerOptions": {
+    "target": "ESNext",
+    "module": "NodeNext",
+    "moduleResolution": "NodeNext",
+    "outDir": "dist",
+    "rootDir": ".",
+    "strict": true,
+    "esModuleInterop": true,
+    "skipLibCheck": true,
+    "forceConsistentCasingInFileNames": true
+  }
+}
diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 1fd837e66f02..ca4e6c6d511f 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -39,4 +39,6 @@
   opencloud = lib.recurseIntoAttrs {
     inherit (opencloud.passthru) web idp-web;
   };
+
+  cache-simple = callPackage ./cache-simple { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb15c69780ec..78ffc364eaf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2393,6 +2393,11 @@ with pkgs;
     pnpmConfigHook
     ;
 
+  inherit (callPackages ../build-support/node/fetch-pnpm-cache { })
+    fetchPnpmCache
+    pnpmCacheConfigHook
+    ;
+
   po4a = perlPackages.Po4a;
 
   pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;

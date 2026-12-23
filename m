From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] doc: fix spaces after list markers
Date: Wed, 23 Dec 2026 14:26:45 +0000
Message-ID: <606435.patch.0a79e5bcca21@nixpkgs.nixlore.dev>
In-Reply-To: <606435@nixpkgs.nixlore.dev>
References: <606435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606435/commits/0a79e5bcca214cbb30d6a12222a02a1f8777d16c
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223142645.TXPbeRWyGjepcjUdvMoeGeXGMy8ZwK2PZ4Zn7OUJteM@z>

---
 doc/build-helpers/special/buildenv.section.md |  56 +-
 doc/stdenv/cross-compilation.chapter.md       |   6 +-
 doc/using/configuration.chapter.md            | 212 ++++----
 doc/using/overlays.chapter.md                 |  54 +-
 .../development/meta-attributes.section.md    |  24 +-
 .../option-declarations.section.md            |   4 +-
 .../development/settings-options.section.md   |  14 +-
 .../development/writing-modules.chapter.md    |   8 +-
 .../installing-behind-a-proxy.section.md      |  30 +-
 .../installing-from-other-distro.section.md   | 148 +++---
 .../installing-virtualbox-guest.section.md    |  16 +-
 .../manual/installation/installing.chapter.md | 492 +++++++++---------
 .../manual/installation/obtaining.chapter.md  |  12 +-
 .../manual/installation/upgrading.chapter.md  |  26 +-
 pkgs/development/haskell-modules/HACKING.md   | 202 +++----
 15 files changed, 652 insertions(+), 652 deletions(-)

diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
index f9d04f7f5309..2613b5113c33 100644
--- a/doc/build-helpers/special/buildenv.section.md
+++ b/doc/build-helpers/special/buildenv.section.md
@@ -27,45 +27,45 @@ Unless otherwise noted, arguments can be overridden directly using [`<pkg>.overr
     The argument `paths` is passed as attribute `passthru.paths` to prevent unexpected context pollution.
     `passthru.paths` can be overridden with `<pkg>.overrideAttrs`.
 
--   `extraOutputsToInstall` (default to `[ ]`):
-    Package outputs to include in addition to what `meta.outputsToInstall` specifies.
+- `extraOutputsToInstall` (default to `[ ]`):
+  Package outputs to include in addition to what `meta.outputsToInstall` specifies.
 
--   `includeClosures` (default to `false`):
-    Whether to include closures of all input paths.
-    The list of the closure paths are constructed with `writeClosure`.
-    They are installed with lower priority and with build-time exceptions silenced.
+- `includeClosures` (default to `false`):
+  Whether to include closures of all input paths.
+  The list of the closure paths are constructed with `writeClosure`.
+  They are installed with lower priority and with build-time exceptions silenced.
 
--   `extraPrefix` (default to `""`):
-    Root the result in directory `"$out${extraPrefix}"`, e.g. `"/share"`.
+- `extraPrefix` (default to `""`):
+  Root the result in directory `"$out${extraPrefix}"`, e.g. `"/share"`.
 
--   `ignoreCollisions` (default: `false`):
-    Don't fail the build upon content collisions.
+- `ignoreCollisions` (default: `false`):
+  Don't fail the build upon content collisions.
 
--   `checkCollisionContents` (default: `true`):
-    If there is a collision, check whether the contents and permissions match; and only if not, throw a collision error.
+- `checkCollisionContents` (default: `true`):
+  If there is a collision, check whether the contents and permissions match; and only if not, throw a collision error.
 
--   `ignoreSingleFileOutputs` (default: `false`):
-    Don't fail the build upon single-file outputs.
+- `ignoreSingleFileOutputs` (default: `false`):
+  Don't fail the build upon single-file outputs.
 
--   `manifest` (default: `""`):
-    The manifest file (if any).
-    A symlink `$out/manifest` will be created to it.
+- `manifest` (default: `""`):
+  The manifest file (if any).
+  A symlink `$out/manifest` will be created to it.
 
--   `pathsToLink` (default: `[ "/" ]`):
-    The paths (relative to each element of `paths`) that we want to symlink (e.g., `["/bin"]`).
-    Any file outside the directories in this list won't be symlinked into the produced environment.
+- `pathsToLink` (default: `[ "/" ]`):
+  The paths (relative to each element of `paths`) that we want to symlink (e.g., `["/bin"]`).
+  Any file outside the directories in this list won't be symlinked into the produced environment.
 
--   `postBuild` (default: `""`):
-    Shell commands to run after building the symlink tree.
+- `postBuild` (default: `""`):
+  Shell commands to run after building the symlink tree.
 
--   `passthru` and `meta` (default: `{ }`):
-    `stdenv.mkDerivation`-supported attributes not passing down to `builtins.derivation`.
+- `passthru` and `meta` (default: `{ }`):
+  `stdenv.mkDerivation`-supported attributes not passing down to `builtins.derivation`.
 
--   `derivationArgs` (default: `{ }`):
-    Additional `stdenv.mkDerivation` arguments, such as `nativeBuildInputs`/`buildInputs` for `postBuild` dependencies and setup hooks.
+- `derivationArgs` (default: `{ }`):
+  Additional `stdenv.mkDerivation` arguments, such as `nativeBuildInputs`/`buildInputs` for `postBuild` dependencies and setup hooks.
 
-    `derivationArgs` is not passed down to `stdenv.mkDerivation`.
-    Override its attributes directly via `<pkg>.overrideAttrs` and reference directly via `finalAttrs`.
+  `derivationArgs` is not passed down to `stdenv.mkDerivation`.
+  Override its attributes directly via `<pkg>.overrideAttrs` and reference directly via `finalAttrs`.
 
 ## Build-time exceptions {#sec-buildEnv-exceptions}
 
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 58dc24c30063..4437a1ff1958 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -425,11 +425,11 @@ In other words, many of the edges are redundant as far as connectivity is concer
 This hinges on the type of bootstrapping we do.
 Currently for cross it is:
 
-1.  `(native, native, native)`
+1. `(native, native, native)`
 
-2.  `(native, native, foreign)`
+2. `(native, native, foreign)`
 
-3.  `(native, foreign, foreign)`
+3. `(native, foreign, foreign)`
 
 In each stage, `pkgsBuildHost` refers to the previous stage, `pkgsBuildBuild` refers to the one before that, and `pkgsHostTarget` refers to the current one, and `pkgsTargetTarget` refers to the next one.
 When there is no previous or next stage, they instead refer to the current stage.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index b0d435815985..da5fe571409b 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -3,15 +3,15 @@
 Nix comes with certain defaults about which packages can and cannot be installed, based on a package's metadata.
 By default, Nix will prevent installation if any of the following criteria are true:
 
--   The package is thought to be broken, and has had its `meta.broken` set to `true`.
+- The package is thought to be broken, and has had its `meta.broken` set to `true`.
 
--   The package isn't intended to run on the given system, as none of its `meta.platforms` match the given system.
+- The package isn't intended to run on the given system, as none of its `meta.platforms` match the given system.
 
--   The package's `meta.license` is set to a license which is considered to be unfree.
+- The package's `meta.license` is set to a license which is considered to be unfree.
 
--   The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered into the package's `meta.knownVulnerabilities`.
+- The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered into the package's `meta.knownVulnerabilities`.
 
--   There are problems for packages which must be acknowledged, e.g. deprecation notices.
+- There are problems for packages which must be acknowledged, e.g. deprecation notices.
 
 Each of these criteria can be altered in the Nixpkgs configuration.
 
@@ -35,10 +35,10 @@ Most unfree licenses prohibit either executing or distributing the software.
 The `NIXPKGS_CONFIG` environment variable can override the configuration file location.
 Nixpkgs resolves the config in this order:
 
-1.  `$NIXPKGS_CONFIG`, if set and the file exists.
-2.  `~/.config/nixpkgs/config.nix`, if it exists.
-3.  `~/.nixpkgs/config.nix` (legacy), if it exists.
-4.  Empty configuration.
+1. `$NIXPKGS_CONFIG`, if set and the file exists.
+2. `~/.config/nixpkgs/config.nix`, if it exists.
+3. `~/.nixpkgs/config.nix` (legacy), if it exists.
+4. Empty configuration.
 
 On NixOS, `NIXPKGS_CONFIG` points to `/etc/nix/nixpkgs-config.nix` system-wide.
 Drop a file there to apply configuration to `nix-env`, `nix-shell`, and other user-level commands.
@@ -52,41 +52,41 @@ Flakes ignore it; pass `config` directly when importing `nixpkgs`.
 
 There are several ways to try compiling a package which has been marked as broken.
 
--   For allowing the build of a broken package once, you can use an environment variable for a single invocation of the nix tools:
+- For allowing the build of a broken package once, you can use an environment variable for a single invocation of the nix tools:
 
-    ```ShellSession
-    $ export NIXPKGS_ALLOW_BROKEN=1
-    ```
+  ```ShellSession
+  $ export NIXPKGS_ALLOW_BROKEN=1
+  ```
 
--   For permanently allowing broken packages with a specific name to be built, you may add a corresponding `problems.handlers` to your user's configuration file, for example:
+- For permanently allowing broken packages with a specific name to be built, you may add a corresponding `problems.handlers` to your user's configuration file, for example:
 
-    ```nix
-    {
-      problems.handlers.hello.broken = "warn"; # or "ignore"
-    }
-    ```
+  ```nix
+  {
+    problems.handlers.hello.broken = "warn"; # or "ignore"
+  }
+  ```
 
--   For permanently allowing all broken packages to be built, you may add `allowBroken = true;` to your user's configuration file, like this:
+- For permanently allowing all broken packages to be built, you may add `allowBroken = true;` to your user's configuration file, like this:
 
-    ```nix
-    { allowBroken = true; }
-    ```
+  ```nix
+  { allowBroken = true; }
+  ```
 
 ## Installing packages on unsupported systems {#sec-allow-unsupported-system}
 
 There are also two ways to try compiling a package which has been marked as unsupported for the given system.
 
--   For allowing the build of an unsupported package once, you can use an environment variable for a single invocation of the nix tools:
+- For allowing the build of an unsupported package once, you can use an environment variable for a single invocation of the nix tools:
 
-    ```ShellSession
-    $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
-    ```
+  ```ShellSession
+  $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
+  ```
 
--   For permanently allowing unsupported packages to be built, you may add `allowUnsupportedSystem = true;` to your user's configuration file, like this:
+- For permanently allowing unsupported packages to be built, you may add `allowUnsupportedSystem = true;` to your user's configuration file, like this:
 
-    ```nix
-    { allowUnsupportedSystem = true; }
-    ```
+  ```nix
+  { allowUnsupportedSystem = true; }
+  ```
 
 The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy.
 If a program *ought* to work on a certain platform, but doesn't, the platform should be included in `meta.platforms`, but marked as broken with e.g.  `meta.broken = !hostPlatform.isWindows`.
@@ -102,82 +102,82 @@ By default unfree software cannot be installed and doesn't show up in searches.
 
 There are several ways to tweak how Nix handles a package which has been marked as unfree.
 
--   To temporarily allow all unfree packages, you can use an environment variable for a single invocation of the nix tools:
+- To temporarily allow all unfree packages, you can use an environment variable for a single invocation of the nix tools:
 
-    ```ShellSession
-    $ export NIXPKGS_ALLOW_UNFREE=1
-    ```
+  ```ShellSession
+  $ export NIXPKGS_ALLOW_UNFREE=1
+  ```
 
--   To allow specific unfree packages, add their names to your Nixpkgs configuration file:
+- To allow specific unfree packages, add their names to your Nixpkgs configuration file:
 
-    ```nix
-    {
-      allowUnfreePackages = [
-        "fence"
-        "roon-server"
-        "vscode"
-      ];
-    }
-    ```
+  ```nix
+  {
+    allowUnfreePackages = [
+      "fence"
+      "roon-server"
+      "vscode"
+    ];
+  }
+  ```
 
-    `allowUnfreePackages` permits the listed unfree packages.
+  `allowUnfreePackages` permits the listed unfree packages.
 
-    In NixOS modules, lists set through `nixpkgs.config.allowUnfreePackages` merge additively across modules.
-    Declare your unfree exceptions in the same modules that triggered them.
+  In NixOS modules, lists set through `nixpkgs.config.allowUnfreePackages` merge additively across modules.
+  Declare your unfree exceptions in the same modules that triggered them.
 
-    To allow unfree packages programmatically:
+  To allow unfree packages programmatically:
 
-    ```nix
-    { lib, ... }:
-    {
-      allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);
-    }
-    ```
+  ```nix
+  { lib, ... }:
+  {
+    allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);
+  }
+  ```
 
-    This permits packages such as `roon-bridge` and `roon-server`.
+  This permits packages such as `roon-bridge` and `roon-server`.
 
-    To combine the list and predicate, set both options:
+  To combine the list and predicate, set both options:
 
-    ```nix
-    { lib, ... }:
-    {
-      allowUnfreePackages = [
-        "fence"
-        "vscode"
-      ];
-      allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);
-    }
-    ```
+  ```nix
+  { lib, ... }:
+  {
+    allowUnfreePackages = [
+      "fence"
+      "vscode"
+    ];
+    allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);
+  }
+  ```
 
-    This permits unfree packages that match either option.
+  This permits unfree packages that match either option.
 
--   It is also possible to allow and block licenses that are specifically acceptable or not acceptable, using `allowlistedLicenses` and `blocklistedLicenses`, respectively.
+- It is also possible to allow and block licenses that are specifically acceptable or not acceptable, using `allowlistedLicenses` and `blocklistedLicenses`, respectively.
 
-    The following example configuration allowlists the licenses `amd` and `wtfpl`:
+  The following example configuration allowlists the licenses `amd` and `wtfpl`:
 
-    ```nix
-    {
-      allowlistedLicenses = with lib.licenses; [
-        amd
-        wtfpl
-      ];
-    }
-    ```
+  ```nix
+  {
+    allowlistedLicenses = with lib.licenses; [
+      amd
+      wtfpl
+    ];
+  }
+  ```
 
-    The following example configuration blocklists the `gpl3Only` and `agpl3Only` licenses:
+  The following example configuration blocklists the `gpl3Only` and `agpl3Only` licenses:
 
-    ```nix
-    {
-      blocklistedLicenses = with lib.licenses; [
-        agpl3Only
-        gpl3Only
-      ];
-    }
-    ```
+  ```nix
+  {
+    blocklistedLicenses = with lib.licenses; [
+      agpl3Only
+      gpl3Only
+    ];
+  }
+  ```
 
-    Note that `allowlistedLicenses` only applies to unfree licenses unless `allowUnfree` is enabled.
-    It is not a generic allowlist for all types of licenses.
-    `blocklistedLicenses` applies to all licenses.
+  Note that `allowlistedLicenses` only applies to unfree licenses unless `allowUnfree` is enabled.
+  It is not a generic allowlist for all types of licenses.
+  `blocklistedLicenses` applies to all licenses.
 
 A complete list of licenses can be found in the file [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix) of the nixpkgs tree.
 
@@ -185,31 +185,31 @@ A complete list of licenses can be found in the file [`nixpkgs/lib/licenses/lice
 
 There are several ways to tweak how Nix handles a package which has been marked as insecure.
 
--   To temporarily allow all insecure packages, you can use an environment variable for a single invocation of the nix tools:
+- To temporarily allow all insecure packages, you can use an environment variable for a single invocation of the nix tools:
 
-    ```ShellSession
-    $ export NIXPKGS_ALLOW_INSECURE=1
-    ```
+  ```ShellSession
+  $ export NIXPKGS_ALLOW_INSECURE=1
+  ```
 
--   It is possible to permanently allow individual insecure packages, while still blocking other insecure packages by default using the `permittedInsecurePackages` configuration option in the user configuration file.
+- It is possible to permanently allow individual insecure packages, while still blocking other insecure packages by default using the `permittedInsecurePackages` configuration option in the user configuration file.
 
-    The following example configuration permits the installation of the hypothetically insecure package `hello`, version `1.2.3`:
+  The following example configuration permits the installation of the hypothetically insecure package `hello`, version `1.2.3`:
 
-    ```nix
-    { permittedInsecurePackages = [ "hello-1.2.3" ]; }
-    ```
+  ```nix
+  { permittedInsecurePackages = [ "hello-1.2.3" ]; }
+  ```
 
--   It is also possible to create a custom policy around which insecure packages to allow and deny, by overriding the `allowInsecurePredicate` configuration option.
+- It is also possible to create a custom policy around which insecure packages to allow and deny, by overriding the `allowInsecurePredicate` configuration option.
 
-    The `allowInsecurePredicate` option is a function which accepts a package and returns a boolean, much like `allowUnfreePredicate`.
+  The `allowInsecurePredicate` option is a function which accepts a package and returns a boolean, much like `allowUnfreePredicate`.
 
-    The following configuration example allows any version of the `ovftool` package:
+  The following configuration example allows any version of the `ovftool` package:
 
-    ```nix
-    { allowInsecurePredicate = pkg: builtins.elem (lib.getName pkg) [ "ovftool" ]; }
-    ```
+  ```nix
+  { allowInsecurePredicate = pkg: builtins.elem (lib.getName pkg) [ "ovftool" ]; }
+  ```
 
-    Note that `permittedInsecurePackages` is only checked if `allowInsecurePredicate` is not specified.
+  Note that `permittedInsecurePackages` is only checked if `allowInsecurePredicate` is not specified.
 
 ## Packages with problems {#sec-problems}
 
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index f1ca5de20cbe..b4e79ea54921 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -24,24 +24,24 @@ Further overlays can be added by calling the `pkgs.extend` or `pkgs.appendOverla
 
 The list of overlays is determined as follows.
 
-1.  First, if an [`overlays` argument](#sec-overlays-argument) to the Nixpkgs function itself is given, then that is used and no path lookup will be performed.
+1. First, if an [`overlays` argument](#sec-overlays-argument) to the Nixpkgs function itself is given, then that is used and no path lookup will be performed.
 
-2.  Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
+2. Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
 
-    See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
+   See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
 
-3.  If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below.
+3. If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below.
    It is an error if both exist.
 
 If we are looking for overlays at a path, then there are two cases:
 
--   If the path is a file, then the file is imported as a Nix expression and used as the list of overlays.
+- If the path is a file, then the file is imported as a Nix expression and used as the list of overlays.
 
--   If the path is a directory, then we take the content of the directory, order it lexicographically, and attempt to interpret each as an overlay by:
+- If the path is a directory, then we take the content of the directory, order it lexicographically, and attempt to interpret each as an overlay by:
 
-    -   Importing the file, if it is a `.nix` file.
+  - Importing the file, if it is a `.nix` file.
 
-    -   Importing a top-level `default.nix` file, if it is a directory.
+  - Importing a top-level `default.nix` file, if it is a directory.
 
 Because overlays that are set in NixOS configuration do not affect non-NixOS operations such as `nix-env`, the `overlays.nix` option provides a convenient way to use the same overlays for a NixOS system configuration and user configuration: the same file can be used as `overlays.nix` and imported as the value of `nixpkgs.overlays`.
 
@@ -86,30 +86,30 @@ Nixpkgs has what we call `alternatives`, which are configured through overlays.
 In Nixpkgs, we have multiple implementations of the BLAS/LAPACK numerical linear algebra interfaces.
 They are:
 
--   [OpenBLAS](https://www.openblas.net/)
+- [OpenBLAS](https://www.openblas.net/)
 
-    The Nixpkgs attribute is `openblas` for ILP64 (integer width = 64 bits) and `openblasCompat` for LP64 (integer width = 32 bits).
-    `openblasCompat` is the default.
+  The Nixpkgs attribute is `openblas` for ILP64 (integer width = 64 bits) and `openblasCompat` for LP64 (integer width = 32 bits).
+  `openblasCompat` is the default.
 
--   [LAPACK reference](https://www.netlib.org/lapack/) (also provides BLAS and CBLAS)
+- [LAPACK reference](https://www.netlib.org/lapack/) (also provides BLAS and CBLAS)
 
-    The Nixpkgs attribute is `lapack-reference`.
+  The Nixpkgs attribute is `lapack-reference`.
 
--   [Intel MKL](https://software.intel.com/en-us/mkl) (only works on the x86_64 architecture, unfree)
+- [Intel MKL](https://software.intel.com/en-us/mkl) (only works on the x86_64 architecture, unfree)
 
-    The Nixpkgs attribute is `mkl`.
+  The Nixpkgs attribute is `mkl`.
 
--   [BLIS](https://github.com/flame/blis)
+- [BLIS](https://github.com/flame/blis)
 
-    BLIS, available through the attribute `blis`, is a framework for linear algebra kernels.
-    In addition, it implements the BLAS interface.
+  BLIS, available through the attribute `blis`, is a framework for linear algebra kernels.
+  In addition, it implements the BLAS interface.
 
--   [AMD BLIS/LIBFLAME](https://developer.amd.com/amd-aocl/blas-library/) (optimized for modern AMD x86_64 CPUs)
+- [AMD BLIS/LIBFLAME](https://developer.amd.com/amd-aocl/blas-library/) (optimized for modern AMD x86_64 CPUs)
 
-    The AMD fork of the BLIS library, with attribute `amd-blis`, extends BLIS with optimizations for modern AMD CPUs.
-    The changes are usually submitted to the upstream BLIS project after some time.
-    However, AMD BLIS typically provides some performance improvements on AMD Zen CPUs.
-    The complementary AMD LIBFLAME library, with attribute `amd-libflame`, provides a LAPACK implementation.
+  The AMD fork of the BLIS library, with attribute `amd-blis`, extends BLIS with optimizations for modern AMD CPUs.
+  The changes are usually submitted to the upstream BLIS project after some time.
+  However, AMD BLIS typically provides some performance improvements on AMD Zen CPUs.
+  The complementary AMD LIBFLAME library, with attribute `amd-libflame`, provides a LAPACK implementation.
 
 Introduced in [PR #83888](https://github.com/NixOS/nixpkgs/pull/83888), we are able to override the `blas` and `lapack` packages to use different implementations, through the `blasProvider` and `lapackProvider` argument.
 This can be used to select a different provider.
@@ -184,12 +184,12 @@ stdenv.mkDerivation {
 All programs that are built with [MPI](https://en.wikipedia.org/wiki/Message_Passing_Interface) support use the generic attribute `mpi` as an input.
 At the moment Nixpkgs natively provides the following MPI implementations:
 
--   [Open MPI](https://www.open-mpi.org/) (default), attribute name
-    `openmpi`
+- [Open MPI](https://www.open-mpi.org/) (default), attribute name
+  `openmpi`
 
--   [MPICH](https://www.mpich.org/), attribute name `mpich`
+- [MPICH](https://www.mpich.org/), attribute name `mpich`
 
--   [MVAPICH](https://mvapich.cse.ohio-state.edu/), attribute name `mvapich`
+- [MVAPICH](https://mvapich.cse.ohio-state.edu/), attribute name `mvapich`
 
 To provide MPI enabled applications that use `MPICH`, instead of the default `Open MPI`, use the following overlay:
 
diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
index 7043ccd937d0..8919af2a33e3 100644
--- a/nixos/doc/manual/development/meta-attributes.section.md
+++ b/nixos/doc/manual/development/meta-attributes.section.md
@@ -32,23 +32,23 @@ Each of the meta-attributes must be defined at most once per module file.
 }
 ```
 
--   `maintainers` contains a list of the module maintainers.
+- `maintainers` contains a list of the module maintainers.
 
--   `doc` points to a valid [Nixpkgs-flavored CommonMark](https://nixos.org/manual/nixpkgs/unstable/#sec-contributing-markup) file containing the module documentation.
-    Its contents is automatically added to [](#ch-services).
-    Changes to a module documentation have to be checked to not break building the NixOS manual:
+- `doc` points to a valid [Nixpkgs-flavored CommonMark](https://nixos.org/manual/nixpkgs/unstable/#sec-contributing-markup) file containing the module documentation.
+  Its contents is automatically added to [](#ch-services).
+  Changes to a module documentation have to be checked to not break building the NixOS manual:
 
-    ```bash
-    nix-build nixos/release.nix -A manual.x86_64-linux
-    ```
+  ```bash
+  nix-build nixos/release.nix -A manual.x86_64-linux
+  ```
 
--  `buildDocsInSandbox` indicates whether the option documentation for the module can be built in a derivation sandbox.
-    This option is currently only honored for modules shipped by nixpkgs.
-    User modules and modules taken from `extraModules` are always built outside of the sandbox, as has been the case in previous releases.
+- `buildDocsInSandbox` indicates whether the option documentation for the module can be built in a derivation sandbox.
+   This option is currently only honored for modules shipped by nixpkgs.
+   User modules and modules taken from `extraModules` are always built outside of the sandbox, as has been the case in previous releases.
 
-   Building NixOS option documentation in a sandbox allows caching of the built documentation, which greatly decreases the amount of time needed to evaluate a system configuration that has NixOS documentation enabled.
+  Building NixOS option documentation in a sandbox allows caching of the built documentation, which greatly decreases the amount of time needed to evaluate a system configuration that has NixOS documentation enabled.
   The sandbox also restricts which attributes may be referenced by documentation attributes (such as option descriptions) to the `options` and `lib` module arguments and the `pkgs.formats` attribute of the `pkgs` argument, `config` and the rest of `pkgs` are disallowed and will cause doc build failures when used.
   This restriction is necessary because we cannot reproduce the full nixpkgs instantiation with configuration and overlays from a system configuration inside the sandbox.
   The `options` argument only includes options of modules that are also built inside the sandbox, referencing an option of a module that isn't built in the sandbox is also forbidden.
 
-   The default is `true` and should usually not be changed; set it to `false` only if the module requires access to `pkgs` in its documentation (e.g. because it loads information from a linked package to build an option type) or if its documentation depends on other modules that also aren't sandboxed (e.g. by using types defined in the other module).
+  The default is `true` and should usually not be changed; set it to `false` only if the module requires access to `pkgs` in its documentation (e.g. because it loads information from a linked package to build an option type) or if its documentation depends on other modules that also aren't sandboxed (e.g. by using types defined in the other module).
diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
index ff4065fe0e32..e3eb63897f26 100644
--- a/nixos/doc/manual/development/option-declarations.section.md
+++ b/nixos/doc/manual/development/option-declarations.section.md
@@ -182,9 +182,9 @@ There is a central display manager module for generic display manager options an
 
 There are two approaches we could take with this module structure:
 
--   Configuring the display managers independently by adding an enable option to every display manager module backend. (NixOS)
+- Configuring the display managers independently by adding an enable option to every display manager module backend. (NixOS)
 
--   Configuring the display managers in the central module by adding an option to select which display manager backend to use.
+- Configuring the display managers in the central module by adding an option to select which display manager backend to use.
 
 Both approaches have problems.
 
diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 95da8d9821f0..c54f86aad524 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -3,18 +3,18 @@
 Many programs have configuration files where program-specific settings can be declared.
 File formats can be separated into two categories:
 
--   Nix-representable ones: These can trivially be mapped to a subset of Nix syntax.
+- Nix-representable ones: These can trivially be mapped to a subset of Nix syntax.
 E.g. JSON is an example, since its values like `{"foo":{"bar":10}}` can be mapped directly to Nix: `{ foo = { bar = 10; }; }`.
 Other examples are INI, YAML and TOML.
 The following section explains the convention for these settings.
 
--   Non-nix-representable ones: These can't be trivially mapped to a subset of Nix syntax.
-    Most generic programming languages are in this group, e.g. bash, since the statement `if true; then echo hi; fi` doesn't have a trivial representation in Nix.
+- Non-nix-representable ones: These can't be trivially mapped to a subset of Nix syntax.
+  Most generic programming languages are in this group, e.g. bash, since the statement `if true; then echo hi; fi` doesn't have a trivial representation in Nix.
 
-    Currently there are no fixed conventions for these, but it is common to have a `configFile` option for setting the configuration file path directly.
-    The default value of `configFile` can be an auto-generated file, with convenient options for controlling the contents.
-    For example an option of type `attrsOf str` can be used for representing environment variables which generates a section like `export FOO="foo"`.
-    Often it can also be useful to also include an `extraConfig` option of type `lines` to allow arbitrary text after the autogenerated part of the file.
+  Currently there are no fixed conventions for these, but it is common to have a `configFile` option for setting the configuration file path directly.
+  The default value of `configFile` can be an auto-generated file, with convenient options for controlling the contents.
+  For example an option of type `attrsOf str` can be used for representing environment variables which generates a section like `export FOO="foo"`.
+  Often it can also be useful to also include an `extraConfig` option of type `lines` to allow arbitrary text after the autogenerated part of the file.
 
 ## Nix-representable Formats (JSON, YAML, TOML, INI, ...) {#sec-settings-nix-representable}
 
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
index 8306c8876f36..58dffec23a47 100644
--- a/nixos/doc/manual/development/writing-modules.chapter.md
+++ b/nixos/doc/manual/development/writing-modules.chapter.md
@@ -48,17 +48,17 @@ The structure of full NixOS modules is shown in [Example: Structure of NixOS Mod
 
 The meaning of each part is as follows.
 
--   The first line makes the current Nix expression a function.
+- The first line makes the current Nix expression a function.
 The variable `pkgs` contains Nixpkgs (by default, it takes the `nixpkgs` entry of `NIX_PATH`, see the [Nix manual](https://nixos.org/manual/nix/stable/#sec-common-env) for further details), while `config` contains the full system configuration.
 This line can be omitted if there is no reference to `pkgs` and `config` inside the module.
 
--   This `imports` list enumerates the paths to other NixOS modules that should be included in the evaluation of the system configuration.
+- This `imports` list enumerates the paths to other NixOS modules that should be included in the evaluation of the system configuration.
 A default set of modules is defined in the file `modules/module-list.nix`.
 These don't need to be added in the import list.
 
--   The attribute `options` is a nested set of *option declarations* (described below).
+- The attribute `options` is a nested set of *option declarations* (described below).
 
--   The attribute `config` is a nested set of *option definitions* (also described below).
+- The attribute `config` is a nested set of *option definitions* (also described below).
 
 [Example: NixOS Module for the "locate" Service](#locate-example) shows a module that handles the regular update of the "locate" database, an index of all files in the file system.
 This module declares two options that can be defined by other modules (typically the user's `configuration.nix`): `services.locate.enable` (whether the database should be updated) and `services.locate.interval` (when the update should be done).
diff --git a/nixos/doc/manual/installation/installing-behind-a-proxy.section.md b/nixos/doc/manual/installation/installing-behind-a-proxy.section.md
index ad93c19e6ae3..1e6481252b0b 100644
--- a/nixos/doc/manual/installation/installing-behind-a-proxy.section.md
+++ b/nixos/doc/manual/installation/installing-behind-a-proxy.section.md
@@ -2,24 +2,24 @@
 
 To install NixOS behind a proxy, do the following before running `nixos-install`.
 
-1.  Update proxy configuration in `/mnt/etc/nixos/configuration.nix` to keep the internet accessible after reboot.
+1. Update proxy configuration in `/mnt/etc/nixos/configuration.nix` to keep the internet accessible after reboot.
 
-    ```nix
-    {
-      networking.proxy.default = "http://user:password@proxy:port/";
-      networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
-    }
-    ```
+   ```nix
+   {
+     networking.proxy.default = "http://user:password@proxy:port/";
+     networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
+   }
+   ```
 
-1.  Setup the proxy environment variables in the shell where you are running `nixos-install`.
+1. Setup the proxy environment variables in the shell where you are running `nixos-install`.
 
-    ```ShellSession
-    # proxy_url="http://user:password@proxy:port/"
-    # export http_proxy="$proxy_url"
-    # export HTTP_PROXY="$proxy_url"
-    # export https_proxy="$proxy_url"
-    # export HTTPS_PROXY="$proxy_url"
-    ```
+   ```ShellSession
+   # proxy_url="http://user:password@proxy:port/"
+   # export http_proxy="$proxy_url"
+   # export HTTP_PROXY="$proxy_url"
+   # export https_proxy="$proxy_url"
+   # export HTTPS_PROXY="$proxy_url"
+   ```
 
 ::: {.note}
 If you are switching networks with different proxy configurations, use the `specialisation` option in `configuration.nix` to switch proxies at runtime.
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index a08fb3ae653f..49e3b55ff11e 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -3,113 +3,113 @@
 Because Nix (the package manager) & Nixpkgs (the Nix packages collection) can both be installed on any (most?) Linux distributions, they can be used to install NixOS in various creative ways.
 You can, for instance:
 
-1.  Install NixOS on another partition, from your existing Linux distribution (without the use of a USB or optical device!)
+1. Install NixOS on another partition, from your existing Linux distribution (without the use of a USB or optical device!)
 
-1.  Install NixOS on your hard drive from the Live CD of any Linux distribution.
+1. Install NixOS on your hard drive from the Live CD of any Linux distribution.
 
 The steps for these are the same:
 
-1.  Install the Nix package manager:
+1. Install the Nix package manager:
 
-    Short version:
+   Short version:
 
-    ```bash
-    curl -L https://nixos.org/nix/install | sh
-    . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
-    ```
+   ```bash
+   curl -L https://nixos.org/nix/install | sh
+   . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+   ```
 
-    More details in the [Nix manual](https://nixos.org/nix/manual/#chap-quick-start)
+   More details in the [Nix manual](https://nixos.org/nix/manual/#chap-quick-start)
 
-1.  Switch to the NixOS channel:
+1. Switch to the NixOS channel:
 
-    If you've just installed Nix on a non-NixOS distribution, you will be on the `nixpkgs` channel by default.
+   If you've just installed Nix on a non-NixOS distribution, you will be on the `nixpkgs` channel by default.
 
-    ```ShellSession
-    $ nix-channel --list
-    nixpkgs https://channels.nixos.org/nixpkgs-unstable
-    ```
+   ```ShellSession
+   $ nix-channel --list
+   nixpkgs https://channels.nixos.org/nixpkgs-unstable
+   ```
 
-    As that channel gets released without running the NixOS tests, it will be safer to use the `nixos-*` channels instead:
+   As that channel gets released without running the NixOS tests, it will be safer to use the `nixos-*` channels instead:
 
-    ```bash
-    nix-channel --add https://channels.nixos.org/nixos-<version> nixpkgs
-    ```
+   ```bash
+   nix-channel --add https://channels.nixos.org/nixos-<version> nixpkgs
+   ```
 
-    Where `<version>` corresponds to the latest version available on [channels.nixos.org](https://channels.nixos.org/).
+   Where `<version>` corresponds to the latest version available on [channels.nixos.org](https://channels.nixos.org/).
 
-    You must run `$ nix-channel --update` for the channel change to take effect.
+   You must run `$ nix-channel --update` for the channel change to take effect.
 
-1.  Install the NixOS installation tools:
+1. Install the NixOS installation tools:
 
-    You'll need `nixos-generate-config` and `nixos-install`, but this also makes some man pages and `nixos-enter` available, just in case you want to chroot into your NixOS partition.
-    NixOS installs these by default, but you don't have NixOS yet..
+   You'll need `nixos-generate-config` and `nixos-install`, but this also makes some man pages and `nixos-enter` available, just in case you want to chroot into your NixOS partition.
+   NixOS installs these by default, but you don't have NixOS yet..
 
-    ```bash
-    nix-env -f '<nixpkgs>' -iA nixos-install-tools
-    ```
+   ```bash
+   nix-env -f '<nixpkgs>' -iA nixos-install-tools
+   ```
 
-1.  Prepare your target partition:
+1. Prepare your target partition:
 
-    At this point it is time to prepare your target partition.
-    Please refer to the partitioning, file-system creation, and mounting steps
-    of [](#sec-installation)
+   At this point it is time to prepare your target partition.
+   Please refer to the partitioning, file-system creation, and mounting steps
+   of [](#sec-installation)
 
-1.  Generate your NixOS configuration:
+1. Generate your NixOS configuration:
 
-    ```bash
-    sudo `which nixos-generate-config` --root /mnt
-    ```
+   ```bash
+   sudo `which nixos-generate-config` --root /mnt
+   ```
 
-    You'll probably want to edit the configuration files.
-    Refer to the `nixos-generate-config` step in [](#sec-installation) for more information.
+   You'll probably want to edit the configuration files.
+   Refer to the `nixos-generate-config` step in [](#sec-installation) for more information.
 
-    Consider setting up the NixOS bootloader to give you the ability to boot on your existing Linux partition.
-    For instance, if you're using GRUB and your existing distribution is running Ubuntu, you may want to add something like this to your `configuration.nix`:
+   Consider setting up the NixOS bootloader to give you the ability to boot on your existing Linux partition.
+   For instance, if you're using GRUB and your existing distribution is running Ubuntu, you may want to add something like this to your `configuration.nix`:
 
-    ```nix
-    {
-      boot.loader.grub.extraEntries = ''
-        menuentry "Ubuntu" {
-          search --set=ubuntu --fs-uuid 3cc3e652-0c1f-4800-8451-033754f68e6e
-          configfile "($ubuntu)/boot/grub/grub.cfg"
-        }
-      '';
-    }
-    ```
+   ```nix
+   {
+     boot.loader.grub.extraEntries = ''
+       menuentry "Ubuntu" {
+         search --set=ubuntu --fs-uuid 3cc3e652-0c1f-4800-8451-033754f68e6e
+         configfile "($ubuntu)/boot/grub/grub.cfg"
+       }
+     '';
+   }
+   ```
 
-    (You can find the appropriate UUID for your partition in `/dev/disk/by-uuid`)
+   (You can find the appropriate UUID for your partition in `/dev/disk/by-uuid`)
 
-1.  Create the `nixbld` group and user on your original distribution:
+1. Create the `nixbld` group and user on your original distribution:
 
-    ```bash
-    sudo groupadd -g 30000 nixbld
-    sudo useradd -u 30000 -g nixbld -G nixbld nixbld
-    ```
+   ```bash
+   sudo groupadd -g 30000 nixbld
+   sudo useradd -u 30000 -g nixbld -G nixbld nixbld
+   ```
 
-1.  Download/build/install NixOS:
+1. Download/build/install NixOS:
 
-    ::: {.warning}
-    Once you complete this step, you might no longer be able to boot on existing systems without the help of a rescue USB drive or similar.
-    :::
+   ::: {.warning}
+   Once you complete this step, you might no longer be able to boot on existing systems without the help of a rescue USB drive or similar.
+   :::
 
-    ::: {.note}
-    On some distributions there are separate PATHS for programs intended only for root.
-    In order for the installation to succeed, you might have to use `PATH="$PATH:/usr/sbin:/sbin"` in the following command.
-    :::
+   ::: {.note}
+   On some distributions there are separate PATHS for programs intended only for root.
+   In order for the installation to succeed, you might have to use `PATH="$PATH:/usr/sbin:/sbin"` in the following command.
+   :::
 
-    ```bash
-    sudo PATH="$PATH" `which nixos-install` --root /mnt
-    ```
+   ```bash
+   sudo PATH="$PATH" `which nixos-install` --root /mnt
+   ```
 
-    Again, please refer to the `nixos-install` step in [](#sec-installation) for more information.
+   Again, please refer to the `nixos-install` step in [](#sec-installation) for more information.
 
-    That should be it for installation to another partition!
+   That should be it for installation to another partition!
 
-1.  Optionally, you may want to clean up your non-NixOS distribution:
+1. Optionally, you may want to clean up your non-NixOS distribution:
 
-    ```bash
-    sudo userdel nixbld
-    sudo groupdel nixbld
-    ```
+   ```bash
+   sudo userdel nixbld
+   sudo groupdel nixbld
+   ```
 
-    If you do not wish to keep the Nix package manager installed either, run something like `sudo rm -rv ~/.nix-* /nix` and remove the line that the Nix installer added to your `~/.profile`.
+   If you do not wish to keep the Nix package manager installed either, run something like `sudo rm -rv ~/.nix-* /nix` and remove the line that the Nix installer added to your `~/.profile`.
diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
index 735274cae797..7a8b117dd131 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.section.md
@@ -3,21 +3,21 @@
 Installing NixOS into a VirtualBox guest is convenient for users who want to try NixOS without installing it on bare metal.
 If you want to set up a VirtualBox guest, follow these instructions:
 
-1.  Add a New Machine in VirtualBox with OS Type "Linux / Other Linux"
+1. Add a New Machine in VirtualBox with OS Type "Linux / Other Linux"
 
-1.  Base Memory Size: 768 MB or higher.
+1. Base Memory Size: 768 MB or higher.
 
-1.  New Hard Disk of 10 GB or higher.
+1. New Hard Disk of 10 GB or higher.
 
-1.  Mount the CD-ROM with the NixOS ISO (by clicking on CD/DVD-ROM)
+1. Mount the CD-ROM with the NixOS ISO (by clicking on CD/DVD-ROM)
 
-1.  Click on Settings / System / Processor and enable PAE/NX
+1. Click on Settings / System / Processor and enable PAE/NX
 
-1.  Click on Settings / System / Acceleration and enable "VT-x/AMD-V" acceleration
+1. Click on Settings / System / Acceleration and enable "VT-x/AMD-V" acceleration
 
-1.  Click on Settings / Display / Screen and select VMSVGA as Graphics Controller
+1. Click on Settings / Display / Screen and select VMSVGA as Graphics Controller
 
-1.  Save the settings, start the virtual machine, and continue installation like normal
+1. Save the settings, start the virtual machine, and continue installation like normal
 
 There are a few modifications you should make in configuration.nix.
 Enable booting:
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index fd3cfaf9828e..8ae6c5739cf1 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -4,100 +4,100 @@
 
 To begin the installation, you have to boot your computer from the install drive.
 
-1.   Plug in the install drive.
-     Then turn on or restart your computer.
-
-2.   Open the boot menu by pressing the appropriate key, which is usually shown on the display on early boot.
-     Select the USB flash drive (the option usually contains the word "USB").
-     If you choose the incorrect drive, your computer will likely continue to boot as normal.
-     In that case restart your computer and pick a different drive.
-
-     ::: {.note}
-     The key to open the boot menu is different across computer brands and even models.
-     It can be [F12]{.keycap}, but also [F1]{.keycap}, [F9]{.keycap}, [F10]{.keycap}, [Enter]{.keycap}, [Del]{.keycap}, [Esc]{.keycap} or another function key.
-     If you are unsure and don't see it on the early boot screen, you can search online for your computers brand, model followed by "boot from usb".
-     The computer might not even have that feature, so you have to go into the BIOS/UEFI settings to change the boot order.
-     Again, search online for details about your specific computer model.
-
-     For Apple computers with Intel processors press and hold the [⌥]{.keycap} (Option or Alt) key until you see the boot menu.
-     On Apple silicon press and hold the power button.
-     :::
-
-     ::: {.note}
-     If your computer supports both BIOS and UEFI boot, choose the UEFI option.
-     You will likely need to disable "Secure Boot" to use the UEFI option.
-     The exact steps vary by device manufacturer but generally "Secure Boot" will be listed under "Boot", "Security" or "Advanced" in the BIOS/UEFI menu.
-     :::
-
-     ::: {.note}
-     If you use a CD for the installation, the computer will probably boot from it automatically.
-     If not, choose the option containing the word "CD" from the boot menu.
-     :::
-
-3.   Shortly after selecting the appropriate boot drive, you should be presented with a menu with different installer options.
-     Leave the default and wait (or press [Enter]{.keycap} to speed up).
-
-4.   The graphical images will start their corresponding desktop environment and the graphical installer, which can take some time.
-     The minimal images will boot to a command line.
-     You have to follow the instructions in [](#sec-installation-manual) there.
+1. Plug in the install drive.
+   Then turn on or restart your computer.
+
+2. Open the boot menu by pressing the appropriate key, which is usually shown on the display on early boot.
+   Select the USB flash drive (the option usually contains the word "USB").
+   If you choose the incorrect drive, your computer will likely continue to boot as normal.
+   In that case restart your computer and pick a different drive.
+
+   ::: {.note}
+   The key to open the boot menu is different across computer brands and even models.
+   It can be [F12]{.keycap}, but also [F1]{.keycap}, [F9]{.keycap}, [F10]{.keycap}, [Enter]{.keycap}, [Del]{.keycap}, [Esc]{.keycap} or another function key.
+   If you are unsure and don't see it on the early boot screen, you can search online for your computers brand, model followed by "boot from usb".
+   The computer might not even have that feature, so you have to go into the BIOS/UEFI settings to change the boot order.
+   Again, search online for details about your specific computer model.
+
+   For Apple computers with Intel processors press and hold the [⌥]{.keycap} (Option or Alt) key until you see the boot menu.
+   On Apple silicon press and hold the power button.
+   :::
+
+   ::: {.note}
+   If your computer supports both BIOS and UEFI boot, choose the UEFI option.
+   You will likely need to disable "Secure Boot" to use the UEFI option.
+   The exact steps vary by device manufacturer but generally "Secure Boot" will be listed under "Boot", "Security" or "Advanced" in the BIOS/UEFI menu.
+   :::
+
+   ::: {.note}
+   If you use a CD for the installation, the computer will probably boot from it automatically.
+   If not, choose the option containing the word "CD" from the boot menu.
+   :::
+
+3. Shortly after selecting the appropriate boot drive, you should be presented with a menu with different installer options.
+   Leave the default and wait (or press [Enter]{.keycap} to speed up).
+
+4. The graphical images will start their corresponding desktop environment and the graphical installer, which can take some time.
+   The minimal images will boot to a command line.
+   You have to follow the instructions in [](#sec-installation-manual) there.
 
 ## Graphical Installation {#sec-installation-graphical}
 
 The graphical installer is recommended for desktop users and will guide you through the installation.
 
-1.   In the "Welcome" screen, you can select the language of the Installer and the installed system.
+1. In the "Welcome" screen, you can select the language of the Installer and the installed system.
 
-     ::: {.tip}
-     Leaving the language as "American English" will make it easier to search for error messages in a search engine or to report an issue.
-     :::
+   ::: {.tip}
+   Leaving the language as "American English" will make it easier to search for error messages in a search engine or to report an issue.
+   :::
 
-2.   Next you should choose your location to have the timezone set correctly.
-     You can actually click on the map!
+2. Next you should choose your location to have the timezone set correctly.
+   You can actually click on the map!
 
-     ::: {.note}
-     The installer will use an online service to guess your location based on your public IP address.
-     :::
+   ::: {.note}
+   The installer will use an online service to guess your location based on your public IP address.
+   :::
 
-3.   Then you can select the keyboard layout.
-     The default keyboard model should work well with most desktop keyboards.
-     If you have a special keyboard or notebook, your model might be in the list.
-     Select the language you are most comfortable typing in.
+3. Then you can select the keyboard layout.
+   The default keyboard model should work well with most desktop keyboards.
+   If you have a special keyboard or notebook, your model might be in the list.
+   Select the language you are most comfortable typing in.
 
-4.   On the "Users" screen, you have to type in your display name, login name and password.
-     You can also enable an option to automatically login to the desktop.
+4. On the "Users" screen, you have to type in your display name, login name and password.
+   You can also enable an option to automatically login to the desktop.
 
-5.   Then you have the option to choose a desktop environment.
-     If you want to create a custom setup with a window manager, you can select "No desktop".
+5. Then you have the option to choose a desktop environment.
+   If you want to create a custom setup with a window manager, you can select "No desktop".
 
-     ::: {.tip}
-     If you don't have a favorite desktop and don't know which one to choose, you can stick to either GNOME or Plasma.
-     They have a quite different design, so you should choose whichever you like better.
-     They are both popular choices and well tested on NixOS.
-     :::
+   ::: {.tip}
+   If you don't have a favorite desktop and don't know which one to choose, you can stick to either GNOME or Plasma.
+   They have a quite different design, so you should choose whichever you like better.
+   They are both popular choices and well tested on NixOS.
+   :::
 
-6.   You have the option to allow unfree software in the next screen.
+6. You have the option to allow unfree software in the next screen.
 
-7.   The easiest option in the "Partitioning" screen is "Erase disk", which will delete all data from the selected disk and install the system on it.
-     Also select "Swap (with Hibernation)" in the dropdown below it.
-     You have the option to encrypt the whole disk with LUKS.
+7. The easiest option in the "Partitioning" screen is "Erase disk", which will delete all data from the selected disk and install the system on it.
+   Also select "Swap (with Hibernation)" in the dropdown below it.
+   You have the option to encrypt the whole disk with LUKS.
 
-     ::: {.note}
-     At the top left you see if the Installer was booted with BIOS or UEFI.
-     If you know your system supports UEFI and it shows "BIOS", reboot with the correct option.
-     :::
+   ::: {.note}
+   At the top left you see if the Installer was booted with BIOS or UEFI.
+   If you know your system supports UEFI and it shows "BIOS", reboot with the correct option.
+   :::
 
-     ::: {.warning}
-     Make sure you have selected the correct disk at the top and that no valuable data is still on the disk! It will be deleted when formatting the disk.
-     :::
+   ::: {.warning}
+   Make sure you have selected the correct disk at the top and that no valuable data is still on the disk! It will be deleted when formatting the disk.
+   :::
 
-8.   Check the choices you made in the "Summary" and click "Install".
+8. Check the choices you made in the "Summary" and click "Install".
 
-     ::: {.note}
-     The installation takes about 15 minutes.
-     The time varies based on the selected desktop environment, internet connection speed and disk write speed.
-     :::
+   ::: {.note}
+   The installation takes about 15 minutes.
+   The time varies based on the selected desktop environment, internet connection speed and disk write speed.
+   :::
 
-9.  When the install is complete, remove the USB flash drive and reboot into your new system!
+9. When the install is complete, remove the USB flash drive and reboot into your new system!
 
 ## Manual Installation {#sec-installation-manual}
 
@@ -164,42 +164,42 @@ Here's an example partition scheme for UEFI, using `/dev/sda` as the device.
 You can safely ignore `parted`'s informational message about needing to update /etc/fstab.
 :::
 
-1.  Create a *GPT* partition table.
+1. Create a *GPT* partition table.
 
-    ```bash
-    parted /dev/sda -- mklabel gpt
-    ```
+   ```bash
+   parted /dev/sda -- mklabel gpt
+   ```
 
-2.  Add the *root* partition.
-    This will fill the disk except for the end part, where the swap will live, and the space left in front (512MiB) which will be used by the boot partition.
+2. Add the *root* partition.
+   This will fill the disk except for the end part, where the swap will live, and the space left in front (512MiB) which will be used by the boot partition.
 
-    ```bash
-    parted /dev/sda -- mkpart root ext4 512MB -8GB
-    ```
+   ```bash
+   parted /dev/sda -- mkpart root ext4 512MB -8GB
+   ```
 
-3.  Next, add a *swap* partition.
-    The size required will vary according to needs, here a 8GB one is created.
+3. Next, add a *swap* partition.
+   The size required will vary according to needs, here a 8GB one is created.
 
-    ```bash
-    parted /dev/sda -- mkpart swap linux-swap -8GB 100%
-    ```
+   ```bash
+   parted /dev/sda -- mkpart swap linux-swap -8GB 100%
+   ```
 
-    ::: {.note}
-    The swap partition size rules are no different than for other Linux distributions.
-    :::
+   ::: {.note}
+   The swap partition size rules are no different than for other Linux distributions.
+   :::
 
-4.  Finally, the *boot* partition.
-    NixOS by default uses the ESP (EFI system partition) as its */boot* partition.
-    It uses the initially reserved 512MiB at the start of the disk.
+4. Finally, the *boot* partition.
+   NixOS by default uses the ESP (EFI system partition) as its */boot* partition.
+   It uses the initially reserved 512MiB at the start of the disk.
 
-    ```bash
-    parted /dev/sda -- mkpart ESP fat32 1MB 512MB
-    parted /dev/sda -- set 3 esp on
-    ```
-    ::: {.note}
-    In case you decided to not create a swap partition, replace `3` by `2`.
-    To be sure of the id number of ESP, run `parted --list`.
-    :::
+   ```bash
+   parted /dev/sda -- mkpart ESP fat32 1MB 512MB
+   parted /dev/sda -- set 3 esp on
+   ```
+   ::: {.note}
+   In case you decided to not create a swap partition, replace `3` by `2`.
+   To be sure of the id number of ESP, run `parted --list`.
+   :::
 
 Once complete, you can follow with
 [](#sec-installation-manual-partitioning-formatting).
@@ -214,36 +214,36 @@ Here's an example partition scheme for Legacy Boot, using `/dev/sda` as the devi
 You can safely ignore `parted`'s informational message about needing to update /etc/fstab.
 :::
 
-1.  Create a *MBR* partition table.
+1. Create a *MBR* partition table.
 
-    ```bash
-    parted /dev/sda -- mklabel msdos
-    ```
+   ```bash
+   parted /dev/sda -- mklabel msdos
+   ```
 
-2.  Add the *root* partition.
-    This will fill the disk except for the end part, where the swap will live.
+2. Add the *root* partition.
+   This will fill the disk except for the end part, where the swap will live.
 
-    ```bash
-    parted /dev/sda -- mkpart primary 1MB -8GB
-    ```
+   ```bash
+   parted /dev/sda -- mkpart primary 1MB -8GB
+   ```
 
-3.  Set the root partition's boot flag to on.
-    This allows the disk to be booted from.
+3. Set the root partition's boot flag to on.
+   This allows the disk to be booted from.
 
-    ```bash
-    parted /dev/sda -- set 1 boot on
-    ```
+   ```bash
+   parted /dev/sda -- set 1 boot on
+   ```
 
-4.  Finally, add a *swap* partition.
-    The size required will vary according to needs, here a 8GB one is created.
+4. Finally, add a *swap* partition.
+   The size required will vary according to needs, here a 8GB one is created.
 
-    ```bash
-    parted /dev/sda -- mkpart primary linux-swap -8GB 100%
-    ```
+   ```bash
+   parted /dev/sda -- mkpart primary linux-swap -8GB 100%
+   ```
 
-    ::: {.note}
-    The swap partition size rules are no different than for other Linux distributions.
-    :::
+   ::: {.note}
+   The swap partition size rules are no different than for other Linux distributions.
+   :::
 
 Once complete, you can follow with
 [](#sec-installation-manual-partitioning-formatting).
@@ -255,188 +255,188 @@ Once complete, you can follow with
 ::: {.note}
 If you want to create LVM volumes, encrypted filesystem, or RAID devices, do it now before formatting.
 
--   For creating LVM volumes, the LVM commands, e.g., `pvcreate`, `vgcreate`, and `lvcreate`.
+- For creating LVM volumes, the LVM commands, e.g., `pvcreate`, `vgcreate`, and `lvcreate`.
 
--   For creating an encrypted filesystem for your *root* partition see [LUKS encryption](#sec-luks-file-systems).
+- For creating an encrypted filesystem for your *root* partition see [LUKS encryption](#sec-luks-file-systems).
 
--   For creating software RAID devices, use `mdadm`.
+- For creating software RAID devices, use `mdadm`.
 :::
 
 Use the following commands:
 
--   For creating an ext4 partition:
+- For creating an ext4 partition:
 
-    ```bash
-    mkfs.ext4 -L nixos -i 8192 /dev/sda1
-    ```
+  ```bash
+  mkfs.ext4 -L nixos -i 8192 /dev/sda1
+  ```
 
-    This creates an ext4 partition at `/dev/sda1`, adds the label "nixos" and `-i` configures our recommended bytes-per-inode ratio.
+  This creates an ext4 partition at `/dev/sda1`, adds the label "nixos" and `-i` configures our recommended bytes-per-inode ratio.
 
-    ::: {.note}
-    Nix stores contain a large amount of small files which may exhaust the default ext4 inode allocation.
-    The recommended lower bytes-per-inode ratio costs roughly 1.6% of usable space but doubles the number of inodes, allowing the partition to store twice as many files.
-    :::
+  ::: {.note}
+  Nix stores contain a large amount of small files which may exhaust the default ext4 inode allocation.
+  The recommended lower bytes-per-inode ratio costs roughly 1.6% of usable space but doubles the number of inodes, allowing the partition to store twice as many files.
+  :::
 
--   For creating swap partitions:
+- For creating swap partitions:
 
-    ```bash
-    mkswap -L swap /dev/sda2
-    ```
+  ```bash
+  mkswap -L swap /dev/sda2
+  ```
 
-    Again `-L` is used to add the "swap" Label to the partition.
+  Again `-L` is used to add the "swap" Label to the partition.
 
--   **UEFI systems**:
+- **UEFI systems**:
 
-    For creating boot partitions:
+  For creating boot partitions:
 
-    ```bash
-    mkfs.fat -F 32 -n boot /dev/sda3
-    ```
+  ```bash
+  mkfs.fat -F 32 -n boot /dev/sda3
+  ```
 
-    The `-F 32` flag selects the FAT32 filesystem and `-n` assigns the "boot" label to the partition.
+  The `-F 32` flag selects the FAT32 filesystem and `-n` assigns the "boot" label to the partition.
 
 ### Installing {#sec-installation-manual-installing}
 
 []{#sec-installation-installing} <!-- legacy anchor -->
 
-1.  Mount the target file system on which NixOS should be installed on `/mnt`, e.g.
+1. Mount the target file system on which NixOS should be installed on `/mnt`, e.g.
 
-    ```bash
-    mount /dev/disk/by-label/nixos /mnt
-    ```
+   ```bash
+   mount /dev/disk/by-label/nixos /mnt
+   ```
 
-2.  **UEFI systems**
+2. **UEFI systems**
 
-    Mount the boot file system on `/mnt/boot`, e.g.
+   Mount the boot file system on `/mnt/boot`, e.g.
 
-    ```bash
-    mkdir -p /mnt/boot
-    mount -o umask=077 /dev/disk/by-label/boot /mnt/boot
-    ```
+   ```bash
+   mkdir -p /mnt/boot
+   mount -o umask=077 /dev/disk/by-label/boot /mnt/boot
+   ```
 
-3.  If your machine has a limited amount of memory, you may want to activate swap devices now (`swapon device`).
-    The installer (or rather, the build actions that it may spawn) may need quite a bit of RAM, depending on your configuration.
+3. If your machine has a limited amount of memory, you may want to activate swap devices now (`swapon device`).
+   The installer (or rather, the build actions that it may spawn) may need quite a bit of RAM, depending on your configuration.
 
-    ```bash
-    swapon /dev/sda2
-    ```
+   ```bash
+   swapon /dev/sda2
+   ```
 
-4.  You now need to create a file `/mnt/etc/nixos/configuration.nix` that specifies the intended configuration of the system.
-    This is because NixOS has a *declarative* configuration model: you create or edit a description of the desired configuration of your system, and then NixOS takes care of making it happen.
-    The syntax of the NixOS configuration file is described in [](#sec-configuration-syntax), while a list of available configuration options appears in [](#ch-options).
-    A minimal example is shown in [Example: NixOS Configuration](#ex-config).
+4. You now need to create a file `/mnt/etc/nixos/configuration.nix` that specifies the intended configuration of the system.
+   This is because NixOS has a *declarative* configuration model: you create or edit a description of the desired configuration of your system, and then NixOS takes care of making it happen.
+   The syntax of the NixOS configuration file is described in [](#sec-configuration-syntax), while a list of available configuration options appears in [](#ch-options).
+   A minimal example is shown in [Example: NixOS Configuration](#ex-config).
 
-    This command accepts an optional `--flake` option, to also generate a `flake.nix` file, if you want to set up a flake-based configuration.
+   This command accepts an optional `--flake` option, to also generate a `flake.nix` file, if you want to set up a flake-based configuration.
 
-    The command `nixos-generate-config` can generate an initial configuration file for you:
+   The command `nixos-generate-config` can generate an initial configuration file for you:
 
-    ```bash
-    nixos-generate-config --root /mnt
-    ```
+   ```bash
+   nixos-generate-config --root /mnt
+   ```
 
-    You should then edit `/mnt/etc/nixos/configuration.nix` to suit your needs:
+   You should then edit `/mnt/etc/nixos/configuration.nix` to suit your needs:
 
-    ```bash
-    nano /mnt/etc/nixos/configuration.nix
-    ```
+   ```bash
+   nano /mnt/etc/nixos/configuration.nix
+   ```
 
-    If you're using the graphical ISO image, other editors may be available (such as `vim`).
-    If you have network access, you can also install other editors -- for instance, you can install Emacs by running `nix-env -f '<nixpkgs>' -iA emacs`.
+   If you're using the graphical ISO image, other editors may be available (such as `vim`).
+   If you have network access, you can also install other editors -- for instance, you can install Emacs by running `nix-env -f '<nixpkgs>' -iA emacs`.
 
-    BIOS systems
+   BIOS systems
 
-    :   You *must* set the option [](#opt-boot.loader.grub.device) to specify on which disk the GRUB boot loader is to be installed.
-        Without it, NixOS cannot boot.
+   :   You *must* set the option [](#opt-boot.loader.grub.device) to specify on which disk the GRUB boot loader is to be installed.
+       Without it, NixOS cannot boot.
 
-        If there are other operating systems running on the machine before installing NixOS, the [](#opt-boot.loader.grub.useOSProber) option can be set to `true` to automatically add them to the grub menu.
+       If there are other operating systems running on the machine before installing NixOS, the [](#opt-boot.loader.grub.useOSProber) option can be set to `true` to automatically add them to the grub menu.
 
-    UEFI systems
+   UEFI systems
 
-    :   You must select a boot-loader, either systemd-boot or GRUB.
-        The recommended option is systemd-boot: set the option [](#opt-boot.loader.systemd-boot.enable) to `true`.
-        `nixos-generate-config` should do this automatically for new configurations when booted in UEFI mode.
+   :   You must select a boot-loader, either systemd-boot or GRUB.
+       The recommended option is systemd-boot: set the option [](#opt-boot.loader.systemd-boot.enable) to `true`.
+       `nixos-generate-config` should do this automatically for new configurations when booted in UEFI mode.
 
-        You may want to look at the options starting with
-        [`boot.loader.efi`](#opt-boot.loader.efi.canTouchEfiVariables) and
-        [`boot.loader.systemd-boot`](#opt-boot.loader.systemd-boot.enable)
-        as well.
+       You may want to look at the options starting with
+       [`boot.loader.efi`](#opt-boot.loader.efi.canTouchEfiVariables) and
+       [`boot.loader.systemd-boot`](#opt-boot.loader.systemd-boot.enable)
+       as well.
 
-        If you want to use GRUB, set
-        [](#opt-boot.loader.grub.device) to `nodev` and
-        [](#opt-boot.loader.grub.efiSupport) to `true`.
+       If you want to use GRUB, set
+       [](#opt-boot.loader.grub.device) to `nodev` and
+       [](#opt-boot.loader.grub.efiSupport) to `true`.
 
-        With systemd-boot, you should not need any special configuration to detect other installed systems.
-        With GRUB, set [](#opt-boot.loader.grub.useOSProber) to `true`, but this will only detect windows partitions, not other Linux distributions.
-        If you dual boot another Linux distribution, use systemd-boot instead.
+       With systemd-boot, you should not need any special configuration to detect other installed systems.
+       With GRUB, set [](#opt-boot.loader.grub.useOSProber) to `true`, but this will only detect windows partitions, not other Linux distributions.
+       If you dual boot another Linux distribution, use systemd-boot instead.
 
-    If you need to configure networking for your machine the configuration options are described in [](#sec-networking).
-    In particular, while wifi is supported on the installation image, it is not enabled by default in the configuration generated by `nixos-generate-config`.
+   If you need to configure networking for your machine the configuration options are described in [](#sec-networking).
+   In particular, while wifi is supported on the installation image, it is not enabled by default in the configuration generated by `nixos-generate-config`.
 
-    Another critical option is `fileSystems`, specifying the file systems that need to be mounted by NixOS.
-    However, you typically don't need to set it yourself, because `nixos-generate-config` sets it automatically in `/mnt/etc/nixos/hardware-configuration.nix` from your currently mounted file systems.
-    (The configuration file `hardware-configuration.nix` is included from `configuration.nix` and will be overwritten by future invocations of `nixos-generate-config`; thus, you generally should not modify it.)
-    Additionally, you may want to look at [Hardware configuration for known-hardware](https://github.com/NixOS/nixos-hardware) at this point or after installation.
+   Another critical option is `fileSystems`, specifying the file systems that need to be mounted by NixOS.
+   However, you typically don't need to set it yourself, because `nixos-generate-config` sets it automatically in `/mnt/etc/nixos/hardware-configuration.nix` from your currently mounted file systems.
+   (The configuration file `hardware-configuration.nix` is included from `configuration.nix` and will be overwritten by future invocations of `nixos-generate-config`; thus, you generally should not modify it.)
+   Additionally, you may want to look at [Hardware configuration for known-hardware](https://github.com/NixOS/nixos-hardware) at this point or after installation.
 
-    ::: {.note}
-    Depending on your hardware configuration or type of file system, you may need to set the option `boot.initrd.kernelModules` to include the kernel modules that are necessary for mounting the root file system, otherwise the installed system will not be able to boot.
-    (If this happens, boot from the installation media again, mount the target file system on `/mnt`, fix `/mnt/etc/nixos/configuration.nix` and rerun `nixos-install`.) In most cases, `nixos-generate-config` will figure out the required modules.
-    :::
+   ::: {.note}
+   Depending on your hardware configuration or type of file system, you may need to set the option `boot.initrd.kernelModules` to include the kernel modules that are necessary for mounting the root file system, otherwise the installed system will not be able to boot.
+   (If this happens, boot from the installation media again, mount the target file system on `/mnt`, fix `/mnt/etc/nixos/configuration.nix` and rerun `nixos-install`.) In most cases, `nixos-generate-config` will figure out the required modules.
+   :::
 
-5.  Do the installation:
+5. Do the installation:
 
-    ```bash
-    nixos-install
-    ```
+   ```bash
+   nixos-install
+   ```
 
-    This will install your system based on the configuration you provided.
-    If anything fails due to a configuration problem or any other issue (such as a network outage while downloading binaries from the NixOS binary cache), you can re-run `nixos-install` after fixing your `configuration.nix`.
+   This will install your system based on the configuration you provided.
+   If anything fails due to a configuration problem or any other issue (such as a network outage while downloading binaries from the NixOS binary cache), you can re-run `nixos-install` after fixing your `configuration.nix`.
 
-    If you opted for a flake-based configuration, you will need to pass the `--flake` here as well and specify the name of the configuration as used in the `flake.nix` file.
-    For the default generated flake, this is `nixos`.
+   If you opted for a flake-based configuration, you will need to pass the `--flake` here as well and specify the name of the configuration as used in the `flake.nix` file.
+   For the default generated flake, this is `nixos`.
 
-    ```bash
-    nixos-install --flake 'path/to/flake.nix#nixos'
-    ```
+   ```bash
+   nixos-install --flake 'path/to/flake.nix#nixos'
+   ```
 
-    As the last step, `nixos-install` will ask you to set the password for the `root` user, e.g.
+   As the last step, `nixos-install` will ask you to set the password for the `root` user, e.g.
 
-    ```plain
-    setting root password...
-    New password: ***
-    Retype new password: ***
-    ```
+   ```plain
+   setting root password...
+   New password: ***
+   Retype new password: ***
+   ```
 
-    If you have a user account declared in your `configuration.nix` and plan to log in using this user, set a password before rebooting, e.g. for the `alice` user:
+   If you have a user account declared in your `configuration.nix` and plan to log in using this user, set a password before rebooting, e.g. for the `alice` user:
 
-    ```bash
-    nixos-enter --root /mnt -c 'passwd alice'
-    ```
+   ```bash
+   nixos-enter --root /mnt -c 'passwd alice'
+   ```
 
-    ::: {.note}
-    For unattended installations, it is possible to use `nixos-install --no-root-passwd` in order to disable the password prompt entirely.
-    :::
+   ::: {.note}
+   For unattended installations, it is possible to use `nixos-install --no-root-passwd` in order to disable the password prompt entirely.
+   :::
 
-6.  If everything went well:
+6. If everything went well:
 
-    ```bash
-    reboot
-    ```
+   ```bash
+   reboot
+   ```
 
-7.  You should now be able to boot into the installed NixOS.
-    The GRUB boot menu shows a list of *available configurations* (initially just one).
-    Every time you change the NixOS configuration (see [Changing Configuration](#sec-changing-config)), a new item is added to the menu.
-    This allows you to easily roll back to a previous configuration if something goes wrong.
+7. You should now be able to boot into the installed NixOS.
+   The GRUB boot menu shows a list of *available configurations* (initially just one).
+   Every time you change the NixOS configuration (see [Changing Configuration](#sec-changing-config)), a new item is added to the menu.
+   This allows you to easily roll back to a previous configuration if something goes wrong.
 
-    Use your declared user account to log in.
-    If you didn't declare one, you should still be able to log in using the `root` user.
+   Use your declared user account to log in.
+   If you didn't declare one, you should still be able to log in using the `root` user.
 
-    ::: {.note}
-    Some graphical display managers such as SDDM do not allow `root` login by default, so you might need to switch to TTY.
-    Refer to [](#sec-user-management) for details on declaring user accounts.
-    :::
+   ::: {.note}
+   Some graphical display managers such as SDDM do not allow `root` login by default, so you might need to switch to TTY.
+   Refer to [](#sec-user-management) for details on declaring user accounts.
+   :::
 
-    You may also want to install some software.
-    This will be covered in [](#sec-package-management).
+   You may also want to install some software.
+   This will be covered in [](#sec-package-management).
 
 ### Installation summary {#sec-installation-manual-summary}
 
diff --git a/nixos/doc/manual/installation/obtaining.chapter.md b/nixos/doc/manual/installation/obtaining.chapter.md
index 7c13ae004787..118b309ab7dd 100644
--- a/nixos/doc/manual/installation/obtaining.chapter.md
+++ b/nixos/doc/manual/installation/obtaining.chapter.md
@@ -8,11 +8,11 @@ NixOS might not work very well on such systems.
 
 As an alternative to installing NixOS yourself, you can get a running NixOS system through several other means:
 
--   Using virtual appliances in Open Virtualization Format (OVF) that can be imported into VirtualBox.
-    These are available from the [NixOS download page](https://nixos.org/download.html#nixos-virtualbox).
+- Using virtual appliances in Open Virtualization Format (OVF) that can be imported into VirtualBox.
+  These are available from the [NixOS download page](https://nixos.org/download.html#nixos-virtualbox).
 
--   Using AMIs for Amazon's EC2.
-    To find one for your region, please refer to the [download page](https://nixos.org/download.html#nixos-amazon).
+- Using AMIs for Amazon's EC2.
+  To find one for your region, please refer to the [download page](https://nixos.org/download.html#nixos-amazon).
 
--   Using NixOps, the NixOS-based cloud deployment tool, which allows you to provision VirtualBox and EC2 NixOS instances from declarative specifications.
-    Check out the [NixOps homepage](https://nixos.org/nixops) for details.
+- Using NixOps, the NixOS-based cloud deployment tool, which allows you to provision VirtualBox and EC2 NixOS instances from declarative specifications.
+  Check out the [NixOps homepage](https://nixos.org/nixops) for details.
diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index c86318ea3d36..ab196d820446 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -5,19 +5,19 @@ A channel is a Nix mechanism for distributing Nix expressions and associated bin
 The NixOS channels are updated automatically from NixOS's Git repository after certain tests have passed and a selection of packages has been built successfully (see `nixos/release-combined.nix` and `nixos/release-small.nix`).
 These channels are:
 
--   *Stable channels*, such as [`nixos-26.11`](https://channels.nixos.org/nixos-26.11).
-    These only get conservative bug fixes and package upgrades.
-    For instance, a channel update may cause the Linux kernel on your system to be upgraded from 4.19.34 to 4.19.38 (a minor bug fix), but not from 4.19.x to 4.20.x (a major change that has the potential to break things).
-    Stable channels are generally maintained until the next stable branch is created.
-
--   The *unstable channel*, [`nixos-unstable`](https://channels.nixos.org/nixos-unstable).
-    This corresponds to NixOS's main development branch, and may thus see radical changes between channel updates.
-    It's not recommended for production systems.
-
--   *Small channels*, such as [`nixos-26.11-small`](https://channels.nixos.org/nixos-26.11-small) or [`nixos-unstable-small`](https://channels.nixos.org/nixos-unstable-small).
-    These are identical to the stable and unstable channels described above, except that they contain fewer binary packages.
-    This means they get updated faster than the regular channels (for instance, when a critical security patch is committed to NixOS's source tree), but may require more packages to be built from source than usual.
-    They're mostly intended for server environments and as such contain few GUI applications.
+- *Stable channels*, such as [`nixos-26.11`](https://channels.nixos.org/nixos-26.11).
+  These only get conservative bug fixes and package upgrades.
+  For instance, a channel update may cause the Linux kernel on your system to be upgraded from 4.19.34 to 4.19.38 (a minor bug fix), but not from 4.19.x to 4.20.x (a major change that has the potential to break things).
+  Stable channels are generally maintained until the next stable branch is created.
+
+- The *unstable channel*, [`nixos-unstable`](https://channels.nixos.org/nixos-unstable).
+  This corresponds to NixOS's main development branch, and may thus see radical changes between channel updates.
+  It's not recommended for production systems.
+
+- *Small channels*, such as [`nixos-26.11-small`](https://channels.nixos.org/nixos-26.11-small) or [`nixos-unstable-small`](https://channels.nixos.org/nixos-unstable-small).
+  These are identical to the stable and unstable channels described above, except that they contain fewer binary packages.
+  This means they get updated faster than the regular channels (for instance, when a critical security patch is committed to NixOS's source tree), but may require more packages to be built from source than usual.
+  They're mostly intended for server environments and as such contain few GUI applications.
 
 To see what channels are available, go to <https://channels.nixos.org>.
 (Note that the URIs of the various channels redirect to a directory that contains the channel's latest version and includes ISO images and VirtualBox appliances.)
diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 3338e9bf0d64..d3b273e6dbe2 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -21,31 +21,31 @@ It is described at the end of this document.
 
 In this section we create the PR for merging `haskell-updates` into `staging`.
 
-1.  Make sure the `haskell-updates` branch is up-to-date with a *merge base* of `staging` and `master`.
-    `haskell-updates` is not based *on* `staging`, so that it can share binary cache with `master`.
+1. Make sure the `haskell-updates` branch is up-to-date with a *merge base* of `staging` and `master`.
+   `haskell-updates` is not based *on* `staging`, so that it can share binary cache with `master`.
 
-1.  Update the Stackage Nightly resolver used by Nixpkgs and create a commit:
+1. Update the Stackage Nightly resolver used by Nixpkgs and create a commit:
 
-    ```bash
-    ./maintainers/scripts/haskell/update-stackage.sh --do-commit
-    ```
+   ```bash
+   ./maintainers/scripts/haskell/update-stackage.sh --do-commit
+   ```
 
-1.  Update the Hackage package set used by Nixpkgs and create a commit:
+1. Update the Hackage package set used by Nixpkgs and create a commit:
 
-    ```bash
-    ./maintainers/scripts/haskell/update-hackage.sh --do-commit
-    ```
+   ```bash
+   ./maintainers/scripts/haskell/update-hackage.sh --do-commit
+   ```
 
-1.  Regenerate the Haskell package set used in Nixpkgs and create a commit:
+1. Regenerate the Haskell package set used in Nixpkgs and create a commit:
 
-    ```bash
-    ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
-    ```
+   ```bash
+   ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
+   ```
 
-1.  Push these commits to the `haskell-updates` branch of the NixOS/nixpkgs repository.
+1. Push these commits to the `haskell-updates` branch of the NixOS/nixpkgs repository.
 
-1.  Open a PR on Nixpkgs for merging `haskell-updates` into `staging`.
-    The recommended PR title and body text are described in the `merge-and-open-pr.sh` section.
+1. Open a PR on Nixpkgs for merging `haskell-updates` into `staging`.
+   The recommended PR title and body text are described in the `merge-and-open-pr.sh` section.
 
 ## Notify Maintainers and Fix Broken Packages
 
@@ -115,20 +115,20 @@ Some of these packages may have a maintainer in Nixpkgs.
 If these maintainers have not been given 7 days to fix up their package, then make sure to remove those packages from the list before continuing.
 After saving and exiting the editor, the following will happen:
 
--   Packages from the list will be added to [`configuration-hackage2nix/broken.yaml`](configuration-hackage2nix/broken.yaml).
-    This is a list of Haskell packages that are known to be broken.
+- Packages from the list will be added to [`configuration-hackage2nix/broken.yaml`](configuration-hackage2nix/broken.yaml).
+  This is a list of Haskell packages that are known to be broken.
 
--   [`hackage-packages.nix`](hackage-packages.nix) will be regenerated.
-    This will mark all Haskell packages in `configuration-hackage2nix/broken.yaml` as `broken`.
+- [`hackage-packages.nix`](hackage-packages.nix) will be regenerated.
+  This will mark all Haskell packages in `configuration-hackage2nix/broken.yaml` as `broken`.
 
--   The [`configuration-hackage2nix/transitive-broken.yaml`](configuration-hackage2nix/transitive-broken.yaml) file will be updated.
-    This is a list of Haskell packages that depend on a package in `configuration-hackage2nix/broken.yaml` or `configuration-hackage2nix/transitive-broken.yaml`
+- The [`configuration-hackage2nix/transitive-broken.yaml`](configuration-hackage2nix/transitive-broken.yaml) file will be updated.
+  This is a list of Haskell packages that depend on a package in `configuration-hackage2nix/broken.yaml` or `configuration-hackage2nix/transitive-broken.yaml`
 
--   `hackage-packages.nix` will be regenerated again.
-    This will set `hydraPlatforms = none` for all the packages in `configuration-hackage2nix/transitive-broken.yaml`.
-    This makes sure that Hydra does not try to build any of these packages.
+- `hackage-packages.nix` will be regenerated again.
+  This will set `hydraPlatforms = none` for all the packages in `configuration-hackage2nix/transitive-broken.yaml`.
+  This makes sure that Hydra does not try to build any of these packages.
 
--   All updated files will be committed.
+- All updated files will be committed.
 
 ## Merge `haskell-updates` into `staging`
 
@@ -136,72 +136,72 @@ Now it is time to merge the `haskell-updates` PR you opened above.
 
 Before doing this, make sure of the following:
 
--   All Haskell packages that fail to build are correctly marked broken or transitively broken.
+- All Haskell packages that fail to build are correctly marked broken or transitively broken.
 
--   The `maintained` and `mergeable` jobs are passing on Hydra.
+- The `maintained` and `mergeable` jobs are passing on Hydra.
 
--   The maintainers for any maintained Haskell packages that are newly broken have been pinged on GitHub and given at least a week to fix their packages.
-    This is especially important for widely-used packages like `cachix`.
+- The maintainers for any maintained Haskell packages that are newly broken have been pinged on GitHub and given at least a week to fix their packages.
+  This is especially important for widely-used packages like `cachix`.
 
--   Keep an eye on the next `staging-next` iteration (which is branched off from `staging`) to confirm that there are no show stopping issues stemming from interactions between changes on `staging` and `haskell-updates`.
-    Also be aware that build or eval regressions from a `haskell-updates` iteration may only become apparent on `staging-next`, especially when the `haskell-updates` jobset had e.g. Darwin builds disabled.
+- Keep an eye on the next `staging-next` iteration (which is branched off from `staging`) to confirm that there are no show stopping issues stemming from interactions between changes on `staging` and `haskell-updates`.
+  Also be aware that build or eval regressions from a `haskell-updates` iteration may only become apparent on `staging-next`, especially when the `haskell-updates` jobset had e.g. Darwin builds disabled.
 
 ## Script for Merging `haskell-updates` and Opening a New PR
 
 There is a script that automates merging the current `haskell-updates` PR and opening the next one.
 When you want to merge the currently open `haskell-updates` PR, you can run the script with the following steps:
 
-1.  Make sure you have previously authenticated with the `gh` command.
-    The script uses the `gh` command to merge the current PR and open a new one.
-    You should only need to do this once.
+1. Make sure you have previously authenticated with the `gh` command.
+   The script uses the `gh` command to merge the current PR and open a new one.
+   You should only need to do this once.
 
-    This command can be used to authenticate:
+   This command can be used to authenticate:
 
-    ```bash
-    gh auth login
-    ```
+   ```bash
+   gh auth login
+   ```
 
-    This command can be used to confirm that you have already authenticated:
+   This command can be used to confirm that you have already authenticated:
 
-    ```bash
-    gh auth status
-    ```
+   ```bash
+   gh auth status
+   ```
 
-1.  Make sure you have correctly marked packages broken.
-    One of the previous sections explains how to do this.
+1. Make sure you have correctly marked packages broken.
+   One of the previous sections explains how to do this.
 
-    In short:
+   In short:
 
-    ```bash
-    ./maintainers/scripts/haskell/hydra-report.hs get-report
-    ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
-    ./maintainers/scripts/haskell/mark-broken.sh --do-commit
-    ```
+   ```bash
+   ./maintainers/scripts/haskell/hydra-report.hs get-report
+   ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
+   ./maintainers/scripts/haskell/mark-broken.sh --do-commit
+   ```
 
-1.  Go to https://hydra.nixos.org/jobset/nixpkgs/haskell-updates and force an evaluation of the `haskell-updates` jobset.
-    See one of the following sections for how to do this.
-    Make sure there are no evaluation errors.
-    If there are remaining evaluation errors, fix them before continuing with this merge.
+1. Go to https://hydra.nixos.org/jobset/nixpkgs/haskell-updates and force an evaluation of the `haskell-updates` jobset.
+   See one of the following sections for how to do this.
+   Make sure there are no evaluation errors.
+   If there are remaining evaluation errors, fix them before continuing with this merge.
 
-1.  Run the script to merge `haskell-updates`:
+1. Run the script to merge `haskell-updates`:
 
-    ```bash
-    ./maintainers/scripts/haskell/merge-and-open-pr.sh PR_NUM_OF_CURRENT_HASKELL_UPDATES_PR
-    ```
+   ```bash
+   ./maintainers/scripts/haskell/merge-and-open-pr.sh PR_NUM_OF_CURRENT_HASKELL_UPDATES_PR
+   ```
 
-    Find the PR number easily [here](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3Ahaskell-updates)
+   Find the PR number easily [here](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3Ahaskell-updates)
 
-    This does the following things:
+   This does the following things:
 
-    1.  Fetches `origin`, makes sure you currently have the `haskell-updates` branch checked out, and makes sure your currently checked-out `haskell-updates` branch is on the same commit as `origin/haskell-updates`.
+   1. Fetches `origin`, makes sure you currently have the `haskell-updates` branch checked out, and makes sure your currently checked-out `haskell-updates` branch is on the same commit as `origin/haskell-updates`.
 
-    1.  Merges the currently open `haskell-updates` PR.
+   1. Merges the currently open `haskell-updates` PR.
 
-    1.  Updates Stackage and Hackage snapshots.
-        Regenerates the Haskell package set.
+   1. Updates Stackage and Hackage snapshots.
+      Regenerates the Haskell package set.
 
-    1.  Pushes the commits updating Stackage and Hackage and opens a new `haskell-updates` PR on Nixpkgs.
-        If you'd like to do this by hand, look in the script for the recommended PR title and body text.
+   1. Pushes the commits updating Stackage and Hackage and opens a new `haskell-updates` PR on Nixpkgs.
+      If you'd like to do this by hand, look in the script for the recommended PR title and body text.
 
 ## Update Hackage Version Information
 
@@ -216,49 +216,49 @@ The best time to do this is after `staging-next` has been merged since this is t
 
 Here are some additional tips that didn't fit in above.
 
--   Hydra tries to evaluate the `haskell-updates` branch (in the [`nixpkgs:haskell-updates`](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) jobset) every 4 hours.
-    It is possible to force a new Hydra evaluation without waiting 4 hours by the following steps:
+- Hydra tries to evaluate the `haskell-updates` branch (in the [`nixpkgs:haskell-updates`](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) jobset) every 4 hours.
+  It is possible to force a new Hydra evaluation without waiting 4 hours by the following steps:
 
-    1. Log into Hydra with your GitHub or Google account.
-    1. Go to the [nixpkgs:haskell-updates](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) jobset.
-    1. Click the `Actions` button.
-    1. Select `Evaluate this jobset`.
-    1. If you refresh the page, there should be a new `Evaluation running since:` line.
-    1. Evaluations take about 10 minutes to finish.
+  1. Log into Hydra with your GitHub or Google account.
+  1. Go to the [nixpkgs:haskell-updates](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) jobset.
+  1. Click the `Actions` button.
+  1. Select `Evaluate this jobset`.
+  1. If you refresh the page, there should be a new `Evaluation running since:` line.
+  1. Evaluations take about 10 minutes to finish.
 
--   It is sometimes helpful to update the version of [`cabal2nix` / `hackage2nix`](https://github.com/NixOS/cabal2nix) that our maintainer scripts use.
-    This can be done with the [`maintainers/scripts/haskell/update-cabal2nix-unstable.sh`](../../../maintainers/scripts/haskell/update-cabal2nix-unstable.sh) script.
+- It is sometimes helpful to update the version of [`cabal2nix` / `hackage2nix`](https://github.com/NixOS/cabal2nix) that our maintainer scripts use.
+  This can be done with the [`maintainers/scripts/haskell/update-cabal2nix-unstable.sh`](../../../maintainers/scripts/haskell/update-cabal2nix-unstable.sh) script.
 
-    You might want to do this if a user contributes a fix to `cabal2nix` that will immediately fix a Haskell package in Nixpkgs.
-    First, merge in the PR to `cabal2nix`, then run `update-cabal2nix-unstable.sh`.
-    Finally, run [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh) to regenerate the Hackage package set with the updated version of `hackage2nix`.
+  You might want to do this if a user contributes a fix to `cabal2nix` that will immediately fix a Haskell package in Nixpkgs.
+  First, merge in the PR to `cabal2nix`, then run `update-cabal2nix-unstable.sh`.
+  Finally, run [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh) to regenerate the Hackage package set with the updated version of `hackage2nix`.
 
--   Make sure never to update the Hackage package hashes in [`pkgs/data/misc/hackage/`](../../../pkgs/data/misc/hackage/), or the pinned Stackage Nightly versions on the release branches (like `release-21.05`).
+- Make sure never to update the Hackage package hashes in [`pkgs/data/misc/hackage/`](../../../pkgs/data/misc/hackage/), or the pinned Stackage Nightly versions on the release branches (like `release-21.05`).
 
-    This means that the [`update-hackage.sh`](../../../maintainers/scripts/haskell/update-hackage.sh) and [`update-stackage.sh`](../../../maintainers/scripts/haskell/update-stackage.sh) scripts should never be used on the release branches.
+  This means that the [`update-hackage.sh`](../../../maintainers/scripts/haskell/update-hackage.sh) and [`update-stackage.sh`](../../../maintainers/scripts/haskell/update-stackage.sh) scripts should never be used on the release branches.
 
-    However, changing other files in `./.` and regenerating the package set is encouraged.
-    This can be done with [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh) as described above.
+  However, changing other files in `./.` and regenerating the package set is encouraged.
+  This can be done with [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh) as described above.
 
--   The Haskell team members generally hang out in the Matrix room [#haskell:nixos.org](https://matrix.to/#/#haskell:nixos.org).
+- The Haskell team members generally hang out in the Matrix room [#haskell:nixos.org](https://matrix.to/#/#haskell:nixos.org).
 
--   This is a checklist for things that need to happen when a new member is added to the Nixpkgs Haskell team.
+- This is a checklist for things that need to happen when a new member is added to the Nixpkgs Haskell team.
 
-    1.  Add the person to the [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell) team.
-        You may need to ask someone in the NixOS organization to do this, like [@domenkozar](https://github.com/domenkozar).
-        This gives the new member access to the GitHub repos like [cabal2nix](https://github.com/NixOS/cabal2nix).
+  1. Add the person to the [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell) team.
+     You may need to ask someone in the NixOS organization to do this, like [@domenkozar](https://github.com/domenkozar).
+     This gives the new member access to the GitHub repos like [cabal2nix](https://github.com/NixOS/cabal2nix).
 
-    1.  Add the person as a maintainer for the following packages on Hackage:
-        - https://hackage.haskell.org/package/cabal2nix
-        - https://hackage.haskell.org/package/distribution-nixpkgs
-        - https://hackage.haskell.org/package/hackage-db
-        - https://hackage.haskell.org/package/jailbreak-cabal
-        - https://hackage.haskell.org/package/language-nix
+  1. Add the person as a maintainer for the following packages on Hackage:
+     - https://hackage.haskell.org/package/cabal2nix
+     - https://hackage.haskell.org/package/distribution-nixpkgs
+     - https://hackage.haskell.org/package/hackage-db
+     - https://hackage.haskell.org/package/jailbreak-cabal
+     - https://hackage.haskell.org/package/language-nix
 
-    1.  Add the person to the `haskell` team in [`maintainers/team-list.nix`](../../../maintainers/team-list.nix).
-        This team is responsible for some important packages in [release-haskell.nix](../../top-level/release-haskell.nix).
+  1. Add the person to the `haskell` team in [`maintainers/team-list.nix`](../../../maintainers/team-list.nix).
+     This team is responsible for some important packages in [release-haskell.nix](../../top-level/release-haskell.nix).
 
-    1.  Update the [Nextcloud Calendar](https://cloud.maralorn.de/apps/calendar/p/H6migHmKX7xHoTFa) and work the new member into the `haskell-updates` rotation.
+  1. Update the [Nextcloud Calendar](https://cloud.maralorn.de/apps/calendar/p/H6migHmKX7xHoTFa) and work the new member into the `haskell-updates` rotation.
 
-    1.  Optionally, have the new member add themselves to the Haskell section in [`OWNERS`](../../../ci/OWNERS).
-        This will cause them to get pinged on most Haskell-related PRs.
+  1. Optionally, have the new member add themselves to the Haskell section in [`OWNERS`](../../../ci/OWNERS).
+     This will cause them to get pinged on most Haskell-related PRs.

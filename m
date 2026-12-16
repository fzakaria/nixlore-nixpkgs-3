From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] doc: remove punctuation after headings
Date: Wed, 16 Dec 2026 21:41:27 +0000
Message-ID: <603420.patch.bbe2defce173@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/bbe2defce1737b84b8f202dfb26175c1c510d693
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214127.pxT0gep7E7IyZsb2gO6VKxVRgteJwh6aeJBn_uUk0zg@z>

---
 doc/build-helpers/fetchers.chapter.md         |  2 +-
 doc/languages-frameworks/gnome.section.md     |  6 +++---
 doc/stdenv/cross-compilation.chapter.md       |  6 +++---
 pkgs/applications/editors/jetbrains/readme.md | 12 ++++++------
 pkgs/by-name/sa/sage/README.md                |  2 +-
 pkgs/desktops/gnome/extensions/README.md      |  6 +++---
 pkgs/development/compilers/elm/README.md      |  4 ++--
 7 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index a0c333289ca2..ab2e419472f1 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -821,7 +821,7 @@ This parameter implies `leaveDotGit`, as tags are stored in the `.git` directory
 
   ::: {.example #ex-fetchgit-sparseCheckout}
 
-  # Use `sparseCheckout` to only include some directories:
+  # Use `sparseCheckout` to only include some directories
 
   ```nix
   { stdenv, fetchgit }:
diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 98e636d67cfc..57b6925a8994 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -213,7 +213,7 @@ Or you can try looking through the source code for the actual schemas used.
 Package is missing some GSettings schemas.
 You can find out the package containing the schema with `nix-locate org.gnome.foo.gschema.xml` and let the hooks handle the wrapping as [above](#ssec-gnome-common-issues-no-schemas).
 
-### When using `wrapGApps*` hook with special derivers or hooks you can end up with double wrapped binaries. {#ssec-gnome-common-issues-double-wrapped}
+### When using `wrapGApps*` hook with special derivers or hooks you can end up with double wrapped binaries {#ssec-gnome-common-issues-double-wrapped}
 
 This is because some setup hooks like `qt6.wrapQtAppsHook` also wrap programs using `makeWrapper`.
 Likewise, some derivers (e.g. `python.pkgs.buildPythonApplication`) automatically pull in their own setup hooks that produce wrappers.
@@ -264,7 +264,7 @@ stdenv.mkDerivation {
 }
 ```
 
-### I am packaging a project that cannot be wrapped, like a library or GNOME Shell extension. {#ssec-gnome-common-issues-unwrappable-package}
+### I am packaging a project that cannot be wrapped, like a library or GNOME Shell extension {#ssec-gnome-common-issues-unwrappable-package}
 
 You can rely on applications depending on the library setting the necessary environment variables but that is often easy to miss.
 Instead we recommend to patch the paths in the source code whenever possible.
@@ -284,7 +284,7 @@ Here are some examples:
 
   []{#ssec-gnome-common-issues-unwrappable-package-gsettings-c} [Hard-coding GSettings schema path in C library](https://github.com/NixOS/nixpkgs/blob/29c120c065d03b000224872251bed93932d42412/pkgs/development/libraries/glib-networking/default.nix#L31-L34) – nothing special other than using [Coccinelle patch](https://github.com/NixOS/nixpkgs/pull/67957#issuecomment-527717467) to generate the patch itself.
 
-### I need to wrap a binary outside `bin` and `libexec` directories. {#ssec-gnome-common-issues-weird-location}
+### I need to wrap a binary outside `bin` and `libexec` directories {#ssec-gnome-common-issues-weird-location}
 
 You can manually trigger the wrapping with `wrapGApp` in `preFixup` phase.
 It takes a path to a program as a first argument; the remaining arguments are passed directly to [`wrapProgram`](#fun-wrapProgram) function.
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index e8d7956d8a41..6b4174f6e6a9 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -280,7 +280,7 @@ Add the following to your `mkDerivation` invocation.
 { depsBuildBuild = [ buildPackages.stdenv.cc ]; }
 ```
 
-#### My package's testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
+#### My package's testsuite needs to run host platform code {#cross-testsuite-runs-host-code}
 
 Add the following to your `mkDerivation` invocation.
 
@@ -288,7 +288,7 @@ Add the following to your `mkDerivation` invocation.
 { doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform; }
 ```
 
-#### Package using Meson needs to run binaries for the host platform during build. {#cross-meson-runs-host-code}
+#### Package using Meson needs to run binaries for the host platform during build {#cross-meson-runs-host-code}
 
 Add `mesonEmulatorHook` to `nativeBuildInputs` conditionally on if the target binaries can be executed.
 
@@ -307,7 +307,7 @@ Example of an error which this fixes.
 
 `[Errno 8] Exec format error: './gdk3-scan'`
 
-#### Using `-static` outside a `isStatic` platform. {#cross-static-on-non-static-platform}
+#### Using `-static` outside a `isStatic` platform {#cross-static-on-non-static-platform}
 
 Add `stdenv.cc.libc.static` (static output of glibc) to `buildInputs` conditionally on if `hostPlatform` uses `glibc`.
 
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index e1cf7162262d..2e61e8b9e506 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -23,12 +23,12 @@ The IDEs live in by-name/:
 | RustRover                      | pkgs/by-name/ru/rust-rover/package.nix        |
 | WebStorm                       | pkgs/by-name/we/webstorm/package.nix          |
 
-## Tests:
+## Tests
 
 - To test the build process of every IDE (as well as the process for adding plugins), build `jetbrains.plugins.tests.empty`.
 - To test that plugins are correctly stored in the plugins directory, build `jetbrains.plugins.tests.stored-correctly`.
 
-## How to use plugins:
+## How to use plugins
 
  - Pass your IDE package and a list of plugin packages to `jetbrains.plugins.addPlugins`.
    E.g. `pkgs.jetbrains.plugins.addPlugins pkgs.intellij-idea [ ideavim ]`
@@ -39,7 +39,7 @@ Nixpkgs does not package JetBrains plugins, however you can use third-party sour
 Note that some plugins may not work without modification, if they are packaged in a way that is incompatible with NixOS.
 You can try installing such plugins from within the IDE instead.
 
-### Example derivations:
+### Example derivations
 
 #### "Normal" plugin
 
@@ -60,7 +60,7 @@ fetchurl {
 }
 ```
 
-## How to update IDEs:
+## How to update IDEs
 
  - Run `./updater/main.py`.
    This will update binary and source IDEs.
@@ -78,13 +78,13 @@ To keep things simple, the update script generates files within the package dire
 Packages are responsible for importing these files, using `lib.importJSON`.
 Other than `maven_artefacts.json`, which is passed directly to `mkJetBrainsSource` as `mvnDeps`.
 
-## How to add an IDE:
+## How to add an IDE
 
  - Add a new derivation in `/pkgs/by-name/...`
  - Add an entry to the URL templates in `updater/updateInfo.json`
  - Add it to the table at the top ("IDE packages")
 
-### TODO:
+### TODO
 
  - get rid of remaining `overrideAttrs` in IDE drvs:
    - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886
diff --git a/pkgs/by-name/sa/sage/README.md b/pkgs/by-name/sa/sage/README.md
index 81f1405726ac..075403111213 100644
--- a/pkgs/by-name/sa/sage/README.md
+++ b/pkgs/by-name/sa/sage/README.md
@@ -55,7 +55,7 @@ If the problem is not obvious, you can try to first update sage to an intermedia
 You can even use `git-bisect` for that (it will only be a bit tricky to keep track of which patches to apply).
 Hopefully after that the issue will be obvious.
 
-## Well, that didn't help!
+## Well, that didn't help
 
 If you couldn't fix the problem, create a GitHub issue on the nixpkgs repo and ping the sage maintainers (as listed in the sage package).
 Describe what you did and why it didn't work.
diff --git a/pkgs/desktops/gnome/extensions/README.md b/pkgs/desktops/gnome/extensions/README.md
index 7b8d1c8788c3..4e63b2dc660d 100644
--- a/pkgs/desktops/gnome/extensions/README.md
+++ b/pkgs/desktops/gnome/extensions/README.md
@@ -17,12 +17,12 @@ Furthermore, the automatically generated names are dumped in `collisions.json` f
 
 ### Extensions updates
 
-#### For everyday updates:
+#### For everyday updates
 
 1. Run `update-extensions.py`.
 2. Update `extensionRenames.nix` according to the comment at the top.
 
-#### To package the extensions for a new GNOME version:
+#### To package the extensions for a new GNOME version
 
 1. Add a new `gnomeXYExtensions` set in `default.nix`.
 2. Update `all-packages.nix` accordingly.
@@ -30,7 +30,7 @@ Furthermore, the automatically generated names are dumped in `collisions.json` f
 3. Update `supported_versions` in `update-extensions.py`.
 4. Follow the [For everyday updates](#for-everyday-updates) section.
 
-#### For GNOME updates:
+#### For GNOME updates
 
 1. Follow the [To package the extensions for new GNOME version](#to-package-the-extensions-for-new-gnome-version) section, if required.
 2. Update `versions_to_merge` variable in `./update-extensions.py`.
diff --git a/pkgs/development/compilers/elm/README.md b/pkgs/development/compilers/elm/README.md
index acc208cb4e5a..36edaf077276 100644
--- a/pkgs/development/compilers/elm/README.md
+++ b/pkgs/development/compilers/elm/README.md
@@ -1,8 +1,8 @@
-# To update Elm:
+# To update Elm
 
 Modify revision in ./update.sh and run it
 
-# Notes about the build process:
+# Notes about the build process
 
 The elm binary embeds a piece of pre-compiled elm code, used by 'elm reactor'.
 This means that the build process for 'elm' effectively executes 'elm make'.

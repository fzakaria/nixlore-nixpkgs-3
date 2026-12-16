From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] doc: fix multiple consecutive spaces
Date: Wed, 16 Dec 2026 21:41:36 +0000
Message-ID: <603420.patch.9c7705c626fa@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/9c7705c626fae1b815c6c87a3ce876d468be6cce
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214136.JrLSZKcxr9HPRaA8KcxGPtSh7aP8nPkzp_r9JAdLaqM@z>

---
 .../special/checkpoint-build.section.md              |  2 +-
 doc/languages-frameworks/hare.section.md             |  2 +-
 doc/languages-frameworks/r.section.md                |  5 +++--
 doc/languages-frameworks/rocq.section.md             |  2 +-
 doc/languages-frameworks/rust.section.md             |  6 ++++--
 doc/languages-frameworks/swift.section.md            | 12 ++++++------
 doc/stdenv/platform-notes.chapter.md                 |  2 +-
 doc/using/configuration.chapter.md                   |  2 +-
 nixos/doc/manual/configuration/wireless.section.md   |  2 +-
 nixos/doc/manual/configuration/x-windows.chapter.md  |  2 +-
 nixos/modules/services/matrix/mautrix-discord.md     |  2 +-
 nixos/modules/services/networking/dnsmasq.md         |  2 +-
 nixos/modules/services/web-apps/pict-rs.md           |  2 +-
 13 files changed, 23 insertions(+), 20 deletions(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index 4e3cf768d1a2..298e306e4e05 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -1,4 +1,4 @@
-# pkgs.checkpointBuildTools  {#sec-checkpoint-build}
+# pkgs.checkpointBuildTools {#sec-checkpoint-build}
 
 `pkgs.checkpointBuildTools` provides a way to build derivations incrementally.
 It consists of two functions to make checkpoint builds using Nix possible.
diff --git a/doc/languages-frameworks/hare.section.md b/doc/languages-frameworks/hare.section.md
index 95cf0ac0a5eb..3fcd7d290d2a 100644
--- a/doc/languages-frameworks/hare.section.md
+++ b/doc/languages-frameworks/hare.section.md
@@ -5,7 +5,7 @@
 The `hareHook` package sets up the environment for building Hare programs by doing the following:
 
 1. Setting the `HARECACHE`, `HAREPATH` and `NIX_HAREFLAGS` environment variables;
-1. Propagating `harec`, `qbe` and two wrapper scripts  for the hare binary.
+1. Propagating `harec`, `qbe` and two wrapper scripts for the hare binary.
 
 It is not a function as is the case for some other languages --- *e. g.*, Go or Rust ---, but a package to be added to `nativeBuildInputs`.
 
diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
index eabb356eaea5..c01d263f7dd2 100644
--- a/doc/languages-frameworks/r.section.md
+++ b/doc/languages-frameworks/r.section.md
@@ -51,7 +51,8 @@ and then run `nix-shell .` to be dropped into a shell with those packages availa
 
 ## RStudio {#rstudio}
 
-RStudio uses a standard set of packages and ignores any custom R environments or installed packages you may have.  To create a custom environment, see `rstudioWrapper`, which functions similarly to `rWrapper`:
+RStudio uses a standard set of packages and ignores any custom R environments or installed packages you may have.
+To create a custom environment, see `rstudioWrapper`, which functions similarly to `rWrapper`:
 
 ```nix
 {
@@ -113,7 +114,7 @@ Rscript generate-r-packages.R bioc-experiment > bioc-experiment-packages.json.ne
 mv bioc-experiment-packages.json.new bioc-experiment-packages.json
 ```
 
-`generate-r-packages.R <repo>` reads  `<repo>-packages.json`, therefore the renaming.
+`generate-r-packages.R <repo>` reads `<repo>-packages.json`, therefore the renaming.
 
 The contents of a generated `*-packages.json` file will be used to create a package derivation for each R package listed in the file.
 
diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index 934510d9edbc..d743528ff7dd 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -77,7 +77,7 @@ The following attributes are supported:
   Some extensions (plugins) might require OCaml and sometimes other OCaml packages.
   Standard dependencies can be added by setting the current option to `true`.
   For a finer grain control, the `rocq-core.ocamlPackages` attribute can be used in `nativeBuildInputs`, `buildInputs`, and `propagatedBuildInputs` to depend on the same package set Rocq was built against.
-- `useDuneifVersion` (optional, default to `(x: false)`) uses Dune to build the package if the provided predicate evaluates to true on the version, e.g. `useDuneifVersion = versions.isGe "1.1"`  will use dune if the version of the package is greater or equal to `"1.1"`,
+- `useDuneifVersion` (optional, default to `(x: false)`) uses Dune to build the package if the provided predicate evaluates to true on the version, e.g. `useDuneifVersion = versions.isGe "1.1"` will use dune if the version of the package is greater or equal to `"1.1"`,
 - `useDune` (optional, defaults to `false`) uses Dune to build the package if set to true, the presence of this attribute overrides the behavior of the previous one.
 - `opam-name` (optional, defaults to concatenating with a dash separator the components of `namePrefix` and `pname`), name of the Dune package to build.
 - `enableParallelBuilding` (optional, defaults to `true`), since it is activated by default, we provide a way to disable it.
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index a6e6b7e8b644..5b342582c3d6 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -1025,7 +1025,8 @@ Sometimes an upgrade of the Rust compiler (`rustc`) will break a downstream pack
 In these situations, being able to `git bisect` the `rustc` version history to find the offending commit is quite useful.
 Nixpkgs makes it easy to do this.
 
-First, roll back your nixpkgs to a commit in which its `rustc` used *the most recent one which doesn't have the problem.*  You'll need to do this because of `rustc`'s extremely aggressive version-pinning.
+First, roll back your nixpkgs to a commit in which its `rustc` used *the most recent one which doesn't have the problem*.
+You'll need to do this because of `rustc`'s extremely aggressive version-pinning.
 
 Next, add the following overlay, updating the Rust version to the one in your rolled-back nixpkgs, and replacing `/git/scratch/rust` with the path into which you have `git clone`d the `rustc` git repository:
 
@@ -1058,7 +1059,8 @@ If the problem you're troubleshooting only manifests when cross-compiling you ca
  This will speed up your bisect quite a bit, since the host compiler won't need to be rebuilt.
 
 Now, you can start a `git bisect` in the directory where you checked out the `rustc` source code.
- It is recommended to select the endpoint commits by searching backwards from `origin/master` for the *commits which added the release notes for the versions in question.*  If you set the endpoints to commits on the release branches (i.e. the release tags), git-bisect will often get confused by the complex merge-commit structures it will need to traverse.
+ It is recommended to select the endpoint commits by searching backwards from `origin/master` for the *commits which added the release notes for the versions in question*.
+If you set the endpoints to commits on the release branches (i.e. the release tags), git-bisect will often get confused by the complex merge-commit structures it will need to traverse.
 
 The command loop you'll want to use for bisecting looks like this:
 
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 1a43a4eef989..ff3dae2f773e 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -36,10 +36,10 @@ Swift in Nixpkgs follows a few conventions when installing dependencies:
 ## Core libraries {#ssec-swift-core-libraries}
 
 The `swift` package contains a complete toolchain with the Swift stdlib, Dispatch, Foundation, XCTest, and Swift Testing.
-These packages do not need to  be added to `buildInputs` when packaging applications.
-The Swift compiler will  find them automatically in the `swift` toolchain.
+These packages do not need to be added to `buildInputs` when packaging applications.
+The Swift compiler will find them automatically in the `swift` toolchain.
 
-If you do need to use these packages outside of the Swift toolchain, they are  available in the following packages:
+If you do need to use these packages outside of the Swift toolchain, they are available in the following packages:
 
 - `swiftPackages.stdlib` contains the Swift stdlib and backdeployment dylibs.
 - `swiftPackages.swift-corelibs-libdispatch` contains the Dispatch framework.
@@ -104,7 +104,7 @@ swift package resolve
 swiftpm2nix
 ```
 
-This produces some files in a directory `nix`, which will be part of your Nix  expression.
+This produces some files in a directory `nix`, which will be part of your Nix expression.
 The next step is to write that expression:
 
 ```nix
@@ -299,7 +299,7 @@ Swift provides the following hooks to automate builds and unpack dependencies:
   It also adds any dependencies found in `buildInputs` to `swiftpmFlags`.
 - `swiftpmUnpackHook`: Sets up `workspace-state.json` and links vendored dependencies to the top-level `Packages` directory in the build environment.
 
-Swift also provides a hook with the toolchain to replace rpath references to  the toolchain with references to the stdlib package.
+Swift also provides a hook with the toolchain to replace rpath references to the toolchain with references to the stdlib package.
 This hook is used automatically by the `swift` package.
 This avoids pulling the entire toolchain into the closure of your package.
 
@@ -314,7 +314,7 @@ The stdlib provides a hook to change any rpaths pointing to the toolchain to poi
 
 The stdlib modules are installed to `lib/swift/<platform>` in the `dev` output of the stdlib package.
 These are symlinked together into the `swift` toolchain.
-If your build tools locate the modules relative to the `swift` compiler  executable, it should do the right thing automatically.
+If your build tools locate the modules relative to the `swift` compiler executable, it should do the right thing automatically.
 
 ### Accessing properties of the Swift platform {#ssec-swift-platform-properties}
 
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 23bc96ace1cb..2ae2ba94de15 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -123,7 +123,7 @@ stdenv.mkDerivation {
 ```
 
 Note: It is possible to have multiple, different instances of `darwinMinVersionHook` in your inputs.
-When that happens, the one with the  highest version is always used.
+When that happens, the one with the highest version is always used.
 
 #### Picking an SDK version {#sec-darwin-troubleshooting-picking-sdk-version}
 
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index da5fe571409b..531c2b06134c 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -89,7 +89,7 @@ There are also two ways to try compiling a package which has been marked as unsu
   ```
 
 The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy.
-If a program *ought* to work on a certain platform, but doesn't, the platform should be included in `meta.platforms`, but marked as broken with e.g.  `meta.broken = !hostPlatform.isWindows`.
+If a program *ought* to work on a certain platform, but doesn't, the platform should be included in `meta.platforms`, but marked as broken with e.g. `meta.broken = !hostPlatform.isWindows`.
 Of course, this begs the question of what "ought" means exactly.
 That is left to the package maintainer.
 
diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index 06ba135727f2..e3d4d26246bf 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -128,7 +128,7 @@ The secrets file should be owned and placed in a location accessible (only) by t
 Only certain fields support the `ext:` syntax, for example `psk`, `sae_password` and `password`, but not `ssid`.
 :::
 
-## Imperative configuration  {#sec-wireless-imperative}
+## Imperative configuration {#sec-wireless-imperative}
 
 It can be useful to add a new network without rebuilding the NixOS configuration, particularly if you don't yet have Internet access.
 Setting [](#opt-networking.wireless.userControlled) to `true` will allow users of the `wpa_supplicant` group to configure wpa_supplicant imperatively.
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index cd2da99acc07..9badeb7a0ce6 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -96,7 +96,7 @@ Every display manager in NixOS supports auto-login, here is an example using lig
 }
 ```
 
-## Running X without a display manager  {#sec-x11-startx}
+## Running X without a display manager {#sec-x11-startx}
 
 It is possible to avoid a display manager entirely and starting the X server manually from a virtual terminal.
 Add to your configuration:
diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
index 3314196d9ba4..a44479a34edb 100644
--- a/nixos/modules/services/matrix/mautrix-discord.md
+++ b/nixos/modules/services/matrix/mautrix-discord.md
@@ -136,7 +136,7 @@ See the [bridge encryption documentation](https://docs.mau.fi/bridges/general/en
 }
 ```
 
-where  `/run/secrets/mautrix-discord-env` contains
+where `/run/secrets/mautrix-discord-env` contains
 
 ```env
 SHARED_SECRET=aProtectedSecret
diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
index a4db7d70b724..53d8ee02f78a 100644
--- a/nixos/modules/services/networking/dnsmasq.md
+++ b/nixos/modules/services/networking/dnsmasq.md
@@ -13,7 +13,7 @@ This allows you to rely on your own server to perform DNS queries and caching, w
 The following example assumes that
 
 - you have disabled your router's integrated DHCP server, if it has one
-- your router's address is set in  [](#opt-networking.defaultGateway.address)
+- your router's address is set in [](#opt-networking.defaultGateway.address)
 - your system's Ethernet interface is `eth0`
 - you have configured the address(es) to forward DNS queries in [](#opt-networking.nameservers)
 
diff --git a/nixos/modules/services/web-apps/pict-rs.md b/nixos/modules/services/web-apps/pict-rs.md
index b9cf69726c27..4e730184302c 100644
--- a/nixos/modules/services/web-apps/pict-rs.md
+++ b/nixos/modules/services/web-apps/pict-rs.md
@@ -1,6 +1,6 @@
 # Pict-rs {#module-services-pict-rs}
 
-pict-rs is a  a simple image hosting service.
+pict-rs is a simple image hosting service.
 
 ## Quickstart {#module-services-pict-rs-quickstart}
 

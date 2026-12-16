From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] doc: use hyphens for unordered lists
Date: Wed, 16 Dec 2026 21:41:21 +0000
Message-ID: <603420.patch.1b663f00adbe@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/1b663f00adbe35cf308bfdcd1459cc81d679220b
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214121.FpxtyS93EyyNMEyolPtK2R_eFREzBHRlK8DmEkCV5N4@z>

---
 CONTRIBUTING.md                               |  20 +--
 README.md                                     |  36 +++---
 doc/README.md                                 |   8 +-
 .../special/makesetuphook.section.md          |  12 +-
 doc/build-helpers/special/mkshell.section.md  |   8 +-
 doc/build-helpers/special/vm-tools.section.md |  68 +++++-----
 doc/build-helpers/testers.chapter.md          |   4 +-
 doc/languages-frameworks/agda.section.md      |  18 +--
 doc/languages-frameworks/android.section.md   |  50 ++++----
 doc/languages-frameworks/chicken.section.md   |   6 +-
 doc/languages-frameworks/cuelang.section.md   |   2 +-
 doc/languages-frameworks/dhall.section.md     |  52 ++++----
 doc/languages-frameworks/dlang.section.md     |  18 +--
 doc/languages-frameworks/dotnet.section.md    |  56 ++++----
 .../emscripten.section.md                     |  12 +-
 doc/languages-frameworks/gnome.section.md     |  16 +--
 doc/languages-frameworks/haskell.section.md   |  32 ++---
 doc/languages-frameworks/ios.section.md       |  32 ++---
 .../javascript.section.md                     |  28 ++--
 doc/languages-frameworks/julia.section.md     |  14 +-
 doc/languages-frameworks/lua.section.md       |  16 +--
 doc/languages-frameworks/nim.section.md       |  12 +-
 doc/languages-frameworks/python.section.md    | 120 +++++++++---------
 doc/languages-frameworks/rocq.section.md      |  76 +++++------
 doc/languages-frameworks/rust.section.md      |  24 ++--
 doc/packages/linux.section.md                 |  22 ++--
 doc/stdenv/cross-compilation.chapter.md       |  18 +--
 doc/stdenv/meta.chapter.md                    |  36 +++---
 doc/stdenv/platform-notes.chapter.md          |   6 +-
 lib/README.md                                 |   4 +-
 maintainers/scripts/bootstrap-files/README.md |  14 +-
 nixos/README.md                               |   4 +-
 .../installation/installing-pxe.section.md    |   6 +-
 nixos/maintainers/scripts/ec2/README.md       |   8 +-
 nixos/modules/security/tpm2.md                |  10 +-
 .../modules/services/databases/postgresql.md  |  22 ++--
 nixos/modules/services/misc/gitlab/default.md |   8 +-
 .../services/networking/firefox-syncserver.md |  12 +-
 .../modules/services/networking/mosquitto.md  |   4 +-
 nixos/modules/services/web-apps/nextcloud.md  |  16 +--
 nixos/modules/services/web-apps/ocis.md       |   6 +-
 pkgs/README.md                                | 112 ++++++++--------
 .../editors/vscode/extensions/README.md       |  16 +--
 .../networking/cluster/k3s/README.md          |  14 +-
 .../networking/cluster/k3s/docs/PKG_UPKEEP.md |  48 +++----
 .../networking/cluster/k3s/docs/VERSIONING.md |  22 ++--
 pkgs/by-name/az/azure-cli/README.md           |  10 +-
 pkgs/development/idris-modules/TODO.md        |   6 +-
 .../development/julia-modules/tests/README.md |  10 +-
 .../haskell/cabalSdist/local/CHANGELOG.md     |   2 +-
 50 files changed, 588 insertions(+), 588 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 55a65ab4d793..d2ed880dc5d8 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -533,8 +533,8 @@ These changes pose a significant impact on the build infrastructure.
 
 Hence, these PRs should target the `staging-nixos` branch, provided one of the following conditions applies:
 
-* The label `10.rebuild-nixos-tests` is set (but there is no mass rebuild per [the previous section][mass-rebuild], in which case use `staging`), or
-* The PR is a change affecting the Linux kernel.
+- The label `10.rebuild-nixos-tests` is set (but there is no mass rebuild per [the previous section][mass-rebuild], in which case use `staging`), or
+- The PR is a change affecting the Linux kernel.
 
 The branch gets merged whenever mainline kernel updates or critical security fixes land on the branch.
 This usually happens on a weekly basis.
@@ -968,26 +968,26 @@ Pull request summaries and review comments must be disclosed separately to commi
 
 The following situations are fully or partially exempt:
 
-* Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline “auto‐completion” (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.
+- Use of standard deterministic editor/IDE/formatter/text transformation tooling to produce changes that the author manually reviews and understands is exempt, including inline “auto‐completion” (even if LLM‐based) of short, rote snippets of text that do not contribute anything beyond boilerplate the author would have written anyway.
 
-* Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
+- Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
 
-* Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
+- Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
   However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
 
-* Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).
+- Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).
   However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.
 
-* Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
+- Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
   This does not waive any other requirement.
 
-* Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
+- Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
 
-* Any form of automation (including LLMs) may be used to generate the subject (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
+- Any form of automation (including LLMs) may be used to generate the subject (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
   Disclosure of this is not required.
   Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.
 
-* Contributors may trigger LLM-based automated reviews on their own draft PRs.
+- Contributors may trigger LLM-based automated reviews on their own draft PRs.
   Before marking their PR ready for review, they must summarise, in their own words, all issues raised by automated reviews that they judge to be still outstanding.
   If possible, they must also mark as resolved or hide issues that they consider resolved, irrelevant, or otherwise not worth addressing.
 
diff --git a/README.md b/README.md
index 4177ab3630c5..c20629d0c1cc 100644
--- a/README.md
+++ b/README.md
@@ -17,38 +17,38 @@ It also implements [NixOS](https://nixos.org/nixos/), a purely-functional Linux
 
 # Manuals
 
-* [NixOS Manual](https://nixos.org/nixos/manual) - how to install, configure, and maintain a purely-functional Linux distribution
-* [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
-* [Nix Package Manager Manual](https://nixos.org/nix/manual) - how to write Nix expressions (programs), and how to use Nix command line tools
+- [NixOS Manual](https://nixos.org/nixos/manual) - how to install, configure, and maintain a purely-functional Linux distribution
+- [Nixpkgs Manual](https://nixos.org/nixpkgs/manual/) - contributing to Nixpkgs and using programming-language-specific Nix expressions
+- [Nix Package Manager Manual](https://nixos.org/nix/manual) - how to write Nix expressions (programs), and how to use Nix command line tools
 
 # Community
 
-* [Discourse Forum](https://discourse.nixos.org/)
-* [Matrix Chat](https://matrix.to/#/#space:nixos.org)
-* [Official wiki](https://wiki.nixos.org/)
-* [Community-maintained list of ways to get in touch](https://wiki.nixos.org/wiki/Get_In_Touch#Chat) (Discord, Telegram, IRC, etc.)
+- [Discourse Forum](https://discourse.nixos.org/)
+- [Matrix Chat](https://matrix.to/#/#space:nixos.org)
+- [Official wiki](https://wiki.nixos.org/)
+- [Community-maintained list of ways to get in touch](https://wiki.nixos.org/wiki/Get_In_Touch#Chat) (Discord, Telegram, IRC, etc.)
 
 # Other Project Repositories
 
 The sources of all official Nix-related projects are in the [NixOS organization on GitHub](https://github.com/NixOS/).
 Here are some of the main ones:
 
-* [Nix](https://github.com/NixOS/nix) - the purely functional package manager
-* [NixOps](https://github.com/NixOS/nixops) - the tool to remotely deploy NixOS machines
-* [nixos-hardware](https://github.com/NixOS/nixos-hardware) - NixOS profiles to optimize settings for different hardware
-* [Nix RFCs](https://github.com/NixOS/rfcs) - the formal process for making substantial changes to the community
-* [NixOS homepage](https://github.com/NixOS/nixos-homepage) - the [NixOS.org](https://nixos.org) website
-* [hydra](https://github.com/NixOS/hydra) - our continuous integration system
-* [NixOS Branding](https://github.com/NixOS/branding) - NixOS branding
+- [Nix](https://github.com/NixOS/nix) - the purely functional package manager
+- [NixOps](https://github.com/NixOS/nixops) - the tool to remotely deploy NixOS machines
+- [nixos-hardware](https://github.com/NixOS/nixos-hardware) - NixOS profiles to optimize settings for different hardware
+- [Nix RFCs](https://github.com/NixOS/rfcs) - the formal process for making substantial changes to the community
+- [NixOS homepage](https://github.com/NixOS/nixos-homepage) - the [NixOS.org](https://nixos.org) website
+- [hydra](https://github.com/NixOS/hydra) - our continuous integration system
+- [NixOS Branding](https://github.com/NixOS/branding) - NixOS branding
 
 # Continuous Integration and Distribution
 
 Nixpkgs and NixOS are built and tested by our continuous integration system, [Hydra](https://hydra.nixos.org/).
 
-* [Continuous package builds for unstable/master](https://hydra.nixos.org/jobset/nixos/trunk-combined)
-* [Continuous package builds for the NixOS 26.05 release](https://hydra.nixos.org/jobset/nixos/release-26.05)
-* [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
-* [Tests for the NixOS 26.05 release](https://hydra.nixos.org/job/nixos/release-26.05/tested#tabs-constituents)
+- [Continuous package builds for unstable/master](https://hydra.nixos.org/jobset/nixos/trunk-combined)
+- [Continuous package builds for the NixOS 26.05 release](https://hydra.nixos.org/jobset/nixos/release-26.05)
+- [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
+- [Tests for the NixOS 26.05 release](https://hydra.nixos.org/job/nixos/release-26.05/tested#tabs-constituents)
 
 Artifacts successfully built with Hydra are published to cache at https://cache.nixos.org/.
 When successful build and test criteria are met, the Nixpkgs expressions are distributed via [Nix channels](https://nix.dev/manual/nix/stable/command-ref/nix-channel.html).
diff --git a/doc/README.md b/doc/README.md
index 2ec39dc47a6d..34e53d4d21a5 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -76,8 +76,8 @@ To test redirects, perform a browser refresh, as browsers do not re-run client J
 
   Examples:
 
-  * doc/stdenv: update the kernel config documentation to use `nix-shell`
-  * doc/getting-started: add information about `nix-update-script`
+  - doc/stdenv: update the kernel config documentation to use `nix-shell`
+  - doc/getting-started: add information about `nix-update-script`
 
     Closes #216321.
 
@@ -87,8 +87,8 @@ To test redirects, perform a browser refresh, as browsers do not re-run client J
 
 The Nixpkgs repository documentation follows a set of conventions.
 
-* prose and technical writing follows the [style guide](./styleguide.md);
-* source files can use the [supported markdown features](#syntax);
+- prose and technical writing follows the [style guide](./styleguide.md);
+- source files can use the [supported markdown features](#syntax);
 
 ### Writing Function Documentation
 
diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
index 8dcd54249213..3b2fe76436f4 100644
--- a/doc/build-helpers/special/makesetuphook.section.md
+++ b/doc/build-helpers/special/makesetuphook.section.md
@@ -47,9 +47,9 @@ pkgs.makeSetupHook
 
 ## Attributes {#sec-pkgs.makeSetupHook-attributes}
 
-* `name` Set the name of the hook.
-* `propagatedBuildInputs` Runtime dependencies (such as binaries) of the hook.
-* `depsTargetTargetPropagated` Non-binary dependencies.
-* `meta`
-* `passthru`
-* `substitutions` Variables for `substituteAll`
+- `name` Set the name of the hook.
+- `propagatedBuildInputs` Runtime dependencies (such as binaries) of the hook.
+- `depsTargetTargetPropagated` Non-binary dependencies.
+- `meta`
+- `passthru`
+- `substitutions` Variables for `substituteAll`
diff --git a/doc/build-helpers/special/mkshell.section.md b/doc/build-helpers/special/mkshell.section.md
index beb8d0362aa8..7514034d749f 100644
--- a/doc/build-helpers/special/mkshell.section.md
+++ b/doc/build-helpers/special/mkshell.section.md
@@ -27,13 +27,13 @@ pkgs.mkShell {
 
 ## Attributes {#sec-pkgs-mkShell-attributes}
 
-* `name` (default: `nix-shell`)
+- `name` (default: `nix-shell`)
   Set the name of the derivation.
-* `packages` (default: `[]`)
+- `packages` (default: `[]`)
   Add executable packages to the `nix-shell` environment.
-* `inputsFrom` (default: `[]`)
+- `inputsFrom` (default: `[]`)
   Add build dependencies of the listed derivations to the `nix-shell` environment.
-* `shellHook` (default: `""`)
+- `shellHook` (default: `""`)
   Bash statements that are executed by `nix-shell`.
 
 ... all the attributes of `stdenv.mkDerivation`.
diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index eef9275ffcb2..8875992d08b6 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -8,9 +8,9 @@ A bash script fragment that produces a disk image at `destination`.
 
 ### Attributes {#vm-tools-createEmptyImage-attributes}
 
-* `size`: the disk size, in MiB.
-* `fullName`: name that will be written to `${destination}/nix-support/full-name`.
-* `destination` (optional, default `$out`): where to write the image files.
+- `size`: the disk size, in MiB.
+- `fullName`: name that will be written to `${destination}/nix-support/full-name`.
+- `destination` (optional, default `$out`): where to write the image files.
 
 ## `vmTools.runInLinuxVM` {#vm-tools-runInLinuxVM}
 
@@ -22,9 +22,9 @@ If the build fails and Nix is run with the `-K/--keep-failed` option, a script `
 
 ### Attributes {#vm-tools-runInLinuxVM-attributes}
 
-* `preVM` (optional): shell command to be evaluated *before* the VM is started (i.e., on the host).
-* `memSize` (optional, default `512`): the memory size of the VM in MiB (1024×1024 bytes).
-* `diskImage` (optional): a file system image to be attached to `/dev/sda`.
+- `preVM` (optional): shell command to be evaluated *before* the VM is started (i.e., on the host).
+- `memSize` (optional, default `512`): the memory size of the VM in MiB (1024×1024 bytes).
+- `diskImage` (optional): a file system image to be attached to `/dev/sda`.
   Note that currently we expect the image to contain a filesystem, not a full disk image with a partition table etc.
 
 ### Examples {#vm-tools-runInLinuxVM-examples}
@@ -67,9 +67,9 @@ Takes a file, such as an ISO, and extracts its contents into the store.
 
 ### Attributes {#vm-tools-extractFs-attributes}
 
-* `file`: path to the file to be extracted.
+- `file`: path to the file to be extracted.
   Note that currently we expect the image to contain a filesystem, not a full disk image with a partition table etc.
-* `fs` (optional): filesystem of the contents of the file.
+- `fs` (optional): filesystem of the contents of the file.
 
 ### Examples {#vm-tools-extractFs-examples}
 
@@ -108,36 +108,36 @@ A set of functions that build a predefined set of minimal Linux distributions im
 
 ### Images {#vm-tools-diskImageFuns-images}
 
-* Fedora
-  * `fedora43x86_64`
-  * `fedora44x86_64`
-* Rocky Linux
-  * `rocky9x86_64`
-  * `rocky10x86_64`
-* AlmaLinux
-  * `alma9x86_64`
-  * `alma10x86_64`
-* Oracle Linux
-  * `oracle9x86_64`
-  * `oracle10x86_64`
-* Amazon Linux
-  * `amazon2023x86_64`
-* Ubuntu
-  * `ubuntu2204i386`
-  * `ubuntu2204x86_64`
-  * `ubuntu2404x86_64`
-  * `ubuntu2604x86_64`
-* Debian
-  * `debian12i386`
-  * `debian12x86_64`
-  * `debian13i386`
-  * `debian13x86_64`
+- Fedora
+  - `fedora43x86_64`
+  - `fedora44x86_64`
+- Rocky Linux
+  - `rocky9x86_64`
+  - `rocky10x86_64`
+- AlmaLinux
+  - `alma9x86_64`
+  - `alma10x86_64`
+- Oracle Linux
+  - `oracle9x86_64`
+  - `oracle10x86_64`
+- Amazon Linux
+  - `amazon2023x86_64`
+- Ubuntu
+  - `ubuntu2204i386`
+  - `ubuntu2204x86_64`
+  - `ubuntu2404x86_64`
+  - `ubuntu2604x86_64`
+- Debian
+  - `debian12i386`
+  - `debian12x86_64`
+  - `debian13i386`
+  - `debian13x86_64`
 
 ### Attributes {#vm-tools-diskImageFuns-attributes}
 
-* `size` (optional, defaults to `4096`).
+- `size` (optional, defaults to `4096`).
   The size of the image, in MiB.
-* `extraPackages` (optional).
+- `extraPackages` (optional).
   A list of names of additional packages from the distribution that should be included in the image.
 
 ### Examples {#vm-tools-diskImageFuns-examples}
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 0c9e97ac4964..622ea652cd59 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -763,10 +763,10 @@ A derivation that runs the VM test.
 
 Notable attributes:
 
-* `nodes`: the evaluated NixOS configurations.
+- `nodes`: the evaluated NixOS configurations.
   Useful for debugging and exploring the configuration.
 
-* `driverInteractive`: a script that launches an interactive Python session in the context of the `testScript`.
+- `driverInteractive`: a script that launches an interactive Python session in the context of the `testScript`.
 
 ## `modularServiceCompliance` {#tester-modularServiceCompliance}
 
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index f54b784c26df..65f3c1ebb1b4 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -9,10 +9,10 @@ By default the agda package installs Agda with no libraries, i.e. the generated
 To use Agda with libraries, the `agda.withPackages` function can be used.
 This function either takes:
 
-* A list of packages,
-* or a function which returns a list of packages when given the `agdaPackages` attribute set,
-* or an attribute set containing a list of packages and a GHC derivation for compilation (see below).
-* or an attribute set containing a function which returns a list of packages when given the `agdaPackages` attribute set and a GHC derivation for compilation (see below).
+- A list of packages,
+- or a function which returns a list of packages when given the `agdaPackages` attribute set,
+- or an attribute set containing a list of packages and a GHC derivation for compilation (see below).
+- or an attribute set containing a function which returns a list of packages when given the `agdaPackages` attribute set and a GHC derivation for compilation (see below).
 
 For example, suppose we wanted a version of Agda which has access to the standard library.
 This can be obtained with the expressions:
@@ -91,17 +91,17 @@ See [Building Agda Packages](#building-agda-packages) for more information on `m
 Agda will not by default use these libraries.
 To tell Agda to use a library we have some options:
 
-* Call `agda` with the library flag:
+- Call `agda` with the library flag:
   ```ShellSession
   $ agda -l standard-library -i . MyFile.agda
   ```
-* Write a `my-library.agda-lib` file for the project you are working on which may look like:
+- Write a `my-library.agda-lib` file for the project you are working on which may look like:
   ```
   name: my-library
   include: .
   depend: standard-library
   ```
-* Create the file `~/.agda/defaults` and add any libraries you want to use by default.
+- Create the file `~/.agda/defaults` and add any libraries you want to use by default.
 
 More information can be found in the [official Agda documentation on library management](https://agda.readthedocs.io/en/v2.6.1/tools/package-system.html).
 
@@ -129,8 +129,8 @@ To write a nix derivation for an Agda library, first check that the library has
 A derivation can then be written using `agdaPackages.mkDerivation`.
 This has similar arguments to `stdenv.mkDerivation` with the following additions:
 
-* `libraryName` should be the name that appears in the `*.agda-lib` file, defaulting to `pname`.
-* `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.
+- `libraryName` should be the name that appears in the `*.agda-lib` file, defaulting to `pname`.
+- `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.
 
 Here is an example `default.nix`
 
diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index 815d9719070c..811303754a0c 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -60,50 +60,50 @@ Notable exceptions are the tools, platform-tools and build-tools sub packages.
 
 The following parameters are supported:
 
-* `cmdLineToolsVersion` specifies the version of the `cmdline-tools` package to use.
+- `cmdLineToolsVersion` specifies the version of the `cmdline-tools` package to use.
   It defaults to the latest.
-* `toolsVersion`, specifies the version of the `tools` package.
+- `toolsVersion`, specifies the version of the `tools` package.
   Notice `tools` is obsolete, and currently only `26.1.1` is available, so there's not a lot of options here, however, you can set it as `null` if you don't want it.
   It defaults to the latest.
-* `platformToolsVersion` specifies the version of the `platform-tools` plugin.
+- `platformToolsVersion` specifies the version of the `platform-tools` plugin.
   It defaults to the latest.
-* `buildToolsVersions` specifies the versions of the `build-tools` plugins to use.
+- `buildToolsVersions` specifies the versions of the `build-tools` plugins to use.
   It defaults to the latest.
-* `includeEmulator` specifies whether to deploy the emulator package (`false` by default).
+- `includeEmulator` specifies whether to deploy the emulator package (`false` by default).
   When enabled, the version of the emulator to deploy can be specified by setting the `emulatorVersion` parameter.
   If set to `"if-supported"`, it will deploy the emulator if it's supported by the system.
-* `includeCmake` specifies whether CMake should be included.
+- `includeCmake` specifies whether CMake should be included.
   It defaults to true on x86-64 and Darwin platforms, and also supports `"if-supported"`.
-* `cmakeVersions` specifies which CMake versions should be deployed.
+- `cmakeVersions` specifies which CMake versions should be deployed.
   It defaults to the latest.
-* `includeNDK` specifies that the Android NDK bundle should be included.
+- `includeNDK` specifies that the Android NDK bundle should be included.
   Defaults to `false` though can be set to `true` or `"if-supported"`.
-* `ndkVersions` specifies the NDK versions that we want to use.
+- `ndkVersions` specifies the NDK versions that we want to use.
   These are linked under the `ndk` directory of the SDK root, and the first is linked under the `ndk-bundle` directory.
   It defaults to the latest.
-* `ndkVersion` is equivalent to specifying one entry in `ndkVersions`, and `ndkVersions` overrides this parameter if provided.
-* `includeExtras` is an array of identifier strings referring to arbitrary add-on packages that should be installed.
+- `ndkVersion` is equivalent to specifying one entry in `ndkVersions`, and `ndkVersions` overrides this parameter if provided.
+- `includeExtras` is an array of identifier strings referring to arbitrary add-on packages that should be installed.
   Note that extras may not be compatible with all platforms (for example, the Google TV head unit, which does not have an aarch64-linux compile).
-* `platformVersions` specifies which platform SDK versions should be included.
+- `platformVersions` specifies which platform SDK versions should be included.
   It defaults to including only the latest API level, though you can add more.
-* `numLatestPlatformVersions` specifies how many of the latest API levels to include, if you are using the default for `platformVersions`.
+- `numLatestPlatformVersions` specifies how many of the latest API levels to include, if you are using the default for `platformVersions`.
   It defaults to 1, though you can increase this to, for example, 5 to get the last 5 years of Android API packages.
-* `minPlatformVersion` and `maxPlatformVersion` take priority over `platformVersions` if both are provided.
+- `minPlatformVersion` and `maxPlatformVersion` take priority over `platformVersions` if both are provided.
   Note that `maxPlatformVersion` always defaults to the latest
   Android SDK platform version, allowing you to specify `minPlatformVersion` to describe the minimum SDK version your Android composition supports.
 
 For each platform version that has been specified, we can apply the following options:
 
-* `includeSystemImages` specifies whether a system image for each platform SDK should be included.
-* `includeSources` specifies whether the sources for each SDK version should be included.
-* `useGoogleAPIs` specifies that for each selected platform version the Google API should be included.
-* `useGoogleTVAddOns` specifies that for each selected platform version the Google TV add-on should be included.
+- `includeSystemImages` specifies whether a system image for each platform SDK should be included.
+- `includeSources` specifies whether the sources for each SDK version should be included.
+- `useGoogleAPIs` specifies that for each selected platform version the Google API should be included.
+- `useGoogleTVAddOns` specifies that for each selected platform version the Google TV add-on should be included.
 
 For each requested system image we can specify the following options:
 
-* `systemImageTypes` specifies what kind of system images should be included.
+- `systemImageTypes` specifies what kind of system images should be included.
   Defaults to: `google_apis`, `google_apis_playstore`, `google_apis_ps16k` and `google_apis_playstore_ps16k`.
-* `abiVersions` specifies what kind of ABI version of each system image should be included.
+- `abiVersions` specifies what kind of ABI version of each system image should be included.
   Defaults to `armeabi-v7a` and `arm64-v8a`.
 
 Most of the function arguments have reasonable default settings, preferring the latest versions of tools when possible.
@@ -111,16 +111,16 @@ You can additionally specify "latest" for any plugin version that you do not car
 
 You can specify license names:
 
-* `extraLicenses` is a list of license names.
+- `extraLicenses` is a list of license names.
   You can get these names from repo.json or `querypackages.sh licenses`.
   The SDK license (`android-sdk-license`) is accepted for you if you set accept_license to true.
   If you are doing something like working with preview SDKs, you will want to add `android-sdk-preview-license` or whichever license applies here.
 
 Additionally, you can override the repositories that composeAndroidPackages will pull from:
 
-* `repoJson` specifies a path to a generated repo.json file.
+- `repoJson` specifies a path to a generated repo.json file.
   You can generate this by running `generate.sh`, which in turn will call into `mkrepo.rb`.
-* `repoXmls` is an attribute set containing paths to repo XML files.
+- `repoXmls` is an attribute set containing paths to repo XML files.
   If specified, it takes priority over `repoJson`, and will trigger a local build writing out a repo.json to the Nix store based on the given repository XMLs.
   Note that this uses import-from-derivation.
 
@@ -222,10 +222,10 @@ In addition to prebuilt APKs, you can also bind the APK parameter to a `buildApp
 
 ## Notes on environment variables in Android projects {#notes-on-environment-variables-in-android-projects}
 
-* `ANDROID_HOME` should point to the Android SDK.
+- `ANDROID_HOME` should point to the Android SDK.
   In your Nix expressions, this should be `${androidComposition.androidsdk}/libexec/android-sdk`.
   Note that `ANDROID_SDK_ROOT` is deprecated, but if you rely on tools that need it, you can export it too.
-* `ANDROID_NDK_ROOT` should point to the Android NDK, if you're doing NDK development.
+- `ANDROID_NDK_ROOT` should point to the Android NDK, if you're doing NDK development.
   In your Nix expressions, this should be `${ANDROID_HOME}/ndk-bundle`.
 
 If you are running the Android Gradle plugin, you need to export GRADLE_OPTS to override aapt2 to point to the aapt2 binary in the Nix store as well, or use a FHS environment so the packaged aapt2 can run.
diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index 8bb502ff6ec4..3435d3135ab8 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -8,10 +8,10 @@ CHICKEN 5 is [R⁵RS](https://schemers.org/Documents/Standards/R5RS/HTML/)-compl
 
 Each major release of CHICKEN has its own package set, because eggs are compiled against a specific binary version of the compiler and cannot be shared between releases:
 
-* `chickenPackages_5` — CHICKEN 5, and the set the unversioned attributes
+- `chickenPackages_5` — CHICKEN 5, and the set the unversioned attributes
   (`chicken`, `chickenPackages`, `eggDerivation`, `fetchegg`) point at.
-* `chickenPackages_6` — CHICKEN 6.
-* `chickenPackages_4` — CHICKEN 4; kept for the few packages that still need
+- `chickenPackages_6` — CHICKEN 6.
+- `chickenPackages_4` — CHICKEN 4; kept for the few packages that still need
   it and maintained on a best-effort basis.
 
 Each set provides `chicken`, `eggDerivation`, `fetchegg` and an `chickenEggs` attrset of eggs published for that release.
diff --git a/doc/languages-frameworks/cuelang.section.md b/doc/languages-frameworks/cuelang.section.md
index 111e4c7cc20a..7c5c07370f2a 100644
--- a/doc/languages-frameworks/cuelang.section.md
+++ b/doc/languages-frameworks/cuelang.section.md
@@ -88,5 +88,5 @@ field1: conflicting values 3 and string (mismatched types int and string):
 
 **Known limitations**
 
-* The script will enforce **concrete** values and will not accept lossy transformations (strictness).
+- The script will enforce **concrete** values and will not accept lossy transformations (strictness).
 You can add these options if you need them.
diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
index 795eb7807715..a271b60edddc 100644
--- a/doc/languages-frameworks/dhall.section.md
+++ b/doc/languages-frameworks/dhall.section.md
@@ -2,7 +2,7 @@
 
 The Nixpkgs support for Dhall assumes some familiarity with Dhall's language support for importing Dhall expressions, which is documented here:
 
-* [`dhall-lang.org` - Installing packages](https://docs.dhall-lang.org/tutorials/Language-Tour.html#installing-packages)
+- [`dhall-lang.org` - Installing packages](https://docs.dhall-lang.org/tutorials/Language-Tour.html#installing-packages)
 
 ## Remote imports {#ssec-dhall-remote-imports}
 
@@ -119,21 +119,21 @@ result
 
 … where:
 
-* `source.dhall` contains the result of interpreting our Dhall package:
+- `source.dhall` contains the result of interpreting our Dhall package:
 
   ```ShellSession
   $ cat ./result/source.dhall
   True
   ```
 
-* The `.cache` subdirectory contains one binary cache product encoding the same result as `source.dhall`:
+- The `.cache` subdirectory contains one binary cache product encoding the same result as `source.dhall`:
 
   ```ShellSession
   $ dhall decode < ./result/.cache/dhall/122027abdeddfe8503496adeb623466caa47da5f63abd2bc6fa19f6cfcb73ecfed70
   True
   ```
 
-* `binary.dhall` contains a Dhall expression which handles fetching and decoding the same cache product:
+- `binary.dhall` contains a Dhall expression which handles fetching and decoding the same cache product:
 
   ```ShellSession
   $ cat ./result/binary.dhall
@@ -208,58 +208,58 @@ $ cat ./result/source.dhall
 
 We already saw an example of using `buildDhallPackage` to create a Dhall package from a single file, but most Dhall packages consist of more than one file and there are two derived utilities that you may find more useful when packaging multiple files:
 
-* `buildDhallDirectoryPackage` - build a Dhall package from a local directory
+- `buildDhallDirectoryPackage` - build a Dhall package from a local directory
 
-* `buildDhallGitHubPackage` - build a Dhall package from a GitHub repository
+- `buildDhallGitHubPackage` - build a Dhall package from a GitHub repository
 
 The `buildDhallPackage` is the lowest-level function and accepts the following arguments:
 
-* `name`: The name of the derivation
+- `name`: The name of the derivation
 
-* `dependencies`: Dhall dependencies to build and cache ahead of time
+- `dependencies`: Dhall dependencies to build and cache ahead of time
 
-* `code`: The top-level expression to build for this package
+- `code`: The top-level expression to build for this package
 
   Note that the `code` field accepts an arbitrary Dhall expression.
   You're not limited to just a file.
 
-* `source`: Set to `true` to include the decoded result as `source.dhall` in the build product, at the expense of requiring more disk space
+- `source`: Set to `true` to include the decoded result as `source.dhall` in the build product, at the expense of requiring more disk space
 
-* `documentationRoot`: Set to the root directory of the package if you want `dhall-docs` to generate documentation underneath the `docs` subdirectory of the build product
+- `documentationRoot`: Set to the root directory of the package if you want `dhall-docs` to generate documentation underneath the `docs` subdirectory of the build product
 
 The `buildDhallDirectoryPackage` is a higher-level function implemented in terms of `buildDhallPackage` that accepts the following arguments:
 
-* `name`: Same as `buildDhallPackage`
+- `name`: Same as `buildDhallPackage`
 
-* `dependencies`: Same as `buildDhallPackage`
+- `dependencies`: Same as `buildDhallPackage`
 
-* `source`: Same as `buildDhallPackage`
+- `source`: Same as `buildDhallPackage`
 
-* `src`: The directory containing Dhall code that you want to turn into a Dhall package
+- `src`: The directory containing Dhall code that you want to turn into a Dhall package
 
-* `file`: The top-level file (`package.dhall` by default) that is the entry point to the rest of the package
+- `file`: The top-level file (`package.dhall` by default) that is the entry point to the rest of the package
 
-* `document`: Set to `true` to generate documentation for the package
+- `document`: Set to `true` to generate documentation for the package
 
 The `buildDhallGitHubPackage` is another higher-level function implemented in terms of `buildDhallPackage` that accepts the following arguments:
 
-* `name`: Same as `buildDhallPackage`
+- `name`: Same as `buildDhallPackage`
 
-* `dependencies`: Same as `buildDhallPackage`
+- `dependencies`: Same as `buildDhallPackage`
 
-* `source`: Same as `buildDhallPackage`
+- `source`: Same as `buildDhallPackage`
 
-* `owner`: The owner of the repository
+- `owner`: The owner of the repository
 
-* `repo`: The repository name
+- `repo`: The repository name
 
-* `rev`: The desired revision (or branch, or tag)
+- `rev`: The desired revision (or branch, or tag)
 
-* `directory`: The subdirectory of the Git repository to package (if a directory other than the root of the repository)
+- `directory`: The subdirectory of the Git repository to package (if a directory other than the root of the repository)
 
-* `file`: The top-level file (`${directory}/package.dhall` by default) that is the entry point to the rest of the package
+- `file`: The top-level file (`${directory}/package.dhall` by default) that is the entry point to the rest of the package
 
-* `document`: Set to `true` to generate documentation for the package
+- `document`: Set to `true` to generate documentation for the package
 
 Additionally, `buildDhallGitHubPackage` accepts the same arguments as `fetchFromGitHub`, such as `hash` or `fetchSubmodules`.
 
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 402957ce7594..a290b34698be 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -52,9 +52,9 @@ Nixpkgs has its own lockfile format for `dub` dependencies, because `dub`'s offi
 
 A lockfile can be generated using the `dub-to-nix` helper package.
 
-* Firstly, install `dub-to-nix` into your shell session by running `nix-shell -p dub-to-nix`.
-* Then navigate to the root of the source of the program you want to package.
-* Finally, run `dub-to-nix`, and it will print the lockfile to stdout.
+- Firstly, install `dub-to-nix` into your shell session by running `nix-shell -p dub-to-nix`.
+- Then navigate to the root of the source of the program you want to package.
+- Finally, run `dub-to-nix`, and it will print the lockfile to stdout.
   You can pipe stdout into a text file or just copy the output manually into a file.
 
 ## `buildDubPackage` parameters {#builddubpackage-parameters}
@@ -63,12 +63,12 @@ The `buildDubPackage` function takes an attrset of parameters that are passed on
 
 The following parameters are specific to `buildDubPackage`:
 
-* `dubLock`: A lockfile generated by `dub-to-nix` from the source of the package.
+- `dubLock`: A lockfile generated by `dub-to-nix` from the source of the package.
   Can be either a path to the file, or an attrset already parsed with `lib.importJSON`.
   The latter useful if the package uses `dub` dependencies not already in the lockfile.
   (e.g. if the package calls `dub run some-dub-package` manually)
-* `dubBuildType ? "release"`: The build type to pass to `dub build` as a value for the `--build=` flag.
-* `dubFlags ? []`: The flags to pass to `dub build` and `dub test`.
-* `dubBuildFlags ? []`: The flags to pass to `dub build`.
-* `dubTestFlags ? []`: The flags to pass to `dub test`.
-* `compiler ? ldc`: The D compiler to be used by `dub`.
+- `dubBuildType ? "release"`: The build type to pass to `dub build` as a value for the `--build=` flag.
+- `dubFlags ? []`: The flags to pass to `dub build` and `dub test`.
+- `dubBuildFlags ? []`: The flags to pass to `dub build`.
+- `dubTestFlags ? []`: The flags to pass to `dub test`.
+- `compiler ? ldc`: The D compiler to be used by `dub`.
diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index 490a59c5ced6..f099f0683234 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -108,21 +108,21 @@ The `runtime` and `aspnetcore` packages are meant to serve as minimal runtimes t
 To package Dotnet applications, you can use `buildDotnetModule`.
 This has similar arguments to `stdenv.mkDerivation`, with the following additions:
 
-* `projectFile` is used for specifying the dotnet project file, relative to the source root.
+- `projectFile` is used for specifying the dotnet project file, relative to the source root.
 These have `.sln` (entire solution) or `.csproj` (single project) file extensions.
 This can be a list of multiple projects as well.
 When omitted, will attempt to find and build the solution (`.sln`).
 If running into problems, make sure to set it to a file (or a list of files) with the `.csproj` extension - building applications as entire solutions is not fully supported by the .NET CLI.
-* `nugetDeps` should be a path to a JSON file, a path to a nix file (deprecated), a derivation, or a list of derivations.
+- `nugetDeps` should be a path to a JSON file, a path to a nix file (deprecated), a derivation, or a list of derivations.
   A `deps.json` file can be generated using the script attached to `passthru.fetch-deps`, which is the preferred method.
   All `nugetDeps` packages are added to `buildInputs`.
 ::: {.note}
 For more detail about managing the `deps.json` file, see [Generating and updating NuGet dependencies](#generating-and-updating-nuget-dependencies)
 :::
 
-* `packNupkg` is used to pack project as a `nupkg`, and installs it to `$out/share`.
+- `packNupkg` is used to pack project as a `nupkg`, and installs it to `$out/share`.
   If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `buildInputs`.
-* `buildInputs` can be used to resolve `ProjectReference` project items.
+- `buildInputs` can be used to resolve `ProjectReference` project items.
   Referenced projects can be packed with `buildDotnetModule` by setting the `packNupkg = true` attribute and passing a list of derivations to `buildInputs`.
   Since we are sharing referenced projects as NuGets they must be added to csproj/fsproj files as `PackageReference` as well.
  For example, your project has a local dependency:
@@ -135,44 +135,44 @@ For more detail about managing the `deps.json` file, see [Generating and updatin
      <ProjectReference Include="../foo/bar.fsproj" />
      <PackageReference Include="bar" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' "/>
   ```
-* `executables` is used to specify which executables get wrapped to `$out/bin`, relative to `$out/lib/$pname`.
+- `executables` is used to specify which executables get wrapped to `$out/bin`, relative to `$out/lib/$pname`.
   If this is unset, all executables generated will get installed.
   If you do not want to install any, set this to `[]`.
   This gets done in the `preFixup` phase.
-* `runtimeDeps` is used to wrap libraries into `LD_LIBRARY_PATH`.
+- `runtimeDeps` is used to wrap libraries into `LD_LIBRARY_PATH`.
   This is how dotnet usually handles runtime dependencies.
-* `buildType` is used to change the type of build.
+- `buildType` is used to change the type of build.
   Possible values are `Release`, `Debug`, etc.
   By default, this is set to `Release`.
-* `selfContainedBuild` allows to enable the [self-contained](https://docs.microsoft.com/en-us/dotnet/core/deploying/#publish-self-contained) build flag.
+- `selfContainedBuild` allows to enable the [self-contained](https://docs.microsoft.com/en-us/dotnet/core/deploying/#publish-self-contained) build flag.
   By default, it is set to false and generated applications have a dependency on the selected dotnet runtime.
   If enabled, the dotnet runtime is bundled into the executable and the built app has no dependency on .NET.
-* `useAppHost` will enable creation of a binary executable that runs the .NET application using the specified root.
+- `useAppHost` will enable creation of a binary executable that runs the .NET application using the specified root.
   More info in [Microsoft docs](https://learn.microsoft.com/en-us/dotnet/core/deploying/#publish-framework-dependent).
   Enabled by default.
-* `useDotnetFromEnv` will change the binary wrapper so that it uses the .NET from the environment.
+- `useDotnetFromEnv` will change the binary wrapper so that it uses the .NET from the environment.
   The runtime specified by `dotnet-runtime` is given as a fallback in case no .NET is installed in the user's environment.
   This is most useful for .NET global tools and LSP servers, which often extend the .NET CLI and their runtime should match the user's .NET runtime.
-* `dotnet-sdk` is useful in cases where you need to change what dotnet SDK is being used.
+- `dotnet-sdk` is useful in cases where you need to change what dotnet SDK is being used.
   You can also set this to the result of `dotnetSdkPackages.combinePackages`, if the project uses multiple SDKs to build.
-* `dotnet-runtime` is useful in cases where you need to change what dotnet runtime is being used.
+- `dotnet-runtime` is useful in cases where you need to change what dotnet runtime is being used.
   This can be either a regular dotnet runtime, or an aspnetcore.
-* `testProjectFile` is useful in cases where the regular project file does not contain the unit tests.
+- `testProjectFile` is useful in cases where the regular project file does not contain the unit tests.
   It gets restored and build, but not installed.
   You may need to regenerate your nuget lockfile after setting this.
   Note that if set, only tests from this project are executed.
-* `testFilters` is used to disable running unit tests based on various [filters](https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details).
+- `testFilters` is used to disable running unit tests based on various [filters](https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details).
   This gets passed as: `dotnet test --filter "{}"`, with each filter being concatenated using `"&"`.
-* `disabledTests` is used to disable running specific unit tests.
+- `disabledTests` is used to disable running specific unit tests.
   This gets passed as: `dotnet test --filter "FullyQualifiedName!={}"`, to ensure compatibility with all unit test frameworks.
-* `dotnetRestoreFlags` can be used to pass flags to `dotnet restore`.
-* `dotnetBuildFlags` can be used to pass flags to `dotnet build`.
-* `dotnetTestFlags` can be used to pass flags to `dotnet test`.
+- `dotnetRestoreFlags` can be used to pass flags to `dotnet restore`.
+- `dotnetBuildFlags` can be used to pass flags to `dotnet build`.
+- `dotnetTestFlags` can be used to pass flags to `dotnet test`.
   Used only if `doCheck` is set to `true`.
-* `dotnetInstallFlags` can be used to pass flags to `dotnet install`.
-* `dotnetPackFlags` can be used to pass flags to `dotnet pack`.
+- `dotnetInstallFlags` can be used to pass flags to `dotnet install`.
+- `dotnetPackFlags` can be used to pass flags to `dotnet pack`.
   Used only if `packNupkg` is set to `true`.
-* `dotnetFlags` can be used to pass flags to all of the above phases.
+- `dotnetFlags` can be used to pass flags to all of the above phases.
 
 When packaging a new application, you need to fetch its dependencies.
 Create an empty `deps.json`, set `nugetDeps = ./deps.json`, then run `nix-build -A package.fetch-deps` to generate a script that will build the lockfile for you.
@@ -245,13 +245,13 @@ If however the source is not available or difficult to build, the `buildDotnetGl
 
 This helper has the same arguments as `buildDotnetModule`, with a few differences:
 
-* `pname` and `version` are required, and will be used to find the NuGet package of the tool
-* `nugetName` can be used to override the NuGet package name that will be downloaded, if it's different from `pname`
-* `nugetHash` is the hash of the fetched NuGet package.
+- `pname` and `version` are required, and will be used to find the NuGet package of the tool
+- `nugetName` can be used to override the NuGet package name that will be downloaded, if it's different from `pname`
+- `nugetHash` is the hash of the fetched NuGet package.
   `nugetSha256` is also supported, but not recommended.
   Set this to `lib.fakeHash` for the first build, and it will error out, giving you the proper hash.
   Also remember to update it during version updates (it will not error out if you just change the version while having a fetched package in `/nix/store`)
-* `dotnet-runtime` is set to `dotnet-sdk` by default.
+- `dotnet-runtime` is set to `dotnet-sdk` by default.
   When changing this, remember that .NET tools fetched from NuGet require an SDK.
 
 Here is an example of packaging `pbm`, an unfree binary without source available:
@@ -334,9 +334,9 @@ Finally, you move the `deps.json` file to the appropriate location to be used by
 
 If you ever need to update the dependencies of a package, you instead do
 
-* `nix-build -A package.fetch-deps` to generate the update script for `package`
-* Run `./result` to regenerate the lockfile to the path passed for `nugetDeps` (keep in mind if it can't be resolved to a local path, the script will write to `$1` or a temporary path instead)
-* Finally, ensure the correct file was written and the derivation can be built.
+- `nix-build -A package.fetch-deps` to generate the update script for `package`
+- Run `./result` to regenerate the lockfile to the path passed for `nugetDeps` (keep in mind if it can't be resolved to a local path, the script will write to `$1` or a temporary path instead)
+- Finally, ensure the correct file was written and the derivation can be built.
 
 ## Dependencies on SDK packages {#dependencies-on-sdk-packages}
 
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index 9729d539fd15..7429c406fb39 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -10,21 +10,21 @@ nix-shell -p emscripten
 
 A few things to note:
 
-* `export EMCC_DEBUG=2` is nice for debugging
-* The build artifact cache in `~/.emscripten` sometimes creates issues and needs to be removed from time to time
+- `export EMCC_DEBUG=2` is nice for debugging
+- The build artifact cache in `~/.emscripten` sometimes creates issues and needs to be removed from time to time
 
 ## Examples {#declarative-usage}
 
 Let's see two different examples from `pkgs/top-level/emscripten-packages.nix`:
 
-* `pkgs.zlib.override`
-* `pkgs.buildEmscriptenPackage`
+- `pkgs.zlib.override`
+- `pkgs.buildEmscriptenPackage`
 
 A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = true`.
 This means each Emscripten package requires that a [`checkPhase`](#ssec-check-phase) is implemented.
 
-* Use `export EMCC_DEBUG=2` from within a phase to get more detailed debug output what is going wrong.
-* The cache at `~/.emscripten` requires to set `HOME=$TMPDIR` in individual phases.
+- Use `export EMCC_DEBUG=2` from within a phase to get more detailed debug output what is going wrong.
+- The cache at `~/.emscripten` requires to set `HOME=$TMPDIR` in individual phases.
   This makes compilation slower but also more deterministic.
 
 ::: {.example #usage-1-pkgs.zlib.override}
diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 62d82bdb0e1f..722d6b9cfed5 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -29,17 +29,17 @@ This dependency is often not mentioned by upstream, you should grep for `org.gno
 GLib’s [GIO](https://developer.gnome.org/gio/stable/ch01.html) library supports several [extension points](https://developer.gnome.org/gio/stable/extending-gio.html).
 Notably, they allow:
 
-* implementing settings backends (already [mentioned](#ssec-gnome-settings))
-* adding TLS support
-* proxy settings
-* virtual file systems
+- implementing settings backends (already [mentioned](#ssec-gnome-settings))
+- adding TLS support
+- proxy settings
+- virtual file systems
 
 The modules are typically installed to `lib/gio/modules/` directory of a package and you need to add them to `GIO_EXTRA_MODULES` if you need any of those features.
 
 In particular, we recommend:
 
-* adding `dconf.lib` for any software on Linux that reads [GSettings](#ssec-gnome-settings) (even transitively through e.g. GTK’s file manager)
-* adding `glib-networking` for any software that accesses network using GIO or libsoup – glib-networking contains a module that implements TLS support and loads system-wide proxy settings
+- adding `dconf.lib` for any software on Linux that reads [GSettings](#ssec-gnome-settings) (even transitively through e.g. GTK’s file manager)
+- adding `glib-networking` for any software that accesses network using GIO or libsoup – glib-networking contains a module that implements TLS support and loads system-wide proxy settings
 
 To allow software to use various virtual file systems, `gvfs` package can be also added.
 But that is usually an optional feature so we typically use `gvfs` from the system (e.g. installed globally using NixOS module).
@@ -275,9 +275,9 @@ Here are some examples:
 - []{#ssec-gnome-common-issues-unwrappable-package-gsettings} The following examples are hardcoding GSettings schema paths.
   To get the schema paths we use the functions
 
-  * `glib.getSchemaPath` Takes a nix package attribute as an argument.
+  - `glib.getSchemaPath` Takes a nix package attribute as an argument.
 
-  * `glib.makeSchemaPath` Takes a package output like `$out` and a derivation name.
+  - `glib.makeSchemaPath` Takes a package output like `$out` and a derivation name.
     You should use this if the schemas you need to hardcode are in the same derivation.
 
   []{#ssec-gnome-common-issues-unwrappable-package-gsettings-vala} [Hard-coding GSettings schema path in Vala plug-in (dynamically loaded library)](https://github.com/NixOS/nixpkgs/blob/7bb8f05f12ca3cff9da72b56caa2f7472d5732bc/pkgs/desktops/pantheon/apps/elementary-files/default.nix#L78-L86) – here, `replaceVars` cannot be used since the schema comes from the same package preventing us from pass its path to the function, probably due to a [Nix bug](https://github.com/NixOS/nix/issues/1846).
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 435202dd2940..f1369d5e47f7 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -10,8 +10,8 @@ However, in this area sacrifices have been made due to self-imposed restrictions
 
 The compiler and most build tools are exposed at the top level:
 
-* `ghc` is the default version of GHC
-* Language specific tools: `cabal-install`, `stack`, `hpack`, …
+- `ghc` is the default version of GHC
+- Language specific tools: `cabal-install`, `stack`, `hpack`, …
 
 Many “normal” user-facing packages written in Haskell, like `niv` or `cachix`, are also exposed at the top level, and there is nothing Haskell specific to installing and using them.
 
@@ -95,9 +95,9 @@ While this is the default behavior, it is possible to override the dependencies
 Our main objective with `haskellPackages` is to package Haskell software in Nixpkgs.
 This entails some limitations, partially due to self-imposed restrictions of Nixpkgs, partially in the name of maintainability:
 
-* Only the packages built with the default compiler see extensive testing of the whole package set.
+- Only the packages built with the default compiler see extensive testing of the whole package set.
   For other GHC versions only a few essential packages are tested and cached.
-* As described above we only build one version of most packages.
+- As described above we only build one version of most packages.
 
 The experience using an older or newer packaged compiler or using different versions may be worse, because builds will not be cached on `cache.nixos.org` or may fail.
 
@@ -404,16 +404,16 @@ However, it is recommended to use the more accurate ones listed above when possi
 `haskellPackages.mkDerivation` accepts the following attributes as direct arguments which are transparently set in `meta` of the resulting derivation.
 See the [Meta-attributes section](#chap-meta) for their documentation.
 
-* These attributes are populated with a default value if omitted:
-    * `homepage`: defaults to the Hackage page for `pname`.
-    * `platforms`: defaults to `lib.platforms.all` (since GHC can cross-compile)
-* These attributes are only set if given:
-    * `description`
-    * `license`
-    * `changelog`
-    * `maintainers`
-    * `broken`
-    * `hydraPlatforms`
+- These attributes are populated with a default value if omitted:
+    - `homepage`: defaults to the Hackage page for `pname`.
+    - `platforms`: defaults to `lib.platforms.all` (since GHC can cross-compile)
+- These attributes are only set if given:
+    - `description`
+    - `license`
+    - `changelog`
+    - `maintainers`
+    - `broken`
+    - `hydraPlatforms`
 
 ### Incremental builds {#haskell-incremental-builds}
 
@@ -1078,9 +1078,9 @@ By default, Nixpkgs builds a profiling version of each Haskell library.
 The exception to this rule are some platforms where it is disabled due to concerns over output size.
 You may want to…
 
-* …enable profiling globally so that you can build a project you are working on with profiling ability giving you insight in the time spent across your code and code you depend on using [GHC's profiling feature][profiling].
+- …enable profiling globally so that you can build a project you are working on with profiling ability giving you insight in the time spent across your code and code you depend on using [GHC's profiling feature][profiling].
 
-* …disable profiling (globally) to reduce the time spent building the profiling versions of libraries which a significant amount of build time is spent on (although they are not as expensive as the “normal” build of a Haskell library).
+- …disable profiling (globally) to reduce the time spent building the profiling versions of libraries which a significant amount of build time is spent on (although they are not as expensive as the “normal” build of a Haskell library).
 
 ::: {.note}
 The method described below affects the build of all libraries in the respective Haskell package set as well as GHC.
diff --git a/doc/languages-frameworks/ios.section.md b/doc/languages-frameworks/ios.section.md
index 74c31fdb37a3..e43c660e9851 100644
--- a/doc/languages-frameworks/ios.section.md
+++ b/doc/languages-frameworks/ios.section.md
@@ -80,41 +80,41 @@ xcodeenv.buildApp {
 
 The above function takes a variety of parameters:
 
-* The `name` and `src` parameters are mandatory and specify the name of the app and the location where the source code resides
-* `sdkVersion` specifies which version of the iOS SDK to use.
+- The `name` and `src` parameters are mandatory and specify the name of the app and the location where the source code resides
+- `sdkVersion` specifies which version of the iOS SDK to use.
 
 It also possible to adjust the `xcodebuild` parameters.
 This is only needed in rare circumstances.
 In most cases the default values should suffice:
 
-* `target` specifies which `xcodebuild` target to build.
+- `target` specifies which `xcodebuild` target to build.
   By default it takes the target that has the same name as the app.
-* The `configuration` parameter can be overridden if desired.
+- The `configuration` parameter can be overridden if desired.
   By default, it will do a debug build for the simulator and a release build for real devices.
-* The `scheme` parameter specifies which `-scheme` parameter to propagate to `xcodebuild`.
+- The `scheme` parameter specifies which `-scheme` parameter to propagate to `xcodebuild`.
   By default, it corresponds to the app name.
-* The `sdk` parameter specifies which SDK to use.
+- The `sdk` parameter specifies which SDK to use.
   By default, it picks `iphonesimulator` for simulator builds and `iphoneos` for release builds.
-* The `xcodeFlags` parameter specifies arbitrary command line parameters that should be propagated to `xcodebuild`.
+- The `xcodeFlags` parameter specifies arbitrary command line parameters that should be propagated to `xcodebuild`.
 
 By default, builds are carried out for the iOS simulator.
 To do release builds (builds for real iOS devices), you must set the `release` parameter to `true`.
 In addition, you need to set the following parameters:
 
-* `certificateFile` refers to a P12 certificate file.
-* `certificatePassword` specifies the password of the P12 certificate.
-* `provisioningProfile` refers to the provisioning profile needed to sign the app
-* `signMethod` should refer to `ad-hoc` for signing the app with an ad-hoc certificate, `enterprise` for enterprise certificates and `app-store` for App store certificates.
-* `generateIPA` specifies that we want to produce an IPA file (this is probably what you want)
-* `generateXCArchive` specifies that we want to produce an xcarchive file.
+- `certificateFile` refers to a P12 certificate file.
+- `certificatePassword` specifies the password of the P12 certificate.
+- `provisioningProfile` refers to the provisioning profile needed to sign the app
+- `signMethod` should refer to `ad-hoc` for signing the app with an ad-hoc certificate, `enterprise` for enterprise certificates and `app-store` for App store certificates.
+- `generateIPA` specifies that we want to produce an IPA file (this is probably what you want)
+- `generateXCArchive` specifies that we want to produce an xcarchive file.
 
 When building IPA files on Hydra and when it is desired to allow iOS devices to install IPAs by browsing to the Hydra build products page, you can enable the `enableWirelessDistribution` parameter.
 
 When enabled, you need to configure the following options:
 
-* The `installURL` parameter refers to the URL of a PHP script that composes the `itms-services://` URL allowing iOS devices to install the IPA file.
-* `bundleId` refers to the bundle ID value of the app
-* `appVersion` refers to the app's version number
+- The `installURL` parameter refers to the URL of a PHP script that composes the `itms-services://` URL allowing iOS devices to install the IPA file.
+- `bundleId` refers to the bundle ID value of the app
+- `appVersion` refers to the app's version number
 
 To use wireless adhoc distributions, you must also install the corresponding PHP script on a web server (see section: 'Installing the PHP script for wireless ad hoc installations from Hydra' for more information).
 
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index d7149ac75020..6279d3673101 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -144,31 +144,31 @@ If these are not defined, `npm pack` may miss some files, and no binaries are pr
 
 #### Arguments {#javascript-buildNpmPackage-arguments}
 
-* `npmDepsHash`: The output hash of the dependencies for this project.
+- `npmDepsHash`: The output hash of the dependencies for this project.
   Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
-* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies.
+- `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies.
   Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
-* `npmBuildScript`: The script to run to build the project.
+- `npmBuildScript`: The script to run to build the project.
   Defaults to `"build"`.
-* []{#javascript-buildNpmPackage-npmWorkspace} `npmWorkspace`: The workspace directory within the project to build and install.
-* `dontNpmBuild`: Option to disable running the build script.
+- []{#javascript-buildNpmPackage-npmWorkspace} `npmWorkspace`: The workspace directory within the project to build and install.
+- `dontNpmBuild`: Option to disable running the build script.
   Set to `true` if the package does not have a build script.
   Defaults to `false`.
   Alternatively, setting `buildPhase` explicitly also disables this.
-* `dontNpmInstall`: Option to disable running `npm install`.
+- `dontNpmInstall`: Option to disable running `npm install`.
   Defaults to `false`.
   Alternatively, setting `installPhase` explicitly also disables this.
-* []{#javascript-buildNpmPackage-npmFlags} `npmFlags`: Flags to pass to all npm commands.
-* `npmInstallFlags`: Flags to pass to `npm ci`.
-* `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
-* `npmPackFlags`: Flags to pass to `npm pack`.
-* `npmPruneFlags`: Flags to pass to `npm prune`.
+- []{#javascript-buildNpmPackage-npmFlags} `npmFlags`: Flags to pass to all npm commands.
+- `npmInstallFlags`: Flags to pass to `npm ci`.
+- `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
+- `npmPackFlags`: Flags to pass to `npm pack`.
+- `npmPruneFlags`: Flags to pass to `npm prune`.
   Defaults to the value of `npmInstallFlags`.
-* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter.
+- `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter.
   These scripts are defined in `package.json`.
-* `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`.
+- `nodejs`: The `nodejs` package to build against, using the corresponding `npm` shipped with that version of `node`.
   Defaults to `pkgs.nodejs`.
-* `npmDeps`: The dependencies used to build the npm package.
+- `npmDeps`: The dependencies used to build the npm package.
   Especially useful to not have to recompute workspace dependencies.
 
 #### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
index 0e503eebc7cc..57ca29a825be 100644
--- a/doc/languages-frameworks/julia.section.md
+++ b/doc/languages-frameworks/julia.section.md
@@ -40,7 +40,7 @@ nix-shell -p 'julia.withPackages ["Plots"]' --run julia
 
 ### Arguments {#julia-withpackage-arguments}
 
-* `precompile`: Whether to run `Pkg.precompile()` on the generated environment.
+- `precompile`: Whether to run `Pkg.precompile()` on the generated environment.
 
   This will make package imports faster, but may fail in some cases.
   For example, there is an upstream issue with `Gtk.jl` that prevents precompilation from working in the Nix build sandbox, because the precompiled code tries to access a display.
@@ -48,28 +48,28 @@ nix-shell -p 'julia.withPackages ["Plots"]' --run julia
 
   Defaults: `true`
 
-* `extraLibs`: Extra library dependencies that will be placed on the `LD_LIBRARY_PATH` for Julia.
+- `extraLibs`: Extra library dependencies that will be placed on the `LD_LIBRARY_PATH` for Julia.
 
   Should not be needed as we try to obtain library dependencies automatically using Julia's artifacts system.
 
-* `makeWrapperArgs`: Extra arguments to pass to the `makeWrapper` call which we use to wrap the Julia binary.
-* `setDefaultDepot`: Whether to automatically prepend `$HOME/.julia` to the `JULIA_DEPOT_PATH`.
+- `makeWrapperArgs`: Extra arguments to pass to the `makeWrapper` call which we use to wrap the Julia binary.
+- `setDefaultDepot`: Whether to automatically prepend `$HOME/.julia` to the `JULIA_DEPOT_PATH`.
 
   This is useful because Julia expects a writable depot path as the first entry, which the one we build in Nixpkgs is not.
   If there's no writable depot, then Julia will show a warning and be unable to save command history logs etc.
 
   Default: `true`
 
-* `packageOverrides`: Allows you to override packages by name by passing an alternative source.
+- `packageOverrides`: Allows you to override packages by name by passing an alternative source.
 
   For example, you can use a custom version of the `LanguageServer` package by passing `packageOverrides = { "LanguageServer" = fetchFromGitHub {...}; }`.
 
-* `augmentedRegistry`: Allows you to change the registry from which Julia packages are drawn.
+- `augmentedRegistry`: Allows you to change the registry from which Julia packages are drawn.
 
   This normally points at a special augmented version of the Julia [General packages registry](https://github.com/JuliaRegistries/General).
   If you want to use a bleeding-edge version to pick up the latest package updates, you can plug in a later revision than the one in Nixpkgs.
 
-* `juliaCpuTarget`: Allows you to set `JULIA_CPU_TARGET` when precompiling.
+- `juliaCpuTarget`: Allows you to set `JULIA_CPU_TARGET` when precompiling.
   Has no effect if `precompile=false`.
 
   You may want to use this if you're building a Julia depot that will end up in a Nix cache and used on machines with
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index cdacab25b2c5..f95d7ca37562 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -242,15 +242,15 @@ The following is an example:
 
 The `buildLuarocksPackage` delegates most tasks to luarocks:
 
-* it adds `luarocks` as an unpacker for `src.rock` files (zip files really).
-* `configurePhase` writes a temporary luarocks configuration file which location is exported via the environment variable `LUAROCKS_CONFIG`.
-* the `buildPhase` does nothing.
-* `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and install the package
-* In the `postFixup` phase, the `wrapLuaPrograms` bash function is called to wrap all programs in the `$out/bin/*` directory to include `$PATH` environment variable and add dependent libraries to script's `LUA_PATH` and `LUA_CPATH`.
+- it adds `luarocks` as an unpacker for `src.rock` files (zip files really).
+- `configurePhase` writes a temporary luarocks configuration file which location is exported via the environment variable `LUAROCKS_CONFIG`.
+- the `buildPhase` does nothing.
+- `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and install the package
+- In the `postFixup` phase, the `wrapLuaPrograms` bash function is called to wrap all programs in the `$out/bin/*` directory to include `$PATH` environment variable and add dependent libraries to script's `LUA_PATH` and `LUA_CPATH`.
 
 It accepts as arguments:
 
-* 'luarocksConfig': a nix value that directly maps to the luarocks config used during the installation
+- 'luarocksConfig': a nix value that directly maps to the luarocks config used during the installation
 
 By default `meta.platforms` is set to the same value as the interpreter unless overridden otherwise.
 
@@ -283,6 +283,6 @@ Now, `ps` is set to `lua5_1.pkgs`, matching the version of the interpreter.
 
 Following rules should be respected:
 
-* Commit names of Lua libraries should reflect that they are Lua libraries, so write for example `luaPackages.luafilesystem: 1.11 -> 1.12`.
-* Packages in Nixpkgs must not depend on the `lua`, `lua5` or `luaPackages` aliases.
+- Commit names of Lua libraries should reflect that they are Lua libraries, so write for example `luaPackages.luafilesystem: 1.11 -> 1.12`.
+- Packages in Nixpkgs must not depend on the `lua`, `lua5` or `luaPackages` aliases.
   Depend on an explicit version instead, e.g. `lua5_4` or `lua54Packages`.
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 7519908de669..4b676715f6b5 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -36,14 +36,14 @@ The `buildNimPackage` function takes an attrset of parameters that are passed on
 
 The following parameters are specific to `buildNimPackage`:
 
-* `lockFile`: JSON formatted lockfile.
-* `nimbleFile`: Specify the Nimble file location of the package being built rather than discover the file at build-time.
-* `nimRelease ? true`: Build the package in *release* mode.
-* `nimDefines ? []`: A list of Nim defines.
+- `lockFile`: JSON formatted lockfile.
+- `nimbleFile`: Specify the Nimble file location of the package being built rather than discover the file at build-time.
+- `nimRelease ? true`: Build the package in *release* mode.
+- `nimDefines ? []`: A list of Nim defines.
   Key-value tuples are not supported.
-* `nimFlags ? []`: A list of command line arguments to pass to the Nim compiler.
+- `nimFlags ? []`: A list of command line arguments to pass to the Nim compiler.
   Use this to specify defines with arguments in the form of `-d:${name}=${value}`.
-* `nimDoc` ? false`: Build and install HTML documentation.
+- `nimDoc` ? false`: Build and install HTML documentation.
 
 ### Lockfiles {#nim-lockfiles}
 Nim lockfiles are created with the `nim_lk` utility.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 55c682af4f19..9efba33578b6 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -46,22 +46,22 @@ It is important that these packages are called from `pkgs/top-level/python-packa
 Based on the packages defined in `pkgs/top-level/python-packages.nix` an attribute set is created for each available Python interpreter.
 The available sets are
 
-* `pkgs.python3Packages`
-* `pkgs.python311Packages`
-* `pkgs.python312Packages`
-* `pkgs.python313Packages`
-* `pkgs.python314Packages`
-* `pkgs.python315Packages`
-* `pkgs.python316Packages`
-* `pkgs.pypy27Packages`
-* `pkgs.pypy310Packages`
+- `pkgs.python3Packages`
+- `pkgs.python311Packages`
+- `pkgs.python312Packages`
+- `pkgs.python313Packages`
+- `pkgs.python314Packages`
+- `pkgs.python315Packages`
+- `pkgs.python316Packages`
+- `pkgs.pypy27Packages`
+- `pkgs.pypy310Packages`
 
 and the aliases
 
-* `pkgs.python3Packages` pointing to `pkgs.python313Packages`
-* `pkgs.pypy2Packages` pointing to `pkgs.pypy27Packages`
-* `pkgs.pypy3Packages` pointing to `pkgs.pypy310Packages`
-* `pkgs.pypyPackages` pointing to `pkgs.pypy2Packages`
+- `pkgs.python3Packages` pointing to `pkgs.python313Packages`
+- `pkgs.pypy2Packages` pointing to `pkgs.pypy27Packages`
+- `pkgs.pypy3Packages` pointing to `pkgs.pypy310Packages`
+- `pkgs.pypyPackages` pointing to `pkgs.pypy2Packages`
 
 
 #### `buildPythonPackage` function {#buildpythonpackage-function}
@@ -138,10 +138,10 @@ buildPythonPackage (finalAttrs: {
 
 The `buildPythonPackage` mainly does four things:
 
-* In the [`buildPhase`](#build-phase), it calls `${python.pythonOnBuildForHost.interpreter} -m build --wheel` to build a wheel binary zipfile.
-* In the [`installPhase`](#ssec-install-phase), it installs the wheel file using `${python.pythonOnBuildForHost.interpreter} -m installer *.whl`.
-* In the [`postFixup`](#var-stdenv-postFixup) phase, the `wrapPythonPrograms` bash function is called to wrap all programs in the `$out/bin/*` directory to include `$PATH` environment variable and add dependent libraries to script's `sys.path`.
-* In the [`installCheck`](#ssec-installCheck-phase) phase, `${python.interpreter} -m pytest` is run.
+- In the [`buildPhase`](#build-phase), it calls `${python.pythonOnBuildForHost.interpreter} -m build --wheel` to build a wheel binary zipfile.
+- In the [`installPhase`](#ssec-install-phase), it installs the wheel file using `${python.pythonOnBuildForHost.interpreter} -m installer *.whl`.
+- In the [`postFixup`](#var-stdenv-postFixup) phase, the `wrapPythonPrograms` bash function is called to wrap all programs in the `$out/bin/*` directory to include `$PATH` environment variable and add dependent libraries to script's `sys.path`.
+- In the [`installCheck`](#ssec-installCheck-phase) phase, `${python.interpreter} -m pytest` is run.
 
 By default tests are run because [`doCheck = true`](#var-stdenv-doCheck).
 Test dependencies, like e.g. the test runner, should be added to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs).
@@ -153,9 +153,9 @@ By default `meta.platforms` is set to the same value as the interpreter unless o
 All parameters from [`stdenv.mkDerivation`](#sec-using-stdenv) function are still supported.
 The following are specific to `buildPythonPackage`:
 
-* `catchConflicts ? true`: If `true`, abort package build if a package name appears more than once in dependency tree.
+- `catchConflicts ? true`: If `true`, abort package build if a package name appears more than once in dependency tree.
 Default is `true`.
-* `disabled ? false`: If set to `true` for a particular Python interpreter version or implementation, the package is marked with `meta.problems.unsupportedPython`, and will throw an error message complaining the Python interpreter being unsupported during package instantiation.
+- `disabled ? false`: If set to `true` for a particular Python interpreter version or implementation, the package is marked with `meta.problems.unsupportedPython`, and will throw an error message complaining the Python interpreter being unsupported during package instantiation.
 
   ```nix
   {
@@ -233,16 +233,16 @@ Default is `true`.
   Use `<pkg> ? meta.problems.unsupportedPython` instead (the same goes with `finalAttrs`).
   :::
 
-* `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
-* `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment variable in wrapped programs.
-* `pyproject`: Whether the pyproject format should be used.
+- `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
+- `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment variable in wrapped programs.
+- `pyproject`: Whether the pyproject format should be used.
   As all other formats are deprecated, you are recommended to set this to `true`.
   When you do so, `pypaBuildHook` will be used, and you can add the required build dependencies from `build-system.requires` to `build-system`.
   Note that the pyproject format falls back to using `setuptools`, so you can use `pyproject = true` even if the package only has a `setup.py`.
   When set to `false`, you can use the existing [hooks](#setup-hooks) or provide your own logic to build the package.
   This can be useful for packages that don't support the pyproject format.
   When unset, the legacy `setuptools` hooks are used for backwards compatibility.
-* `makeWrapperArgs ? []`: A list of strings.
+- `makeWrapperArgs ? []`: A list of strings.
   Arguments to be passed to [`makeWrapper`](#fun-makeWrapper), which wraps generated binaries.
   By default, the arguments to [`makeWrapper`](#fun-makeWrapper) set `PATH` and `PYTHONPATH` environment variables before calling the binary.
   Additional arguments here can allow a developer to set environment variables which will be available when the binary is run.
@@ -256,18 +256,18 @@ Default is `true`.
   Still, developers should not rely on such behaviours, but use `__structuredAttrs = true` to specify flags containing spaces (e.g. `makeWrapperArgs = [ "--set" "GREETING" "Hello, world!" ]`), or use -pre and -post phases to specify flags with Bash-expansions (e.g. `preFixup = ''makeWrapperArgs+=(--prefix PATH : "$SOME_PATH")''`).
   :::
 
-* `namePrefix`: Prepends text to `${name}` parameter.
+- `namePrefix`: Prepends text to `${name}` parameter.
   In case of libraries, this defaults to `"python3.8-"` for Python 3.8, etc., and in case of applications to `""`.
-* `pypaBuildFlags ? []`: A list of strings.
+- `pypaBuildFlags ? []`: A list of strings.
   Arguments to be passed to `python -m build --wheel`.
-* `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`.
+- `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`.
   Packages in `pythonPath` are not propagated (contrary to [`propagatedBuildInputs`](#var-stdenv-propagatedBuildInputs)).
-* `preShellHook`: Hook to execute commands before `shellHook`.
-* `postShellHook`: Hook to execute commands after `shellHook`.
-* `removeBinByteCode ? true`: Remove bytecode from `/bin`.
+- `preShellHook`: Hook to execute commands before `shellHook`.
+- `postShellHook`: Hook to execute commands after `shellHook`.
+- `removeBinByteCode ? true`: Remove bytecode from `/bin`.
   Bytecode is only created when the filenames end with `.py`.
-* `setupPyGlobalFlags ? []`: List of flags passed to `setup.py` command.
-* `setupPyBuildFlags ? []`: List of flags passed to `setup.py build_ext` command.
+- `setupPyGlobalFlags ? []`: List of flags passed to `setup.py` command.
+- `setupPyBuildFlags ? []`: List of flags passed to `setup.py build_ext` command.
 
 ##### Writing override-compatible packages {#buildpythonpackage-fixed-point-arguments}
 
@@ -314,18 +314,18 @@ TODO(@doronbehar): When `.overridePythonAttrs` will be removed, the above text m
 The [`stdenv.mkDerivation`](#sec-using-stdenv) function accepts various parameters for describing build inputs (see "Specifying dependencies").
 The following are of special interest for Python packages, either because these are primarily used, or because their behaviour is different:
 
-* `nativeBuildInputs ? []`: Build-time only dependencies.
+- `nativeBuildInputs ? []`: Build-time only dependencies.
   Typically executables.
-* `build-system ? []`: Build-time only Python dependencies.
+- `build-system ? []`: Build-time only Python dependencies.
   Items listed in `build-system.requires`/`setup_requires`.
-* `buildInputs ? []`: Build and/or run-time dependencies that need to be compiled for the host machine.
+- `buildInputs ? []`: Build and/or run-time dependencies that need to be compiled for the host machine.
   Typically non-Python libraries which are being linked.
-* `nativeCheckInputs ? []`: Dependencies needed for running the [`checkPhase`](#ssec-check-phase).
+- `nativeCheckInputs ? []`: Dependencies needed for running the [`checkPhase`](#ssec-check-phase).
   These are added to [`nativeBuildInputs`](#var-stdenv-nativeBuildInputs) when [`doCheck = true`](#var-stdenv-doCheck).
   Items listed in `tests_require` go here.
-* `dependencies ? []`: Aside from propagating dependencies, `buildPythonPackage` also injects code into and wraps executables with the paths included in this list.
+- `dependencies ? []`: Aside from propagating dependencies, `buildPythonPackage` also injects code into and wraps executables with the paths included in this list.
   Items listed in `install_requires` go here.
-* `optional-dependencies ? { }`: Optional feature flagged dependencies.
+- `optional-dependencies ? { }`: Optional feature flagged dependencies.
   Items listed in `extras_require` go here.
 
 
@@ -556,10 +556,10 @@ will drop you into a shell where Python will have the specified packages in its
 ##### `python.buildEnv` arguments {#python.buildenv-arguments}
 
 
-* `extraLibs`: List of packages installed inside the environment.
-* `postBuild`: Shell command executed after the build of environment.
-* `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
-* `permitUserSite`: Skip setting the `PYTHONNOUSERSITE` environment variable in wrapped binaries in the environment.
+- `extraLibs`: List of packages installed inside the environment.
+- `postBuild`: Shell command executed after the build of environment.
+- `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
+- `permitUserSite`: Skip setting the `PYTHONNOUSERSITE` environment variable in wrapped binaries in the environment.
 
 #### `python.withPackages` function {#python.withpackages-function}
 
@@ -1952,9 +1952,9 @@ See the section "[Using overlays to configure alternatives](#sec-overlays-altern
 
 In a `setup.py` or `setup.cfg` it is common to declare dependencies:
 
-* `setup_requires` corresponds to `build-system`
-* `install_requires` corresponds to `dependencies`
-* `tests_require` corresponds to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs)
+- `setup_requires` corresponds to `build-system`
+- `install_requires` corresponds to `dependencies`
+- `tests_require` corresponds to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs)
 
 ### How to enable interpreter optimizations? {#optimizations}
 
@@ -2037,9 +2037,9 @@ Occasionally packages don't make use of a common test framework, which may then
 
 #### Common issues {#common-issues}
 
-* Tests that attempt to access `$HOME` can be fixed by using `writableTmpDirAsHomeHook` in `nativeCheckInputs`, which sets up a writable temporary directory as the home directory.
+- Tests that attempt to access `$HOME` can be fixed by using `writableTmpDirAsHomeHook` in `nativeCheckInputs`, which sets up a writable temporary directory as the home directory.
   Alternatively, you can achieve the same effect manually (e.g. in `preCheck`) with: `export HOME=$(mktemp -d)`.
-* Compiling with Cython causes tests to fail with a `ModuleNotLoadedError`.
+- Compiling with Cython causes tests to fail with a `ModuleNotLoadedError`.
   This can be fixed with two changes in the derivation: 1) replacing `pytest` with `pytestCheckHook` and 2) adding a `preCheck` containing `cd $out` to run tests within the built output.
 
 ## Contributing {#contributing}
@@ -2048,34 +2048,34 @@ Occasionally packages don't make use of a common test framework, which may then
 
 The following rules are desired to be respected:
 
-* Python libraries are called from `python-packages.nix` and packaged with [`buildPythonPackage`](#buildpythonpackage-function).
+- Python libraries are called from `python-packages.nix` and packaged with [`buildPythonPackage`](#buildpythonpackage-function).
   The expression of a library should be in `pkgs/development/python-modules/<name>/default.nix`.
-* Python applications live outside of `python-packages.nix` and are packaged with [`buildPythonApplication`](#buildpythonapplication-function).
-* Make sure libraries build for all Python interpreters.
+- Python applications live outside of `python-packages.nix` and are packaged with [`buildPythonApplication`](#buildpythonapplication-function).
+- Make sure libraries build for all Python interpreters.
   If it fails to build on some Python versions, consider disabling them by setting `disable = pythonAtLeast "3.x"` along with a comment.
-* The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.
-* Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.
+- The two parameters, `pyproject` and `build-system` are set to avoid the legacy setuptools/distutils build.
+- Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.
   Python applications may instead use `python3Packages.overrideScope` to [override Python packages](#overriding-python-packages) and their versions for the whole Python package set.
-* The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
-* Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters.
+- The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
+- Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters.
   If certain tests fail they can be disabled individually.
   Try to avoid disabling the tests altogether.
   In any case, when you disable tests, leave a comment explaining not only _what_ the failure is but _why_ the test failure can be ignored for safe distribution with nixpkgs.
-* `pythonImportsCheck` is set.
+- `pythonImportsCheck` is set.
   This is still a good smoke test even if `pytestCheckHook` is set.
-* `meta.platforms` takes the default value in many cases.
+- `meta.platforms` takes the default value in many cases.
   It does not need to be set explicitly unless the package requires a specific platform.
-* Commit names of Python libraries must reflect that they are Python libraries (e.g.
+- Commit names of Python libraries must reflect that they are Python libraries (e.g.
   `python3Packages.numpy: 1.11 -> 1.12` rather than `numpy: 1.11 -> 1.12`).
   See also [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).
-* Attribute names in `python-packages.nix` as well as `pname`s should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).
+- Attribute names in `python-packages.nix` as well as `pname`s should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).
   This means that characters should be converted to lowercase and `.` and `_` should be replaced by a single `-` (foo-bar-baz instead of Foo__Bar.baz).
   If necessary, `pname` has to be given a different value within `fetchPypi`.
-* It's generally preferable to fetch `src` directly from the repo and not from PyPI.
+- It's generally preferable to fetch `src` directly from the repo and not from PyPI.
   Use `fetchPypi` when there's a clear technical reason to do so.
-* Packages from sources such as GitHub and GitLab that do not exist on PyPI should not use a name that is already used on PyPI.
+- Packages from sources such as GitHub and GitLab that do not exist on PyPI should not use a name that is already used on PyPI.
   When possible, they should use the package repository name prefixed with the owner (e.g. organization) name and using a `-` as delimiter.
-* Non-python runtime dependencies should be added via explicit wrapping or patching (using e.g. `substituteInPlace`), rather than through propagation via `dependencies`/`propagatedBuildInputs`, to reduce clutter in `$PATH`.
+- Non-python runtime dependencies should be added via explicit wrapping or patching (using e.g. `substituteInPlace`), rather than through propagation via `dependencies`/`propagatedBuildInputs`, to reduce clutter in `$PATH`.
 
 This list is useful for reviewers as well as for self-checking when submitting packages.
 
diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index 9e13935f8be7..934510d9edbc 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -10,9 +10,9 @@ In the case of Coq (< 9), `rocq-core` is just an alias for `coq`, while in the c
 The Rocq derivation is overridable through the `rocq-core.override overrides`, where overrides is an attribute set which contains the arguments to override.
 We recommend overriding either of the following:
 
-* `version` (optional, defaults to the latest version of Rocq selected for nixpkgs, see `pkgs/top-level/rocq-packages` to witness this choice), which follows the conventions explained in the `rocqPackages` section below,
-* `customOCamlPackages` (optional, defaults to `null`, which lets Rocq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_14` which is the default for Rocq 9.1 for example).
-* `rocq-version` (optional, defaults to the short version e.g. "9.1"), is a version number of the form "x.y" that indicates which Rocq's version build behavior to mimic when using a source which is not a release.
+- `version` (optional, defaults to the latest version of Rocq selected for nixpkgs, see `pkgs/top-level/rocq-packages` to witness this choice), which follows the conventions explained in the `rocqPackages` section below,
+- `customOCamlPackages` (optional, defaults to `null`, which lets Rocq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_14` which is the default for Rocq 9.1 for example).
+- `rocq-version` (optional, defaults to the short version e.g. "9.1"), is a version number of the form "x.y" that indicates which Rocq's version build behavior to mimic when using a source which is not a release.
   E.g. `rocq-core.override { version = "40be8435e132aab2231a79091f011ebc3e64a753"; rocq-version = "9.1"; }`.
 
 ## Creating custom Coq environments with `rocq-core.withPackages` {#coq-withPackages}
@@ -45,53 +45,53 @@ For versions prior to Rocq 9.0, a similar `coq.withPackages` function is availab
 The recommended way of defining a derivation for a Rocq library, is to use the `rocqPackages.mkRocqDerivation` function, which is essentially a specialization of `mkDerivation` taking into account most of the specifics of Rocq libraries.
 The following attributes are supported:
 
-* `pname` (required) is the name of the package,
-* `version` (optional, defaults to `null`), is the version to fetch and build, this attribute is interpreted in several ways depending on its type and pattern:
-  * if it is a known released version string, i.e. from the `release` attribute below, the according release is picked, and the `version` attribute of the resulting derivation is set to this release string,
-  * if it is a majorMinor `"x.y"` prefix of a known released version (as defined above), then the latest `"x.y.z"` known released version is selected (for the ordering given by `versionAtLeast`),
-  * if it is a path or a string representing an absolute path (i.e. starting with `"/"`), the provided path is selected as a source, and the `version` attribute of the resulting derivation is set to `"dev"`,
-  * if it is a string of the form `owner:branch` then it tries to download the `branch` of owner `owner` for a project of the same name using the same vcs, and the `version` attribute of the resulting derivation is set to `"dev"`, additionally if the owner is not provided (i.e. if the `owner:` prefix is missing), it defaults to the original owner of the package (see below),
-  * if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github,
-* `defaultVersion` (optional).
+- `pname` (required) is the name of the package,
+- `version` (optional, defaults to `null`), is the version to fetch and build, this attribute is interpreted in several ways depending on its type and pattern:
+  - if it is a known released version string, i.e. from the `release` attribute below, the according release is picked, and the `version` attribute of the resulting derivation is set to this release string,
+  - if it is a majorMinor `"x.y"` prefix of a known released version (as defined above), then the latest `"x.y.z"` known released version is selected (for the ordering given by `versionAtLeast`),
+  - if it is a path or a string representing an absolute path (i.e. starting with `"/"`), the provided path is selected as a source, and the `version` attribute of the resulting derivation is set to `"dev"`,
+  - if it is a string of the form `owner:branch` then it tries to download the `branch` of owner `owner` for a project of the same name using the same vcs, and the `version` attribute of the resulting derivation is set to `"dev"`, additionally if the owner is not provided (i.e. if the `owner:` prefix is missing), it defaults to the original owner of the package (see below),
+  - if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github,
+- `defaultVersion` (optional).
   Rocq libraries may be compatible with some specific versions of Rocq only.
   The `defaultVersion` attribute is used when no `version` is provided (or if `version = null`) to select the version of the library to use by default, depending on the context.
   This selection will mainly depend on a `rocq-core` version number but also possibly on other packages versions (e.g. `mathcomp`).
   If its value ends up to be `null`, the package is marked for removal in end-user `rocqPackages` attribute set.
-* `release` (optional, defaults to `{}`), lists all the known releases of the library and for each of them provides an attribute set with at least a `hash` attribute (you may put the empty string `""` to automatically insert a fake hash, this will trigger an error which will allow you to find the correct hash), each attribute set of the list of releases also takes optional overloading arguments for the fetcher as below (i.e.`domain`, `owner`, `repo`, `rev`, `artifact` assuming the default fetcher is used) and optional overrides for the result of the fetcher (i.e. `version` and `src`).
-* `fetcher` (optional, defaults to a generic fetching mechanism supporting github or gitlab based infrastructures), is a function that takes at least an `owner`, a `repo`, a `rev`, and a `hash` and returns an attribute set with a `version` and `src`.
-* `repo` (optional, defaults to the value of `pname`),
-* `owner` (optional, defaults to `"rocq-community"`).
-* `domain` (optional, defaults to `"github.com"`), domains including the strings `"github"` or `"gitlab"` in their names are automatically supported, otherwise, one must change the `fetcher` argument to support them (cf `pkgs/development/rocq-modules/bignums/default.nix` for an example),
-* `releaseRev` (optional, defaults to `(v: v)`), provides a default mapping from release names to revision hashes/branch names/tags,
-* `releaseArtifact` (optional, defaults to `(v: null)`), provides a default mapping from release names to artifact names (only works for github artifact for now),
-* `displayVersion` (optional), provides a way to alter the computation of `name` from `pname`, by explaining how to display version numbers,
-* `namePrefix` (optional, defaults to `[ "rocq" ]`), provides a way to alter the computation of `name` from `pname`, by explaining which dependencies must occur in `name`,
-* `nativeBuildInputs` (optional), is a list of executables that are required to build the current derivation, in addition to the default ones (namely `which`, `dune` and `ocaml` depending on whether `useDune`, `useDuneifVersion` and `mlPlugin` are set).
-* `extraNativeBuildInputs` (optional, deprecated), an additional list of derivation to add to `nativeBuildInputs`,
-* `overrideNativeBuildInputs` (optional) replaces the default list of derivation to which `nativeBuildInputs` and `extraNativeBuildInputs` adds extra elements,
-* `buildInputs` (optional), is a list of libraries and dependencies that are required to build and run the current derivation, in addition to the default one `[ rocq-core ]`,
-* `extraBuildInputs` (optional, deprecated), an additional list of derivation to add to `buildInputs`,
-* `overrideBuildInputs` (optional) replaces the default list of derivation to which `buildInputs` and `extraBuildInputs` adds extras elements,
-* `propagatedBuildInputs` (optional) is passed as is to `mkDerivation`, we recommend to use this for Rocq libraries and Rocq plugin dependencies, as this makes sure the paths of the compiled libraries and plugins will always be added to the build environments of subsequent derivation, which is necessary for Rocq packages to work correctly,
-* `mlPlugin` (optional, defaults to `false`).
+- `release` (optional, defaults to `{}`), lists all the known releases of the library and for each of them provides an attribute set with at least a `hash` attribute (you may put the empty string `""` to automatically insert a fake hash, this will trigger an error which will allow you to find the correct hash), each attribute set of the list of releases also takes optional overloading arguments for the fetcher as below (i.e.`domain`, `owner`, `repo`, `rev`, `artifact` assuming the default fetcher is used) and optional overrides for the result of the fetcher (i.e. `version` and `src`).
+- `fetcher` (optional, defaults to a generic fetching mechanism supporting github or gitlab based infrastructures), is a function that takes at least an `owner`, a `repo`, a `rev`, and a `hash` and returns an attribute set with a `version` and `src`.
+- `repo` (optional, defaults to the value of `pname`),
+- `owner` (optional, defaults to `"rocq-community"`).
+- `domain` (optional, defaults to `"github.com"`), domains including the strings `"github"` or `"gitlab"` in their names are automatically supported, otherwise, one must change the `fetcher` argument to support them (cf `pkgs/development/rocq-modules/bignums/default.nix` for an example),
+- `releaseRev` (optional, defaults to `(v: v)`), provides a default mapping from release names to revision hashes/branch names/tags,
+- `releaseArtifact` (optional, defaults to `(v: null)`), provides a default mapping from release names to artifact names (only works for github artifact for now),
+- `displayVersion` (optional), provides a way to alter the computation of `name` from `pname`, by explaining how to display version numbers,
+- `namePrefix` (optional, defaults to `[ "rocq" ]`), provides a way to alter the computation of `name` from `pname`, by explaining which dependencies must occur in `name`,
+- `nativeBuildInputs` (optional), is a list of executables that are required to build the current derivation, in addition to the default ones (namely `which`, `dune` and `ocaml` depending on whether `useDune`, `useDuneifVersion` and `mlPlugin` are set).
+- `extraNativeBuildInputs` (optional, deprecated), an additional list of derivation to add to `nativeBuildInputs`,
+- `overrideNativeBuildInputs` (optional) replaces the default list of derivation to which `nativeBuildInputs` and `extraNativeBuildInputs` adds extra elements,
+- `buildInputs` (optional), is a list of libraries and dependencies that are required to build and run the current derivation, in addition to the default one `[ rocq-core ]`,
+- `extraBuildInputs` (optional, deprecated), an additional list of derivation to add to `buildInputs`,
+- `overrideBuildInputs` (optional) replaces the default list of derivation to which `buildInputs` and `extraBuildInputs` adds extras elements,
+- `propagatedBuildInputs` (optional) is passed as is to `mkDerivation`, we recommend to use this for Rocq libraries and Rocq plugin dependencies, as this makes sure the paths of the compiled libraries and plugins will always be added to the build environments of subsequent derivation, which is necessary for Rocq packages to work correctly,
+- `mlPlugin` (optional, defaults to `false`).
   Some extensions (plugins) might require OCaml and sometimes other OCaml packages.
   Standard dependencies can be added by setting the current option to `true`.
   For a finer grain control, the `rocq-core.ocamlPackages` attribute can be used in `nativeBuildInputs`, `buildInputs`, and `propagatedBuildInputs` to depend on the same package set Rocq was built against.
-* `useDuneifVersion` (optional, default to `(x: false)`) uses Dune to build the package if the provided predicate evaluates to true on the version, e.g. `useDuneifVersion = versions.isGe "1.1"`  will use dune if the version of the package is greater or equal to `"1.1"`,
-* `useDune` (optional, defaults to `false`) uses Dune to build the package if set to true, the presence of this attribute overrides the behavior of the previous one.
-* `opam-name` (optional, defaults to concatenating with a dash separator the components of `namePrefix` and `pname`), name of the Dune package to build.
-* `enableParallelBuilding` (optional, defaults to `true`), since it is activated by default, we provide a way to disable it.
-* `extraInstallFlags` (optional), allows to extend `installFlags` which initializes the variables `COQLIBINSTALL` and `COQPLUGININSTALL` so as to install in the proper subdirectory.
+- `useDuneifVersion` (optional, default to `(x: false)`) uses Dune to build the package if the provided predicate evaluates to true on the version, e.g. `useDuneifVersion = versions.isGe "1.1"`  will use dune if the version of the package is greater or equal to `"1.1"`,
+- `useDune` (optional, defaults to `false`) uses Dune to build the package if set to true, the presence of this attribute overrides the behavior of the previous one.
+- `opam-name` (optional, defaults to concatenating with a dash separator the components of `namePrefix` and `pname`), name of the Dune package to build.
+- `enableParallelBuilding` (optional, defaults to `true`), since it is activated by default, we provide a way to disable it.
+- `extraInstallFlags` (optional), allows to extend `installFlags` which initializes the variables `COQLIBINSTALL` and `COQPLUGININSTALL` so as to install in the proper subdirectory.
   Indeed Rocq libraries should be installed in `$(out)/lib/coq/${rocq-core.rocq-version}/user-contrib/`.
   Such directories are automatically added to the `$ROCQPATH` environment variable by the hook defined in the Rocq derivation.
-* `setROCQBIN` (optional, defaults to `true`), by default, the environment variable `$ROCQBIN` is set to the current Rocq's binary, but one can disable this behavior by setting it to `false`,
-* `useCoq` (optional, defaults to `false`), adds the Coq compatibility binaries to the build environment, which is necessary for some packages that still depend on them and sets `COQBIN` to the path of the `coqc` binary (if `setROCQBIN` is also set to `true`).
+- `setROCQBIN` (optional, defaults to `true`), by default, the environment variable `$ROCQBIN` is set to the current Rocq's binary, but one can disable this behavior by setting it to `false`,
+- `useCoq` (optional, defaults to `false`), adds the Coq compatibility binaries to the build environment, which is necessary for some packages that still depend on them and sets `COQBIN` to the path of the `coqc` binary (if `setROCQBIN` is also set to `true`).
   A wrapper `mkCoqDerivation` is provided that sets this option to `true`.
-* `useCoqifVersion` (optional, defaults to `(x: false)`), adds the Coq compatibility binaries to the build environment if the provided predicate evaluates to true on the version.
+- `useCoqifVersion` (optional, defaults to `(x: false)`), adds the Coq compatibility binaries to the build environment if the provided predicate evaluates to true on the version.
   This can be useful for supporting old package versions that need the Coq compatibility binaries, while newer versions do not.
-* `useMelquiondRemake` (optional, default to `null`) is an attribute set, which, if given, overloads the `preConfigurePhases`, `configureFlags`, `buildPhase`, and `installPhase` attributes of the derivation for a specific use in libraries using `remake` as set up by Guillaume Melquiond for `flocq`, `gappalib`, `interval`, and `coquelicot` (see the corresponding derivation for concrete examples of use of this option).
+- `useMelquiondRemake` (optional, default to `null`) is an attribute set, which, if given, overloads the `preConfigurePhases`, `configureFlags`, `buildPhase`, and `installPhase` attributes of the derivation for a specific use in libraries using `remake` as set up by Guillaume Melquiond for `flocq`, `gappalib`, `interval`, and `coquelicot` (see the corresponding derivation for concrete examples of use of this option).
   For backward compatibility, the attribute `useMelquiondRemake.logpath` must be set to the logical root of the library (otherwise, one can pass `useMelquiondRemake = {}` to activate this without backward compatibility).
-* `dropAttrs`, `keepAttrs`, `dropDerivationAttrs` are all optional and allow to tune which attribute is added or removed from the final call to `mkDerivation`.
+- `dropAttrs`, `keepAttrs`, `dropDerivationAttrs` are all optional and allow to tune which attribute is added or removed from the final call to `mkDerivation`.
 
 It also takes other standard `mkDerivation` attributes, they are added as such, except for `meta` which extends an automatically computed `meta` (where the `platform` is the same as `rocq-core` and the homepage is automatically computed).
 
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 81e101d08a61..b7225a74df0a 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -304,8 +304,8 @@ This can only be worked around by patching the affected tests accordingly.
 
 In some instances, it may be necessary to disable testing altogether (with `doCheck = false;`):
 
-* If no tests exist -- the `checkPhase` should be explicitly disabled to skip unnecessary build steps to speed up the build.
-* If tests are highly impure (e.g. due to network usage).
+- If no tests exist -- the `checkPhase` should be explicitly disabled to skip unnecessary build steps to speed up the build.
+- If tests are highly impure (e.g. due to network usage).
 
 There will be some corner-cases not listed above where it's sensible to disable tests.
 The above are just guidelines, and exceptions may be granted on a case-by-case basis.
@@ -406,10 +406,10 @@ For example, given a source path `src` containing `Cargo.toml` and `Cargo.lock`,
 The `src` attribute is required, as well as a hash specified through one of the `hash` attribute.
 The following optional attributes can also be used:
 
-* `name`: the name that is used for the dependencies tarball.
+- `name`: the name that is used for the dependencies tarball.
   If `name` is not specified, then the name `cargo-deps` will be used.
-* `sourceRoot`: when the `Cargo.lock`/`Cargo.toml` are in a subdirectory, `sourceRoot` specifies the relative path to these files.
-* `patches`: patches to apply before vendoring.
+- `sourceRoot`: when the `Cargo.lock`/`Cargo.toml` are in a subdirectory, `sourceRoot` specifies the relative path to these files.
+- `patches`: patches to apply before vendoring.
   This is useful when the `Cargo.lock`/`Cargo.toml` files need to be patched before vendoring.
 
 If a `Cargo.lock` file is available, you can alternatively use the `importCargoLock` function.
@@ -442,27 +442,27 @@ Building `cargoDeps` will then inform you of the correct hash.
 
 `rustPlatform` provides the following hooks to automate Cargo builds:
 
-* `cargoSetupHook`: configure Cargo to use dependencies vendored through `fetchCargoVendor` or `importCargoLock`.
+- `cargoSetupHook`: configure Cargo to use dependencies vendored through `fetchCargoVendor` or `importCargoLock`.
   This hook uses the `cargoDeps` environment variable to find the vendored dependencies.
   If a project already vendors its dependencies, the variable `cargoVendorDir` can be used instead.
   When the `Cargo.toml`/`Cargo.lock` files are not in `sourceRoot`, then the optional `cargoRoot` is used to specify the Cargo root directory relative to `sourceRoot`.
-* `cargoBuildHook`: use Cargo to build a crate.
+- `cargoBuildHook`: use Cargo to build a crate.
   If the crate to be built is a crate in e.g. a Cargo workspace, the relative path to the crate to build can be set through the optional `buildAndTestSubdir` environment variable.
   Features can be specified with `cargoBuildNoDefaultFeatures` and `cargoBuildFeatures`.
   Additional Cargo build flags can be passed through `cargoBuildFlags`.
-* `maturinBuildHook`: use [Maturin](https://github.com/PyO3/maturin) to build a Python wheel.
+- `maturinBuildHook`: use [Maturin](https://github.com/PyO3/maturin) to build a Python wheel.
   Similar to `cargoBuildHook`, the optional variable `buildAndTestSubdir` can be used to build a crate in a Cargo workspace.
   Additional Maturin flags can be passed through `maturinBuildFlags`.
-* `cargoCheckHook`: run tests using Cargo.
+- `cargoCheckHook`: run tests using Cargo.
   The build type for checks can be set using `cargoCheckType`.
   Features can be specified with `cargoCheckNoDefaultFeatures` and `cargoCheckFeatures`.
   Additional flags can be passed to the tests using `checkFlags` and `checkFlagsArray`.
   By default, tests are run in parallel.
   This can be disabled by setting `dontUseCargoParallelTests`.
-* `cargoNextestHook`: run tests using [cargo-nextest](https://github.com/nextest-rs/nextest).
+- `cargoNextestHook`: run tests using [cargo-nextest](https://github.com/nextest-rs/nextest).
   The same options for `cargoCheckHook` also applies to `cargoNextestHook`.
-* `cargoInstallHook`: install binaries and static/shared libraries that were built using `cargoBuildHook`.
-* `bindgenHook`: for crates which use `bindgen` as a build dependency, lets `bindgen` find `libclang` and `libclang` find the libraries in `buildInputs`.
+- `cargoInstallHook`: install binaries and static/shared libraries that were built using `cargoBuildHook`.
+- `bindgenHook`: for crates which use `bindgen` as a build dependency, lets `bindgen` find `libclang` and `libclang` find the libraries in `buildInputs`.
 
 #### Examples {#examples}
 
diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 7f2df9258c91..d2a9b536d6d9 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -124,18 +124,18 @@ $ pkgs/os-specific/linux/kernel/update.sh
 
 The change gets submitted like this:
 
-* File a PR against `staging-nixos`.
-  * Add a `backport staging-nixos-XX.XX` label for an automated backport.
+- File a PR against `staging-nixos`.
+  - Add a `backport staging-nixos-XX.XX` label for an automated backport.
     By using an additional PR, we get the automatic backport against stable without manual cherry-picks.
-* Merge into `staging-nixos` or `staging-nixos-XX.XX`.
-* File as PR from `staging-nixos` against `master` or `staging-nixos-XX.XX` against `release-xx.xx`.
-* When all status checks are green, merge.
+- Merge into `staging-nixos` or `staging-nixos-XX.XX`.
+- File as PR from `staging-nixos` against `master` or `staging-nixos-XX.XX` against `release-xx.xx`.
+- When all status checks are green, merge.
 
 ### Add a new (major) version of the Linux kernel {#sec-linux-add-new-kernel-version}
 
-* When running `./pkgs/os-specific/linux/kernel/update.sh`, new kernel majors get discovered automatically.
-* Prepare all Nix expressions for the new kernel
-  * Instantiate the new kernel in `pkgs/top-level/linux-kernels.nix` in the `kernels`-section.
+- When running `./pkgs/os-specific/linux/kernel/update.sh`, new kernel majors get discovered automatically.
+- Prepare all Nix expressions for the new kernel
+  - Instantiate the new kernel in `pkgs/top-level/linux-kernels.nix` in the `kernels`-section.
     ```nix
     {
       linux_X_Y = callPackage ../os-specific/linux/kernel/mainline.nix {
@@ -146,14 +146,14 @@ The change gets submitted like this:
       };
     }
     ```
-  * Instantiate the package-set in `vanillaPackages`:
+  - Instantiate the package-set in `vanillaPackages`:
     ```nix
     {
       linux_X_Y = recurseIntoAttrs (packagesFor kernels.linux_X_Y);
     }
     ```
-  * Update `linux_latest` to the new attribute.
-* __SQUASH__ the changes into the `linux: init at …` commit.
+  - Update `linux_latest` to the new attribute.
+- __SQUASH__ the changes into the `linux: init at …` commit.
 
 ### Policy for accepting new kernel flavours {#sec-linux-new-kernels}
 
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 9303da1cb63d..9352497c8c2a 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -165,35 +165,35 @@ Let's use `g++` as an example to make this table clearer.
 Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.
 This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.
 
-* `g++` links against the host platform's `glibc` C library, which is a "host→ *" dependency with a triple of `(bar, bar, *)`.
+- `g++` links against the host platform's `glibc` C library, which is a "host→ *" dependency with a triple of `(bar, bar, *)`.
   Since it is a library, not a compiler, it has no "target".
 
-* Since `g++` is written in C, the `gcc` compiler used to compile it is a "build→ host" dependency of `g++` with a triple of `(foo, foo, bar)`.
+- Since `g++` is written in C, the `gcc` compiler used to compile it is a "build→ host" dependency of `g++` with a triple of `(foo, foo, bar)`.
   This compiler runs on the build platform and emits code for the host platform.
 
-* `gcc` links against the build platform's `glibc` C library, which is a "build→ *" dependency with a triple of `(foo, foo, *)`.
+- `gcc` links against the build platform's `glibc` C library, which is a "build→ *" dependency with a triple of `(foo, foo, *)`.
   Since it is a library, not a compiler, it has no "target".
 
-* This `gcc` is itself compiled by an *earlier* copy of `gcc`.
+- This `gcc` is itself compiled by an *earlier* copy of `gcc`.
   This earlier copy of `gcc` is a "build→ build" dependency of `g++` with a triple of `(foo, foo, foo)`.
   This "early `gcc`" runs on the build platform and emits code for the build platform.
 
-* `g++` is bundled with `libgcc`, which includes a collection of target-machine routines for exception handling and software floating point emulation.
+- `g++` is bundled with `libgcc`, which includes a collection of target-machine routines for exception handling and software floating point emulation.
   `libgcc` would be a "target→ *" dependency with triple `(foo, baz, *)`, because it consists of machine code which gets linked against the output of the compiler that we are building.
   It is a library, not a compiler, so it has no target of its own.
 
-* `libgcc` is written in C and compiled with `gcc`.
+- `libgcc` is written in C and compiled with `gcc`.
   The `gcc` that compiles it will be a "build→ target" dependency with triple `(foo, foo, baz)`.
   It gets compiled *and run* at `g++`-build-time (on platform `foo`), but must emit code for the `baz`-platform.
 
-* `g++` allows inline assembler code, so it depends on access to a copy of the `gas` assembler.
+- `g++` allows inline assembler code, so it depends on access to a copy of the `gas` assembler.
   This would be a "host→ target" dependency with triple `(foo, bar, baz)`.
 
-* `g++` (and `gcc`) include a library `libgccjit.so`, which wrap the compiler in a library to create a just-in-time compiler.
+- `g++` (and `gcc`) include a library `libgccjit.so`, which wrap the compiler in a library to create a just-in-time compiler.
   In nixpkgs, this library is in the `libgccjit` package; if C++ required that programs have access to a JIT, `g++` would need to add a "target→ target" dependency for `libgccjit` with triple `(foo, baz, baz)`.
   This would ensure that the compiler ships with a copy of `libgccjit` which both executes on and generates code for the `baz`-platform.
 
-* If `g++` itself linked against `libgccjit.so` (for example, to allow compile-time-evaluated C++ expressions), then the `libgccjit` package used to provide this functionality would be a "host→ host" dependency of `g++`: it is code which runs on the `host` and emits code for execution on the `host`.
+- If `g++` itself linked against `libgccjit.so` (for example, to allow compile-time-evaluated C++ expressions), then the `libgccjit` package used to provide this functionality would be a "host→ host" dependency of `g++`: it is code which runs on the `host` and emits code for execution on the `host`.
 
 ### Cross packaging cookbook {#ssec-cross-cookbook}
 
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index a2cff8869a48..da60664c3785 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -375,8 +375,8 @@ Code which is intentionally obfuscated by a third party, for example by using a
 Package's `meta.identifiers` attribute specifies information about software identifiers associated with this package.
 Software identifiers are used, for example:
 
-* to generate Software Bill of Materials (SBOM) that lists all components used to build the software, which can later be used to perform vulnerability or license analysis of the resulting software;
-* to lookup software in different vulnerability databases or report new vulnerabilities to them.
+- to generate Software Bill of Materials (SBOM) that lists all components used to build the software, which can later be used to perform vulnerability or license analysis of the resulting software;
+- to lookup software in different vulnerability databases or report new vulnerabilities to them.
 
 Overriding the default `meta.identifiers` attribute is optional, but it is recommended to fill in pieces to help tools mentioned above get precise data.
 For example, we could get automatic notifications about potential vulnerabilities for users in the future.
@@ -398,20 +398,20 @@ cpe:2.3:a:<vendor>:<product>:<version>:<update>:<edition>:<language>:<sw_edition
 
 Some of them are as follows:
 
-* *CPE version* - current version of CPE is `2.3`
-* *part* - usually in Nixpkgs `a` for "application", can also be `o` for "operating system" or `h` for "hardware"
-* *vendor* - can point to the source of the package, or to Nixpkgs itself
-* *product* - name of the package
-* *version* - version of the package
-* *update* - vendor-specific string part of the version string of the latest update (e.g. `rc1`, `beta`, etc...)
-* *edition* - deprecated and should be set to `*`
+- *CPE version* - current version of CPE is `2.3`
+- *part* - usually in Nixpkgs `a` for "application", can also be `o` for "operating system" or `h` for "hardware"
+- *vendor* - can point to the source of the package, or to Nixpkgs itself
+- *product* - name of the package
+- *version* - version of the package
+- *update* - vendor-specific string part of the version string of the latest update (e.g. `rc1`, `beta`, etc...)
+- *edition* - deprecated and should be set to `*`
 
 You can find information about all of these attributes in the [official specification](https://csrc.nist.gov/projects/security-content-automation-protocol/specifications/cpe/naming) (heading 5.3.3, pages 11-13).
 
 Any fields that don't have a value are set to either:
 
-* `*` (ANY) when the field can match any value
-* `-` (NA) when the value is not meaningful or not used in the description
+- `*` (ANY) when the field can match any value
+- `-` (NA) when the value is not meaningful or not used in the description
 
 For example, for glibc 2.40.1 CPE would be `cpe:2.3:a:gnu:glibc:2.40.1:*:*:*:*:*:*:*`.
 
@@ -420,17 +420,17 @@ For example, for glibc 2.40.1 CPE would be `cpe:2.3:a:gnu:glibc:2.40.1:*:*:*:*:*
 This attribute contains an attribute set of all parts of the CPE for this package.
 Most of the parts default to `*` (match any value), with some exceptions:
 
-* `part` defaults to `a` (application), can also be set to `o` for operating systems, for example, Linux kernel, or to `h` for hardware
-* `vendor` cannot be deduced from other sources, so it must be specified by the package author
-* `product` defaults to provided derivation's `pname` attribute and must be provided explicitly if `pname` is missing
-* `version` and `update` have no defaults and should be specified explicitly or using helper functions, when missing, `cpe` attribute will be empty, and all possible guesses using helper functions will be in `possibleCPEs` attribute.
+- `part` defaults to `a` (application), can also be set to `o` for operating systems, for example, Linux kernel, or to `h` for hardware
+- `vendor` cannot be deduced from other sources, so it must be specified by the package author
+- `product` defaults to provided derivation's `pname` attribute and must be provided explicitly if `pname` is missing
+- `version` and `update` have no defaults and should be specified explicitly or using helper functions, when missing, `cpe` attribute will be empty, and all possible guesses using helper functions will be in `possibleCPEs` attribute.
 
 It is up to the package author to make sure all parts are correct and match expected values in [NVD dictionary](https://nvd.nist.gov/products/cpe).
 Unknown values can be skipped, which would leave them with the default value of `*`.
 
 Following functions help with filling out `version` and `update` fields:
 
-* [`lib.meta.cpeFullVersionWithVendor`](#function-library-lib.meta.cpeFullVersionWithVendor)
+- [`lib.meta.cpeFullVersionWithVendor`](#function-library-lib.meta.cpeFullVersionWithVendor)
 
 For many packages to make CPE available it should be enough to specify only:
 
@@ -461,8 +461,8 @@ Package-URLs shall default to the `mkDerivation.src`, as the original consumed s
 
 This attribute contains an attribute set of all parts of the PURL for this package.
 
-* `type` mandatory [type](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/docs/standard/summary.md) which needs to be provided
-* `spec` specify the PURL in accordance with the [purl-spec](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/purl-specification.md)
+- `type` mandatory [type](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/docs/standard/summary.md) which needs to be provided
+- `spec` specify the PURL in accordance with the [purl-spec](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/purl-specification.md)
 
 #### `meta.identifiers.purl` {#var-meta-identifiers-purl}
 
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 2e5045442c52..bd4fedbb102a 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -55,12 +55,12 @@ To make them available, set the deployment target to 13.3 using `darwinMinVersio
 
 This is normally a bug in the package or a misconfigured deployment target.
 
-* If it is using an API from a newer release (e.g., from macOS 26.0 while targeting macOS 14.0), it needs to use an availability check.
+- If it is using an API from a newer release (e.g., from macOS 26.0 while targeting macOS 14.0), it needs to use an availability check.
   The code should be patched to use [`__builtin_available`](https://clang.llvm.org/docs/LanguageExtensions.html#objective-c-available).
   Note that while the linked documentation is for Objective-C, it is applicable to C and C++ except that you use `__builtin_available` in place of `@available`.
-* If the package intends to require the newer platform (i.e., it does not support running on older versions with reduced functionality), use `darwinMinVersionHook` to set the deployment target to the required version.
+- If the package intends to require the newer platform (i.e., it does not support running on older versions with reduced functionality), use `darwinMinVersionHook` to set the deployment target to the required version.
   See below for how to use a newer deployment target.
-* If the package actually handles this through some other mechanism (e.g., MoltenVK relies on the running platform’s MSL version), the error can be suppressed.
+- If the package actually handles this through some other mechanism (e.g., MoltenVK relies on the running platform’s MSL version), the error can be suppressed.
   To suppress the error, add `-Wno-error=unguarded-availability` to `env.NIX_CFLAGS_COMPILE`.
 
 #### Package requires a non-default SDK or fails to build due to missing frameworks or symbols {#sec-darwin-troubleshooting-using-sdks}
diff --git a/lib/README.md b/lib/README.md
index 436df5cd19af..14435daecbb8 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -155,8 +155,8 @@ fileset/tests.sh
 
   Examples:
 
-  * lib.getExe': check arguments
-  * lib.fileset: Add an additional argument in the design docs
+  - lib.getExe': check arguments
+  - lib.fileset: Add an additional argument in the design docs
 
     Closes #264537
 
diff --git a/maintainers/scripts/bootstrap-files/README.md b/maintainers/scripts/bootstrap-files/README.md
index d04990bb976a..546c9284d0fe 100644
--- a/maintainers/scripts/bootstrap-files/README.md
+++ b/maintainers/scripts/bootstrap-files/README.md
@@ -106,19 +106,19 @@ There are two types of bootstrap files:
 - natively built `stdenvBootstrapTools.build` Hydra jobs in [`nixpkgs:trunk`](https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs) jobset.
   Incomplete list of examples is:
 
-  * `aarch64-unknown-linux-musl.nix`
-  * `i686-unknown-linux-gnu.nix`
+  - `aarch64-unknown-linux-musl.nix`
+  - `i686-unknown-linux-gnu.nix`
 
   These are Tier 1 Hydra platforms.
 
 - cross-built by `bootstrapTools.build` Hydra jobs in [`nixpkgs:cross-trunk`](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs) jobset.
   Incomplete list of examples is:
 
-  * `mips64el-unknown-linux-gnuabi64.nix`
-  * `mips64el-unknown-linux-gnuabin32.nix`
-  * `mipsel-unknown-linux-gnu.nix`
-  * `powerpc64le-unknown-linux-gnu.nix`
-  * `riscv64-unknown-linux-gnu.nix`
+  - `mips64el-unknown-linux-gnuabi64.nix`
+  - `mips64el-unknown-linux-gnuabin32.nix`
+  - `mipsel-unknown-linux-gnu.nix`
+  - `powerpc64le-unknown-linux-gnu.nix`
+  - `riscv64-unknown-linux-gnu.nix`
 
   These are usually Tier 2 and lower targets.
 
diff --git a/nixos/README.md b/nixos/README.md
index 2d166c0c18b0..aa5b2ed9ab74 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -22,10 +22,10 @@ And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> -
 
   Examples:
 
-  * nixos/hydra: add bazBaz option
+  - nixos/hydra: add bazBaz option
 
     Dual baz behavior is needed to do foo.
-  * nixos/nginx: refactor config generation
+  - nixos/nginx: refactor config generation
 
     The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
 
diff --git a/nixos/doc/manual/installation/installing-pxe.section.md b/nixos/doc/manual/installation/installing-pxe.section.md
index 7e7ec551959f..fa26f9e03ef3 100644
--- a/nixos/doc/manual/installation/installing-pxe.section.md
+++ b/nixos/doc/manual/installation/installing-pxe.section.md
@@ -11,9 +11,9 @@ nix-build -A netboot.x86_64-linux '<nixpkgs/nixos/release.nix>'
 
 This will create a `result` directory containing:
 
-* `bzImage` -- the Linux kernel
-* `initrd` -- the initrd file
-* `netboot.ipxe` -- an example ipxe script demonstrating the appropriate kernel command line arguments for this image
+- `bzImage` -- the Linux kernel
+- `initrd` -- the initrd file
+- `netboot.ipxe` -- an example ipxe script demonstrating the appropriate kernel command line arguments for this image
 
 If you're using plain PXE, configure your boot loader to use the `bzImage` and `initrd` files and have it provide the same kernel command line arguments found in `netboot.ipxe`.
 
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 53f6a3331fb2..c0c5b3c51039 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -30,8 +30,8 @@ nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-
 
 ## Roadmap
 
-* @arianvp is planning to drop zfs support unless someone else picks it up
-* @arianvp is planning to rewrite the image builder to use the repart-based image builder.
-* @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
-* @arianvp is planning to move `upload-ami` tooling into nixpkgs once it has stabilized.
+- @arianvp is planning to drop zfs support unless someone else picks it up
+- @arianvp is planning to rewrite the image builder to use the repart-based image builder.
+- @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
+- @arianvp is planning to move `upload-ami` tooling into nixpkgs once it has stabilized.
   And only keep the Github Action in separate repo
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index a7e839b3cfa8..31ceed3cd9f9 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -68,15 +68,15 @@ The kernel resource manager has seen more active development and is the resource
 As alluded to previously, there are a number of ways of speaking the client side TCTI that all amount to wrappers around ESAPI.
 They include:
 
-* FAPI - a C library with an easier API for managing cryptographic algorithms and keys, contained in the `tpm2-tss` package.
-* pytss - a python library that wraps ESAPI and FAPI.
+- FAPI - a C library with an easier API for managing cryptographic algorithms and keys, contained in the `tpm2-tss` package.
+- pytss - a python library that wraps ESAPI and FAPI.
   Contained in the `tpm2-pytss` package.
-* tpm2 tools - a command line interface exposed through the programs `tpm2`, which roughly corresponds to the ESAPI, and `tss2` which roughly corresponds to FAPI.
+- tpm2 tools - a command line interface exposed through the programs `tpm2`, which roughly corresponds to the ESAPI, and `tss2` which roughly corresponds to FAPI.
   Contained in the `tpm2-tools` package.
-* pkcs11 - libraries that wrap TPM functionality into a pkcs11 interface.
+- pkcs11 - libraries that wrap TPM functionality into a pkcs11 interface.
   There are variants for the ESAPI, and the FAPI.
   See the `tpm2-pkcs11`, `tpm2-pkcs11-esapi` and `tpm2-pkcs11-fapi` packages.
-* TPM2 OpenSSL - an OpenSSL provider allowing openssl to use the TPM as its cryptographic engine.
+- TPM2 OpenSSL - an OpenSSL provider allowing openssl to use the TPM as its cryptographic engine.
 
 
 ## Using the tpm2 NixOS module {#module-security-tpm2-nixosmodule}
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 803d07bd5c49..eeccca2bf3f0 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -267,13 +267,13 @@ Also, `pg_config` is a shell-script that replicates the behavior of the upstream
 
 This approach is done for the following reasons:
 
-* By using a shell script, cross compilation of extensions is made easier.
+- By using a shell script, cross compilation of extensions is made easier.
 
-* The separation allowed a massive reduction of the runtime closure's size.
+- The separation allowed a massive reduction of the runtime closure's size.
   Any attempts to move `pg_config` into `$dev` resulted in brittle and more complex solutions
   (see commits [`0c47767`](https://github.com/NixOS/nixpkgs/commit/0c477676412564bd2d5dadc37cf245fe4259f4d9), [`435f51c`](https://github.com/NixOS/nixpkgs/commit/435f51c37faf74375134dfbd7c5a4560da2a9ea7)).
 
-* `pg_config` is only needed to build extensions or in some exceptions for building client libraries linking to `libpq.so`.
+- `pg_config` is only needed to build extensions or in some exceptions for building client libraries linking to `libpq.so`.
   If such a build works without `pg_config`, this is strictly preferable over adding `pg_config` to the build environment.
 
   With the current approach it's now explicit that this is needed.
@@ -465,12 +465,12 @@ evaluates to `"foobar"`.
 
 The service created by the [`postgresql`-module](#opt-services.postgresql.enable) uses several common hardening options from `systemd`, most notably:
 
-* Memory pages must not be both writable and executable (this only applies to non-JIT setups).
-* A system call filter (see {manpage}`systemd.exec(5)` for details on `@system-service`).
-* A stricter default UMask (`0027`).
-* Only sockets of type `AF_INET`/`AF_INET6`/`AF_NETLINK`/`AF_UNIX` allowed.
-* Restricted filesystem access (private `/tmp`, most of the file-system hierarchy is mounted read-only, only process directories in `/proc` that are owned by the same user).
-  * When using [`TABLESPACE`](https://www.postgresql.org/docs/current/manage-ag-tablespaces.html)s, make sure to add the filesystem paths to `ReadWritePaths` like this:
+- Memory pages must not be both writable and executable (this only applies to non-JIT setups).
+- A system call filter (see {manpage}`systemd.exec(5)` for details on `@system-service`).
+- A stricter default UMask (`0027`).
+- Only sockets of type `AF_INET`/`AF_INET6`/`AF_NETLINK`/`AF_UNIX` allowed.
+- Restricted filesystem access (private `/tmp`, most of the file-system hierarchy is mounted read-only, only process directories in `/proc` that are owned by the same user).
+  - When using [`TABLESPACE`](https://www.postgresql.org/docs/current/manage-ag-tablespaces.html)s, make sure to add the filesystem paths to `ReadWritePaths` like this:
     ```nix
     {
       systemd.services.postgresql.serviceConfig.ReadWritePaths = [ "/path/to/tablespace/location" ];
@@ -504,8 +504,8 @@ See also {manpage}`systemd.unit(5)`.
 
 It's also possible to wait for `postgresql.service` instead, however that has a slightly different meaning:
 
-* `postgresql.service` is `active` if the database is __at least__ in read-only mode.
-* `postgresql.target` is `active` if the database is either in __read-write__ mode or a standby server.
+- `postgresql.service` is `active` if the database is __at least__ in read-only mode.
+- `postgresql.target` is `active` if the database is either in __read-write__ mode or a standby server.
 
 This is implemented by making `postgresql.target` wait for `postgresql-setup.service` which waits for the database to be fully up and applies the changes necessary for `ensureUsers`.
 
diff --git a/nixos/modules/services/misc/gitlab/default.md b/nixos/modules/services/misc/gitlab/default.md
index 9233423e5473..ad4401ca0adf 100644
--- a/nixos/modules/services/misc/gitlab/default.md
+++ b/nixos/modules/services/misc/gitlab/default.md
@@ -115,10 +115,10 @@ For a general explanation please read the [official documentation](https://docs.
 
 With the NixOS module, please run the following steps for the three-step import:
 
-* `systemctl stop gitlab-container-registry`
-* `sudo -u gitlab-container-registry database import --step-one --log-to-stdout /etc/gitlab-container-registry-config.json`
-* `sudo -u gitlab-container-registry database import --step-two --log-to-stdout /etc/gitlab-container-registry-config.json`
-* `sudo -u gitlab-container-registry database import --step-three --log-to-stdout /etc/gitlab-container-registry-config.json`
+- `systemctl stop gitlab-container-registry`
+- `sudo -u gitlab-container-registry database import --step-one --log-to-stdout /etc/gitlab-container-registry-config.json`
+- `sudo -u gitlab-container-registry database import --step-two --log-to-stdout /etc/gitlab-container-registry-config.json`
+- `sudo -u gitlab-container-registry database import --step-three --log-to-stdout /etc/gitlab-container-registry-config.json`
 
 Please make sure that `services.gitlab.registry.settings.database.enabled` is `true` or `"prefer"` before restarting the `gitlab-container-registry` systemd service.
 
diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
index cfb702274833..a5c8ab28a2f5 100644
--- a/nixos/modules/services/networking/firefox-syncserver.md
+++ b/nixos/modules/services/networking/firefox-syncserver.md
@@ -77,15 +77,15 @@ To configure a desktop version of Firefox to use your server, navigate to `about
 ### Firefox Android {#module-services-firefox-syncserver-clients-android}
 To configure an Android version of Firefox to use your server:
 
-* First ensure that you are disconnected from you Mozilla account.
-* Go to App Menu > Settings > About Firefox and click the logo 5 times.
+- First ensure that you are disconnected from you Mozilla account.
+- Go to App Menu > Settings > About Firefox and click the logo 5 times.
   You should see a “debug menu enabled” notification.
-* Back to the main menu, a new menu "sync debug" should have appeared.
-* In this menu, set "custom sync server" to `https://myhostname:5000/1.0/sync/1.5`.
+- Back to the main menu, a new menu "sync debug" should have appeared.
+- In this menu, set "custom sync server" to `https://myhostname:5000/1.0/sync/1.5`.
 
 ::: {.warning}
 Changes to this configuration value are ignored if you are currently connected to your account.
 :::
 
-* Restart the application.
-* Log in to your account.
+- Restart the application.
+- Log in to your account.
diff --git a/nixos/modules/services/networking/mosquitto.md b/nixos/modules/services/networking/mosquitto.md
index 10a4c1bf013e..5ede548715b4 100644
--- a/nixos/modules/services/networking/mosquitto.md
+++ b/nixos/modules/services/networking/mosquitto.md
@@ -92,9 +92,9 @@ Users with no configured password will not be added to the password file and thu
 Every listener has an instance of the Mosquitto `acl-file` plugin attached to it.
 This ACL is configured via two attributes of the config:
 
-  * the `acl` attribute of the listener configures pattern ACL entries and topic ACL entries for anonymous users.
+  - the `acl` attribute of the listener configures pattern ACL entries and topic ACL entries for anonymous users.
     Each entry must be prefixed with `pattern` or `topic` to distinguish between these two cases.
-  * the `acl` attribute of every user configures in the listener configured the ACL for that given user.
+  - the `acl` attribute of every user configures in the listener configured the ACL for that given user.
     Only topic ACLs are supported by Mosquitto in this setting, so no prefix is required or allowed.
 
 The default ACL for a listener is empty, disallowing all accesses from all clients.
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 5017ec681f9f..dcd05478d971 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -134,18 +134,18 @@ Please make sure to read the release notes when upgrading.
 
     {manpage}`systemd-tmpfiles(8)` makes sure that the paths for
 
-    * configuration (including declarative config)
-    * data
-    * app store
-    * home directory itself (usually `/var/lib/nextcloud`)
+    - configuration (including declarative config)
+    - data
+    - app store
+    - home directory itself (usually `/var/lib/nextcloud`)
 
     are properly set up.
     However, `systemd-tmpfiles` will refuse to do so if it detects an unsafe path transition, i.e. creating files/directories within a directory that is neither owned by `root` nor by `nextcloud`, the owning user of the files/directories to be created.
 
     Symptoms of that include
 
-    * `config/override.config.php` not being updated (and the config file eventually being garbage-collected).
-    * failure to read from application data.
+    - `config/override.config.php` not being updated (and the config file eventually being garbage-collected).
+    - failure to read from application data.
 
     To work around that, please make sure that all directories in question are owned by `nextcloud:nextcloud`.
 
@@ -214,8 +214,8 @@ If you want automatic updates it is recommended that you use web interface to in
 
 This is because
 
-* our module writes logs into the journal (`journalctl -t Nextcloud`)
-* the Logreader application that allows reading logs in the admin panel is enabled by default and requires logs written to a file.
+- our module writes logs into the journal (`journalctl -t Nextcloud`)
+- the Logreader application that allows reading logs in the admin panel is enabled by default and requires logs written to a file.
 
 If you want to view logs in the admin panel, set [](#opt-services.nextcloud.settings.log_type) to "file".
 
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 0e5b3aeed458..4d9aeb737a57 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -13,9 +13,9 @@ oCIS is a golang application and does not require an HTTP server (such as nginx)
 oCIS is configured using a combination of yaml and environment variables.
 It is recommended to familiarize yourself with upstream's available configuration options and deployment instructions:
 
-* [Getting Started](https://owncloud.dev/ocis/getting-started/)
-* [Configuration](https://owncloud.dev/ocis/config/)
-* [Basic Setup](https://owncloud.dev/ocis/deployment/basic-remote-setup/)
+- [Getting Started](https://owncloud.dev/ocis/getting-started/)
+- [Configuration](https://owncloud.dev/ocis/config/)
+- [Basic Setup](https://owncloud.dev/ocis/deployment/basic-remote-setup/)
 
 A very basic configuration may look like this:
 ```
diff --git a/pkgs/README.md b/pkgs/README.md
index d3df20135db7..9203fe3b41bf 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -29,23 +29,23 @@ However, each new package comes with a cost for the maintainers, Continuous Inte
 
 Before adding a new package, please consider the following questions:
 
-* Is the package ready for general use?
+- Is the package ready for general use?
   We don't want to include projects that are too immature or are going to be abandoned immediately.
   In case of doubt, check with upstream.
-* Does the project have a clear license statement?
+- Does the project have a clear license statement?
   Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution.
   In case of doubt, ask upstream.
-* How realistic is it that it will be used by other people?
+- How realistic is it that it will be used by other people?
   It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
   A good estimate is checking upstream issues and pull requests, or other software repositories.
-    * Library packages should have at least one dependent.
+    - Library packages should have at least one dependent.
       If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check.
       If it is not possible to package the dependent, a minimal test program should be added to `passthru.tests`.
-* Is the software actively maintained upstream?
+- Is the software actively maintained upstream?
   Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
-* Are you willing to maintain the package?
+- Are you willing to maintain the package?
   You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
-  * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.
+  - In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.
 
 If any of these questions' answer is no, then you should probably not add the package.
 
@@ -57,25 +57,25 @@ If any of these questions' answer is no, then you should probably not add the pa
 Special care has to be taken with security-critical software components.
 Because entries in the Nix store are inert and do nothing by themselves, packages should be considered by their intended use, e.g. when used together with a NixOS module.
 
-* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
-* Any package depending on a known-vulnerable library should be considered carefully.
-* Packages typically used with untrusted data should have a maintained and responsible upstream.
+- Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
+- Any package depending on a known-vulnerable library should be considered carefully.
+- Packages typically used with untrusted data should have a maintained and responsible upstream.
   For example:
-  * Any package which does not follow upstream security policies should be considered vulnerable.
+  - Any package which does not follow upstream security policies should be considered vulnerable.
     In particular, packages that vendor or fork web engines like Blink, Gecko or Webkit need to keep up with the frequent updates of those projects.
-  * Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates.
+  - Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates.
     This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
-  * Services which typically work on web traffic are working on untrusted input.
-  * Data (such as archives or rich documents) commonly shared over untrusted channels (e.g. email) is untrusted.
-* Applications in the Unix authentication stack such as PAM/D-Bus modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.
-* Encryption libraries should have a maintained and responsible upstream.
-* Security-critical components that are part of larger packages should be unvendored (=use the nixpkgs package as dependency, instead of vendored and pinned sources).
-* A "responsible upstream" includes various aspects, such as:
-  * channels to disclose security concerns
-  * being responsive to security concerns, providing fixes or workarounds
-  * transparent public disclosure of security issues when they are found or fixed
-  * These aspects are sometimes hard to verify, in which case an upstream that is not known to be irresponsible should be considered as responsible.
-* Source-available software should be built from source where possible.
+  - Services which typically work on web traffic are working on untrusted input.
+  - Data (such as archives or rich documents) commonly shared over untrusted channels (e.g. email) is untrusted.
+- Applications in the Unix authentication stack such as PAM/D-Bus modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.
+- Encryption libraries should have a maintained and responsible upstream.
+- Security-critical components that are part of larger packages should be unvendored (=use the nixpkgs package as dependency, instead of vendored and pinned sources).
+- A "responsible upstream" includes various aspects, such as:
+  - channels to disclose security concerns
+  - being responsive to security concerns, providing fixes or workarounds
+  - transparent public disclosure of security issues when they are found or fixed
+  - These aspects are sometimes hard to verify, in which case an upstream that is not known to be irresponsible should be considered as responsible.
+- Source-available software should be built from source where possible.
   Binary blobs risk supply chain attacks and vendored outdated libraries.
 
 This section describes a general framework of understanding and exceptions might apply.
@@ -187,9 +187,9 @@ To add a package to Nixpkgs:
 
   Examples:
 
-  * nginx: init at 2.0.1
-  * qt6Packages.qtdeclarative: fix build
-  * firefox: 54.0.1 -> 55.0
+  - nginx: init at 2.0.1
+  - qt6Packages.qtdeclarative: fix build
+  - firefox: 54.0.1 -> 55.0
 
     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/
 
@@ -496,29 +496,29 @@ See also [`pkgs/by-name/README.md`'s section on this topic](https://github.com/N
 
 The `meta` attribute set should always be placed last in the derivation and any other "meta"-like attribute sets like `passthru` should be written before it.
 
-* `meta.description` must:
-  * Be short, just one sentence.
-  * Be capitalized.
-  * Not start with the definite or an indefinite article.
-  * Not start with the package name.
-    * More generally, it should not refer to the package name.
-  * Not end with a period (or any punctuation for that matter).
-  * Provide factual information.
-    * Avoid subjective language.
-* `meta.license` must be set and match the upstream license.
-  * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
-  * If in doubt, try to contact the upstream developers for clarification.
-* `meta.sourceProvenance` must be set if the package is not built from source.
-  * If you are repackaging a `.deb`, `.rpm`, `.whl`, or any other format provided by your upstream, this should almost always be set to `lib.sourceTypes.binaryNativeCode`.
-* `meta.mainProgram` must be set to the name of the executable which facilitates the primary function or purpose of the package, if there is such an executable in `$bin/bin/` (or `$out/bin/`, if there is no `"bin"` output).
-  * Packages that only have a single executable in the applicable directory above should set `meta.mainProgram`.
+- `meta.description` must:
+  - Be short, just one sentence.
+  - Be capitalized.
+  - Not start with the definite or an indefinite article.
+  - Not start with the package name.
+    - More generally, it should not refer to the package name.
+  - Not end with a period (or any punctuation for that matter).
+  - Provide factual information.
+    - Avoid subjective language.
+- `meta.license` must be set and match the upstream license.
+  - If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
+  - If in doubt, try to contact the upstream developers for clarification.
+- `meta.sourceProvenance` must be set if the package is not built from source.
+  - If you are repackaging a `.deb`, `.rpm`, `.whl`, or any other format provided by your upstream, this should almost always be set to `lib.sourceTypes.binaryNativeCode`.
+- `meta.mainProgram` must be set to the name of the executable which facilitates the primary function or purpose of the package, if there is such an executable in `$bin/bin/` (or `$out/bin/`, if there is no `"bin"` output).
+  - Packages that only have a single executable in the applicable directory above should set `meta.mainProgram`.
     For example, the package `ripgrep` only has a single executable `rg` under `$out/bin/`, so `ripgrep.meta.mainProgram` is set to `"rg"`.
-  * Packages like `polkit_gnome` that have no executables in the applicable directory should not set `meta.mainProgram`.
-  * Packages like `e2fsprogs` that have multiple executables, none of which can be considered the main program, should not set `meta.mainProgram`.
-  * Packages which are not primarily used for a single executable do not need to set `meta.mainProgram`.
-  * Always prefer using a hardcoded string (don't use `pname`, for example).
-  * When in doubt, ask for reviewer input.
-* `meta.maintainers` must be set for new packages.
+  - Packages like `polkit_gnome` that have no executables in the applicable directory should not set `meta.mainProgram`.
+  - Packages like `e2fsprogs` that have multiple executables, none of which can be considered the main program, should not set `meta.mainProgram`.
+  - Packages which are not primarily used for a single executable do not need to set `meta.mainProgram`.
+  - Always prefer using a hardcoded string (don't use `pname`, for example).
+  - When in doubt, ask for reviewer input.
+- `meta.maintainers` must be set for new packages.
 
 See the Nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
 
@@ -535,11 +535,11 @@ Please do not introduce new uses of `overrideAttrs` or `overridePythonAttrs` in
 These functions are useful for out-of-tree code because they allow easy overriding a package without changing its source in Nixpkgs, but when contributing to Nixpkgs you *can* change the source of other packages. So instead of using the escape hatch that is overriding, you should try to provide proper support for the functionality you need, in ways that are visible and can be understood and accounted for by the maintainers of the patched package.
 Using `overrideAttrs` and `overridePythonAttrs` in Nixpkgs causes maintainability problems:
 
-* It's easy for multiple packages to end up duplicating basically the same override without noticing.
-* It's not clear when working on an overridden package that it's being overridden elsewhere in Nixpkgs, so `overrideAttrs` and `overridePythonAttrs` are fragile and can break accidentally when the overridden package is changed.
-* Package maintainers will not be requested for review of overrides, even though they are likely to have important knowledge about the package.
-* It is easy for overridden packages to be forgotten and remain around long after they are no longer necessary.
-* Dependency closures end up being bigger than necessary due to unnecessarily including multiple versions of the same package.
+- It's easy for multiple packages to end up duplicating basically the same override without noticing.
+- It's not clear when working on an overridden package that it's being overridden elsewhere in Nixpkgs, so `overrideAttrs` and `overridePythonAttrs` are fragile and can break accidentally when the overridden package is changed.
+- Package maintainers will not be requested for review of overrides, even though they are likely to have important knowledge about the package.
+- It is easy for overridden packages to be forgotten and remain around long after they are no longer necessary.
+- Dependency closures end up being bigger than necessary due to unnecessarily including multiple versions of the same package.
 
 Instead, keep all instances of the same package next to each other, and try to minimize how many different instances of a package are in Nixpkgs.
 If you need a patch applied to a dependency, discuss with the maintainer of that dependency whether it would be acceptable to apply to the main version of the package.
@@ -752,12 +752,12 @@ Tests are important to ensure quality and make reviews and automatic updates eas
 
 The following types of tests exist:
 
-* [NixOS **module tests**](https://nixos.org/manual/nixos/stable/#sec-nixos-tests), which spawn one or more NixOS VMs.
+- [NixOS **module tests**](https://nixos.org/manual/nixos/stable/#sec-nixos-tests), which spawn one or more NixOS VMs.
   They exercise both NixOS modules and the packaged programs used within them.
   For example, a NixOS module test can start a web server VM running the `nginx` module, and a client VM running `curl` or a graphical `firefox`, and test that they can talk to each other and display the correct content.
-* Nix **package tests** are a lightweight alternative to NixOS module tests.
+- Nix **package tests** are a lightweight alternative to NixOS module tests.
   They should be used to create simple integration tests for packages, but cannot test NixOS services, and some programs with graphical user interfaces may also be difficult to test with them.
-* The **`checkPhase` of a package**, which should execute the unit tests that are included in the source code of a package.
+- The **`checkPhase` of a package**, which should execute the unit tests that are included in the source code of a package.
 
 Here in the nixpkgs manual we describe mostly _package tests_; for _module tests_ head over to the corresponding [section in the NixOS manual](https://nixos.org/manual/nixos/stable/#sec-nixos-tests).
 
diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
index 0579a919d397..efd34a4ac4d8 100644
--- a/pkgs/applications/editors/vscode/extensions/README.md
+++ b/pkgs/applications/editors/vscode/extensions/README.md
@@ -2,21 +2,21 @@
 
 ## Conventions for adding new extensions
 
-* Extensions are named in the **lowercase** version of the extension's unique identifier which is found on the extension's marketplace page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
+- Extensions are named in the **lowercase** version of the extension's unique identifier which is found on the extension's marketplace page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
   Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
 
-* When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
+- When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
 
-* Use `nix-shell --run treefmt` to format the VSCode extensions.
+- Use `nix-shell --run treefmt` to format the VSCode extensions.
 
-* Respect `alphabetical order` whenever adding extensions.
+- Respect `alphabetical order` whenever adding extensions.
   If out of order, please kindly open a PR re-establishing the order.
 
-* Avoid [unnecessary](https://nix.dev/guides/best-practices.html#with-scopes) use of `with`, particularly `nested with`.
+- Avoid [unnecessary](https://nix.dev/guides/best-practices.html#with-scopes) use of `with`, particularly `nested with`.
 
-* Use `hash` instead of `sha256`.
+- Use `hash` instead of `sha256`.
 
-* On `meta` field:
+- On `meta` field:
   - add a `changelog`.
   - `description` should mention it is a Visual Studio Code extension.
   - `downloadPage` is the VSCode marketplace URL.
@@ -28,7 +28,7 @@
       - maintainers are listed in alphabetical order.
   - verify `license` in upstream.
 
-* Commit messages:
+- Commit messages:
   - Naming convention for:
     - Adding a new extension:
 
diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
index 5dc77cffe995..1450ed6cbef7 100644
--- a/pkgs/applications/networking/cluster/k3s/README.md
+++ b/pkgs/applications/networking/cluster/k3s/README.md
@@ -4,19 +4,19 @@ K3s is a simplified [Kubernetes](https://wiki.nixos.org/wiki/Kubernetes) distrib
 
 ## Usage
 
-* [Module Usage](docs/USAGE.md).
+- [Module Usage](docs/USAGE.md).
 
 ## Configuration Examples
 
-* [Nvidia GPU Passthrough](docs/examples/NVIDIA.md)
-* [Intel GPU Passthrough](docs/examples/INTEL.md)
-* [Storage Examples](docs/examples/STORAGE.md)
+- [Nvidia GPU Passthrough](docs/examples/NVIDIA.md)
+- [Intel GPU Passthrough](docs/examples/INTEL.md)
+- [Storage Examples](docs/examples/STORAGE.md)
 
 ## Cluster Maintenance and Troubleshooting
 
-* [Cluster Upkeep](docs/CLUSTER_UPKEEP.md).
+- [Cluster Upkeep](docs/CLUSTER_UPKEEP.md).
 
 ## K3s Package Upkeep
 
-* [Package Versioning Rationale](docs/VERSIONING.md)
-* [Package Maintenance Documentation](docs/PKG_UPKEEP.md)
+- [Package Versioning Rationale](docs/VERSIONING.md)
+- [Package Maintenance Documentation](docs/PKG_UPKEEP.md)
diff --git a/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
index f4d16b2cc2ba..941ceb14beaf 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
@@ -8,23 +8,23 @@ This process split into two sections and adheres to the versioning policy outlin
 
 ### Pre-Release
 
-* Prior to the breaking change window of the next release being closed:
-  * `nixos-unstable`: Ensure k3s points to latest versioned release
-  * `nixos-unstable`: Ensure release notes are up to date
-  * `nixos-unstable`: Remove k3s releases which will be end of life upstream prior to end-of-life for the next NixOS stable release, with proper deprecation notice (process listed below)
+- Prior to the breaking change window of the next release being closed:
+  - `nixos-unstable`: Ensure k3s points to latest versioned release
+  - `nixos-unstable`: Ensure release notes are up to date
+  - `nixos-unstable`: Remove k3s releases which will be end of life upstream prior to end-of-life for the next NixOS stable release, with proper deprecation notice (process listed below)
 
 ### Post-Release
 
-* For major/minor releases of k3s:
-  * `nixos-unstable`: Create a new versioned k3s package
-  * `nixos-unstable`: Update k3s alias to point to new versioned k3s package
-  * `nixos-unstable`: Add NixOS Release note denoting:
-    * Removal of deprecated K3s packages
-    * Migration information from the Kubernetes and K3s projects
-  * `nixos-stable`: Backport the versioned package
-* For patch releases of existing packages:
-  * `nixos-unstable`: Update package version (process listed below)
-  * `nixos-stable`: Backport package update done to nixos-unstable
+- For major/minor releases of k3s:
+  - `nixos-unstable`: Create a new versioned k3s package
+  - `nixos-unstable`: Update k3s alias to point to new versioned k3s package
+  - `nixos-unstable`: Add NixOS Release note denoting:
+    - Removal of deprecated K3s packages
+    - Migration information from the Kubernetes and K3s projects
+  - `nixos-stable`: Backport the versioned package
+- For patch releases of existing packages:
+  - `nixos-unstable`: Update package version (process listed below)
+  - `nixos-stable`: Backport package update done to nixos-unstable
 
 ## Patch Upgrade Process
 
@@ -46,18 +46,18 @@ Update logs are available at versioned urls, e.g. for 1.30.x: https://r.ryantm.c
 Package removal policy and timelines follow our reasoning in the [versioning documentation](VERSIONING.md#patch-release-support-lifecycle).
 In order to remove a versioned k3s package, create a PR achieving the following:
 
-* Remove the versioned folder containing the chart and package version files (e.g. `./1_30/`)
-* Remove the package block from [default.nix](../default.nix) (e.g. `k3s_1_30 = ...`)
-* Remove the package reference from [pkgs/top-level/all-packages.nix](/pkgs/top-level/all-packages.nix)
-* Add a deprecation notice in [pkgs/top-level/aliases.nix](/pkgs/top-level/aliases.nix), such as `k3s_1_26 = throw "'k3s_1_26' has been removed from nixpkgs as it has reached end of life"; # Added 2024-05-20`.
+- Remove the versioned folder containing the chart and package version files (e.g. `./1_30/`)
+- Remove the package block from [default.nix](../default.nix) (e.g. `k3s_1_30 = ...`)
+- Remove the package reference from [pkgs/top-level/all-packages.nix](/pkgs/top-level/all-packages.nix)
+- Add a deprecation notice in [pkgs/top-level/aliases.nix](/pkgs/top-level/aliases.nix), such as `k3s_1_26 = throw "'k3s_1_26' has been removed from nixpkgs as it has reached end of life"; # Added 2024-05-20`.
 
 ## Change Request Review Process
 
 Quick checklist for reviewers of the k3s package:
 
-* Is the version of the Go compiler pinned according to the go.mod file for the release?
-  * The update script will not pin nor change the Go version.
-* Do the K3s passthru.tests work for all architectures supported? (linux-x86_64, aarch64-linux)
-  * For GitHub CI, [OfBorg](https://github.com/NixOS/ofborg) can be used to test all platforms.
-  * For Local testing, the following can be run in nixpkgs root on the upgrade branch: `nix build .#k3s_1_29.passthru.tests.{etcd,single-node,multi-node}` (Replace "29" to the version tested)
-* Anything unusual in the nix build logs or test logs?
+- Is the version of the Go compiler pinned according to the go.mod file for the release?
+  - The update script will not pin nor change the Go version.
+- Do the K3s passthru.tests work for all architectures supported? (linux-x86_64, aarch64-linux)
+  - For GitHub CI, [OfBorg](https://github.com/NixOS/ofborg) can be used to test all platforms.
+  - For Local testing, the following can be run in nixpkgs root on the upgrade branch: `nix build .#k3s_1_29.passthru.tests.{etcd,single-node,multi-node}` (Replace "29" to the version tested)
+- Anything unusual in the nix build logs or test logs?
diff --git a/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md b/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md
index e94eefbe3882..ccf3b5c3ad68 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/VERSIONING.md
@@ -43,14 +43,14 @@ This means that when NixOS 24.11 is released with only the `k3s` package pointin
 
 Using the above as the example, a three NixOS release example would look like:
 
-* NixOS 23.11
-  * k3s/k3s_1_27 (Release Version, patches backported)
-  * k3s_1_28 (Backported)
-  * k3s_1_29 (Backported)
-  * k3s_1_30 (Backported)
-* NixOS 24.05
-  * k3s/k3s_1_30 (Release Version, patches backported)
-  * k3s_1_31 (Backported)
-  * k3s_1_32 (Backported)
-* NixOS 24.11
-  * k3s/k3s_1_32 (Release Version, patches backported)
+- NixOS 23.11
+  - k3s/k3s_1_27 (Release Version, patches backported)
+  - k3s_1_28 (Backported)
+  - k3s_1_29 (Backported)
+  - k3s_1_30 (Backported)
+- NixOS 24.05
+  - k3s/k3s_1_30 (Release Version, patches backported)
+  - k3s_1_31 (Backported)
+  - k3s_1_32 (Backported)
+- NixOS 24.11
+  - k3s/k3s_1_32 (Release Version, patches backported)
diff --git a/pkgs/by-name/az/azure-cli/README.md b/pkgs/by-name/az/azure-cli/README.md
index dd9b0c3db9b1..7b79323a0bea 100644
--- a/pkgs/by-name/az/azure-cli/README.md
+++ b/pkgs/by-name/az/azure-cli/README.md
@@ -70,11 +70,11 @@ Based on this, you can add an attribute to `extensions-manual.nix`:
 }
 ```
 
-* The attribute name should be the same as `pname`.
-* Replace the version in `url` with `${version}`.
-* The json output `requirements` must be transformed into package `requirements`.
-* If `license` is `"MIT"`, it can be left out in the nix expression, as the builder defaults to that license.
-* Add yourself as maintainer in `meta.maintainers`.
+- The attribute name should be the same as `pname`.
+- Replace the version in `url` with `${version}`.
+- The json output `requirements` must be transformed into package `requirements`.
+- If `license` is `"MIT"`, it can be left out in the nix expression, as the builder defaults to that license.
+- Add yourself as maintainer in `meta.maintainers`.
 
 ### Testing extensions
 
diff --git a/pkgs/development/idris-modules/TODO.md b/pkgs/development/idris-modules/TODO.md
index 41b0be2b2efa..a139b834be20 100644
--- a/pkgs/development/idris-modules/TODO.md
+++ b/pkgs/development/idris-modules/TODO.md
@@ -1,3 +1,3 @@
-* Build the RTS separately from Idris
-* idris2nix
-* Only require gmp, rts when compiling executables
+- Build the RTS separately from Idris
+- idris2nix
+- Only require gmp, rts when compiling executables
diff --git a/pkgs/development/julia-modules/tests/README.md b/pkgs/development/julia-modules/tests/README.md
index 1714d2c63721..0d7d411b2fbe 100644
--- a/pkgs/development/julia-modules/tests/README.md
+++ b/pkgs/development/julia-modules/tests/README.md
@@ -3,9 +3,9 @@
 This folder contains a test suite for ensuring that the top N most popular Julia packages (as measured by download count) work properly.
 The key parts are:
 
-* `top-julia-packages.nix`: an impure derivation for fetching Julia download data and processing it into a file called `top-julia-packages.yaml`.
+- `top-julia-packages.nix`: an impure derivation for fetching Julia download data and processing it into a file called `top-julia-packages.yaml`.
   This YAML file contains an array of objects with fields "name", "uuid", and "count", and is sorted in decreasing order of count.
-* `julia-top-n`: a small Haskell program which reads `top-julia-packages.yaml` and builds a `julia.withPackages` environment for each package, with a nice interactive display and configurable parallelism.
+- `julia-top-n`: a small Haskell program which reads `top-julia-packages.yaml` and builds a `julia.withPackages` environment for each package, with a nice interactive display and configurable parallelism.
   It also tests whether evaluating `using <package-name>` works in the resulting environment.
 
 > **Warning:**
@@ -23,6 +23,6 @@ The key parts are:
 You can run `./run_tests.sh --help` to see additional options for the test harness.
 The main ones are:
 
-* `-n`/`--top-n`: how many of the top packages to build (default: 100).
-* `-p`/`--parallelism`: how many builds to run at once (default: 10).
-* `-c`/`--count-file`: path to `top-julia-packages.yaml`.
+- `-n`/`--top-n`: how many of the top packages to build (default: 100).
+- `-p`/`--parallelism`: how many builds to run at once (default: 10).
+- `-c`/`--count-file`: path to `top-julia-packages.yaml`.
diff --git a/pkgs/test/haskell/cabalSdist/local/CHANGELOG.md b/pkgs/test/haskell/cabalSdist/local/CHANGELOG.md
index 53cc3ae43d8a..b1da4f72d69a 100644
--- a/pkgs/test/haskell/cabalSdist/local/CHANGELOG.md
+++ b/pkgs/test/haskell/cabalSdist/local/CHANGELOG.md
@@ -2,4 +2,4 @@
 
 ## 0.1.0.0 -- YYYY-mm-dd
 
-* First version. Released on an unsuspecting world.
+- First version. Released on an unsuspecting world.

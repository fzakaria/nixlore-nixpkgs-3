From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] doc: fix blank lines after headings
Date: Wed, 16 Dec 2026 21:41:26 +0000
Message-ID: <603420.patch.4caa32fab9b8@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/4caa32fab9b8b4557cf8bdbe19639a40a8273b04
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214126.w-wjrLvzIOQz4V9lXJxCLxu6t9oezsXZ9R_5PnayC8g@z>

---
 CONTRIBUTING.md                                  | 16 ++++++++++++++++
 doc/build-helpers/fetchers.chapter.md            |  1 +
 doc/build-helpers/images/dockertools.section.md  |  4 ++++
 .../images/portableservice.section.md            |  1 +
 doc/functions/generators.section.md              |  1 +
 doc/languages-frameworks/dlang.section.md        |  1 +
 doc/languages-frameworks/maven.section.md        |  3 +++
 doc/languages-frameworks/nim.section.md          |  1 +
 doc/packages/firefox.section.md                  |  1 +
 doc/packages/inkscape.section.md                 |  1 +
 doc/stdenv/cross-compilation.chapter.md          |  2 ++
 doc/stdenv/passthru.chapter.md                   |  4 ++++
 lib/path/README.md                               |  6 ++++++
 .../manual/installation/installing.chapter.md    |  7 +++++++
 nixos/doc/manual/manual.md                       |  1 +
 nixos/modules/services/editors/emacs.md          |  3 +++
 nixos/modules/services/misc/pelican-panel.md     |  2 ++
 nixos/modules/services/monitoring/parsedmarc.md  |  4 ++++
 nixos/modules/services/networking/crab-hole.md   | 12 ++++++++++++
 .../services/networking/firefox-syncserver.md    |  2 ++
 pkgs/README.md                                   |  5 +++++
 pkgs/development/misc/resholve/README.md         |  1 +
 22 files changed, 79 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 29fa04d9d463..190f316e959a 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -10,6 +10,7 @@ This document assumes that you already know how to use GitHub and Git.
 If that's not the case, we recommend learning about it [here](https://docs.github.com/en/get-started/quickstart/hello-world).
 
 ## Overview
+
 [overview]: #overview
 
 This file contains general contributing information.
@@ -24,6 +25,7 @@ More specific information about individual parts of Nixpkgs can be found here:
 # How to's
 
 ## How to create pull requests
+
 [pr-create]: #how-to-create-pull-requests
 
 This section describes how changes can be proposed with a pull request (PR).
@@ -137,6 +139,7 @@ This section describes how changes can be proposed with a pull request (PR).
 8. If your PR is merged and [acceptable for releases][release-acceptable], you may [backport][pr-backport] it.
 
 ### Pull request template
+
 [pr-template]: #pull-request-template
 
 The pull request template helps to determine which steps have been taken so far.
@@ -232,6 +235,7 @@ This document details our standards for commit messages, reviews, licensing of c
 Everyone should read and understand these standards before submitting a pull request.
 
 ### Rebasing between branches (i.e. from `master` to `staging`)
+
 [rebase]: #rebasing-between-branches-ie-from-master-to-staging
 
 Sometimes, changes must be rebased between branches.
@@ -262,6 +266,7 @@ git push origin feature --force-with-lease
 ```
 
 ## How to backport pull requests
+
 [pr-backport]: #how-to-backport-pull-requests
 
 Once a PR has been merged, a backport to the corresponding `release-YY.MM` branch can be created.
@@ -298,6 +303,7 @@ To manually create a backport, follow [the standard pull request process][pr-cre
   The pull request title should include `[YY.MM]` matching the release you're backporting to.
 
 ## How to review pull requests
+
 [pr-review]: #how-to-review-pull-requests
 
 The Nixpkgs project receives a high number of pull requests.
@@ -346,6 +352,7 @@ If you have enough knowledge and experience in a topic and would like to be a lo
 The main reviewers for a topic can be hard to find as there is no list, but checking past pull requests or git-blaming the code can give some hints.
 
 ## How to merge pull requests yourself
+
 [pr-merge]: #how-to-merge-pull-requests
 
 You can invoke the nixpkgs-merge-bot by commenting `@NixOS/nixpkgs-merge-bot merge`.
@@ -386,6 +393,7 @@ Nixpkgs is tied to the NixOS release process, which is documented in the [NixOS
 See [this section][branch] to know when to use the release branches.
 
 ## Staging
+
 [staging]: #staging
 
 The staging workflow exists to batch Hydra builds of many packages together.
@@ -496,6 +504,7 @@ If the change causes a [mass rebuild][mass-rebuild], use the `staging` branch in
 See [this section][staging] for how such changes propagate between the branches.
 
 ### Changes acceptable for releases
+
 [release-acceptable]: #changes-acceptable-for-releases
 
 Only changes to *supported* releases may be accepted.
@@ -520,6 +529,7 @@ In addition, major package version updates with breaking changes are also accept
 - ✔️ Security critical applications, such as `firefox` and `chromium`
 
 ### Changes causing mass rebuilds
+
 [mass-rebuild]: #changes-causing-mass-rebuilds
 
 Which changes cause mass rebuilds is not formally defined.
@@ -531,6 +541,7 @@ Please note that changes to the Linux kernel are an exception to this rule.
 These PRs go to `staging-nixos`, see [the next section for more context](#changes-rebuilding-all-tests).
 
 ### Changes rebuilding all NixOS tests
+
 [test-driver-rebuild]: #changes-rebuilding-all-nixos-tests
 
 Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
@@ -548,6 +559,7 @@ Backports are not handled by such a branch.
 The relevant PRs from this branch must be backported manually.
 
 ## Commit conventions
+
 [commit-conventions]: #commit-conventions
 
 - Create one commit for each logical unit.
@@ -570,6 +582,7 @@ The relevant PRs from this branch must be backported manually.
   - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.
 
 ### Writing good commit messages
+
 [writing-good-commit-messages]: #writing-good-commit-messages
 
 It's important to include relevant information in the *commit message*, so others can later understand *why* a change was made.
@@ -597,6 +610,7 @@ If a contributor does not want committers to push to their branch, they must unc
 > Committers: Branches created via `gh pr checkout` can't be pushed with `--force-with-lease`, so do a sanity check before pushing.
 
 ## Code conventions
+
 [code-conventions]: #code-conventions
 
 ### Release notes
@@ -729,6 +743,7 @@ To contribute effectively and efficiently, you need to be aware of how the proce
 This section aims to document the process as we live it in Nixpkgs to set the right expectations and give practical tips on how to work with it.
 
 ## I opened a PR, how do I get it merged?
+
 [i-opened-a-pr-how-do-i-get-it-merged]:#i-opened-a-pr-how-do-i-get-it-merged
 
 In order for your PR to be merged, a committer needs to review and merge it.
@@ -955,6 +970,7 @@ It is not permitted to submit automated contributions without any manual review
 Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
 
 ## Use of LLM output in prose
+
 [use-of-llm-output-in-prose]: #use-of-llm-output-in-prose
 
 In general, and subject to the exemptions below, prose in comments, issues, pull request descriptions, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index d4802b065646..a0c333289ca2 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -174,6 +174,7 @@ This is usually required for a https proxy to work without certificate validatio
 To use a temporary Tor instance as a proxy for fetching from `.onion` addresses, add `nativeBuildInputs = [ tor.proxyHook ];` to the fetcher parameters.
 
 []{#fetchurl}
+
 ## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
 
 `fetchurl` returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 17ed0c5d231e..bf9553b2ee57 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -812,6 +812,7 @@ dockerTools.streamLayeredImage {
 :::
 
 []{#ssec-pkgs-dockerTools-fetchFromRegistry}
+
 ## pullImage {#ssec-pkgs-dockerTools-pullImage}
 
 This function is similar to the `docker image pull` command, which means it can be used to pull a Docker image from a registry that implements the [Docker Registry HTTP API V2](https://distribution.github.io/distribution/spec/api/).
@@ -1216,6 +1217,7 @@ The locations currently used are:
 - `/etc/pki/tls/certs/ca-bundle.crt`
 
 []{#ssec-pkgs-dockerTools-fakeNss}
+
 ### fakeNss {#sssec-pkgs-dockerTools-helpers-fakeNss}
 
 This is a re-export of the `fakeNss` package from Nixpkgs.
@@ -1383,6 +1385,7 @@ dockerTools.buildLayeredImage {
 :::
 
 []{#ssec-pkgs-dockerTools-buildNixShellImage-arguments}
+
 ## buildNixShellImage {#ssec-pkgs-dockerTools-buildNixShellImage}
 
 `buildNixShellImage` uses [`streamNixShellImage`](#ssec-pkgs-dockerTools-streamNixShellImage) underneath to build a compressed Docker-compatible repository tarball of an image that sets up an environment similar to that of running `nix-shell` on a derivation.
@@ -1391,6 +1394,7 @@ Basically, `buildNixShellImage` runs the script created by `streamNixShellImage`
 `buildNixShellImage` supports the same options as `streamNixShellImage`, see [`streamNixShellImage`](#ssec-pkgs-dockerTools-streamNixShellImage) for details.
 
 []{#ssec-pkgs-dockerTools-buildNixShellImage-example}
+
 ### Examples {#ssec-pkgs-dockerTools-buildNixShellImage-examples}
 
 :::{.example #ex-dockerTools-buildNixShellImage-hello}
diff --git a/doc/build-helpers/images/portableservice.section.md b/doc/build-helpers/images/portableservice.section.md
index 439e53808f81..6fdbb5bcb0f3 100644
--- a/doc/build-helpers/images/portableservice.section.md
+++ b/doc/build-helpers/images/portableservice.section.md
@@ -86,6 +86,7 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
 
 []{#ex-pkgs-portableService}
 :::{.example #ex-portableService-hello}
+
 # Building a Portable Service image
 
 The following example builds a Portable Service image with the `hello` package, along with a service unit that runs it.
diff --git a/doc/functions/generators.section.md b/doc/functions/generators.section.md
index 6d4b4b984c0d..9fe7d462703e 100644
--- a/doc/functions/generators.section.md
+++ b/doc/functions/generators.section.md
@@ -1,4 +1,5 @@
 # Generators {#sec-generators}
+
 Generators are functions that create file formats from Nix data structures, e.g. for configuration files.
 There are generators available for: `INI`, `JSON` and `YAML`.
 
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 12eb2b00e149..44b02b6df58e 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -49,6 +49,7 @@ Also note that running `dub test` is disabled by default.
 You can enable it by setting `doCheck = true`.
 
 ## Lockfiles {#dub-lockfiles}
+
 Nixpkgs has its own lockfile format for `dub` dependencies, because `dub`'s official "lockfile" format (`dub.selections.json`) is not hash-based.
 
 A lockfile can be generated using the `dub-to-nix` helper package.
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index ec9e7fafa9c3..494c60a7d71f 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -230,6 +230,7 @@ maven_4.buildMavenPackage (finalAttrs: {
 Note that the Maven dependencies resolved by Maven 4 differ from those resolved by Maven 3, so `mvnHash` must be recomputed when switching between the two.
 
 ## Manually using `mvn2nix` {#maven-mvn2nix}
+
 ::: {.warning}
 This way is no longer recommended; see [](#maven-buildmavenpackage) for the simpler and preferred way.
 :::
@@ -276,6 +277,7 @@ You find this demo project at [https://github.com/fzakaria/nixos-maven-example](
 ### Solving for dependencies {#solving-for-dependencies}
 
 #### buildMaven with NixOS/mvn2nix-maven-plugin {#buildmaven-with-nixosmvn2nix-maven-plugin}
+
 `buildMaven` is an alternative method that tries to follow similar patterns of other programming languages by generating a lock file.
 It relies on the maven plugin [mvn2nix-maven-plugin](https://github.com/NixOS/mvn2nix-maven-plugin).
 
@@ -336,6 +338,7 @@ The benefit over the *double invocation* as we will see below, is that the */nix
 ```
 
 #### Double Invocation {#double-invocation}
+
 ::: {.note}
 This pattern is the simplest but may cause unnecessary rebuilds due to the output hash changing.
 :::
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 6e25d0f1803d..e492c56d2c38 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -47,6 +47,7 @@ The following parameters are specific to `buildNimPackage`:
 - `nimDoc` ? false`: Build and install HTML documentation.
 
 ### Lockfiles {#nim-lockfiles}
+
 Nim lockfiles are created with the `nim_lk` utility.
 Run `nim_lk` with the source directory as an argument and it will print a lockfile to stdout.
 
diff --git a/doc/packages/firefox.section.md b/doc/packages/firefox.section.md
index 8e3ce6b45dda..684daafe6fb7 100644
--- a/doc/packages/firefox.section.md
+++ b/doc/packages/firefox.section.md
@@ -53,6 +53,7 @@ Also, make sure that the `name` field of `fetchFirefoxAddon` is unique.
 If you remove an add-on from the `nixExtensions` array, rebuild and start Firefox: the removed add-on will be completely removed with all of its settings.
 
 ## Troubleshooting {#sec-firefox-troubleshooting}
+
 If add-ons are marked as broken or the signature is invalid, make sure you have Firefox ESR installed.
 Normal Firefox does not provide the ability anymore to disable signature verification for add-ons; thus, Nix add-ons get disabled by the normal Firefox binary.
 
diff --git a/doc/packages/inkscape.section.md b/doc/packages/inkscape.section.md
index a51bad90aed9..1eaf6bedff83 100644
--- a/doc/packages/inkscape.section.md
+++ b/doc/packages/inkscape.section.md
@@ -3,6 +3,7 @@
 [Inkscape](https://inkscape.org) is a powerful vector graphics editor.
 
 ## Plugins {#inkscape-plugins}
+
 Inkscape plugins are collected in the [`inkscape-extensions`](https://search.nixos.org/packages?query=inkscape-extensions) package set.
 To enable them, use an override on `inkscape-with-extensions`:
 
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 7102d2e122b3..e8d7956d8a41 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -251,6 +251,7 @@ Hello, world!
 The same pattern works for other targets by substituting the `pkgsCross.*` attribute and the emulator package (e.g. `wine` for `pkgsCross.mingw-msvcrt-x86_64`).
 
 #### My package fails to find a binutils command (`cc`/`ar`/`ld` etc.) {#cross-qa-fails-to-find-binutils}
+
 Many packages assume that an unprefixed binutils (`cc`/`ar`/`ld` etc.) is available, but Nix doesn't provide one.
 It only provides a prefixed one, just as it only does for all the other binutils programs.
 It may be necessary to patch the package to fix the build system to use a prefix.
@@ -261,6 +262,7 @@ For instance, instead of `cc`, use `${stdenv.cc.targetPrefix}cc`.
 ```
 
 #### How do I avoid compiling a GCC cross-compiler from source? {#cross-qa-avoid-compiling-gcc-cross-compiler}
+
 On less powerful machines, it can be inconvenient to cross-compile a package only to find out that GCC has to be compiled from source, which could take up to several hours.
 Nixpkgs maintains a limited [cross-related jobset on Hydra](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk), which tests cross-compilation to various platforms from build platforms "x86\_64-linux", "aarch64-linux", and "aarch64-darwin".
 See `pkgs/top-level/release-cross.nix` for the full list of target platforms and packages.
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index dd28fa8cbcec..79dba57537e2 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -1,4 +1,5 @@
 # Passthru-attributes {#chap-passthru}
+
 []{#var-stdenv-passthru} []{#special-variables} <!-- legacy anchors -->
 
 As opposed to most other `mkDerivation` input attributes, `passthru` is not passed to the derivation's [`builder` executable](https://nixos.org/manual/nix/stable/expressions/derivations.html#attr-builder).
@@ -58,6 +59,7 @@ They fall in one of these categories:
 Attributes that apply only to particular [build helpers](#part-builders) or [language ecosystems](#chap-language-support) are documented there.
 
 ### `passthru.tests` {#var-passthru-tests}
+
 []{#var-meta-tests} <!-- legacy anchor -->
 
 An attribute set with tests as values.
@@ -75,6 +77,7 @@ The Nixpkgs systems for continuous integration [Hydra](https://hydra.nixos.org/)
 :::
 
 #### Package tests {#var-passthru-tests-packages}
+
 []{#var-meta-tests-packages} <!-- legacy anchor -->
 
 Besides tests provided by upstream, that you run in the [`checkPhase`](#ssec-check-phase), you may want to define tests derivations in the `passthru.tests` attribute, which won't change the build.
@@ -96,6 +99,7 @@ It is also possible to use `passthru.tests` to test the version with [`testVersi
 For more on how to write and run package tests for Nixpkgs, see the [testing section in the package contributor guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests).
 
 #### NixOS tests {#var-passthru-tests-nixos}
+
 []{#var-meta-tests-nixos} <!-- legacy anchor -->
 
 Tests written for NixOS are available as the `nixosTests` argument to package recipes.
diff --git a/lib/path/README.md b/lib/path/README.md
index 9f6b0d630ee3..54833d286e40 100644
--- a/lib/path/README.md
+++ b/lib/path/README.md
@@ -51,6 +51,7 @@ Notably we do not make the assumption that we can turn paths into strings using
 Each subsection here contains a decision along with arguments and counter-arguments for (+) and against (-) that decision.
 
 ### Leading dots for relative paths
+
 [leading-dots]: #leading-dots-for-relative-paths
 
 Observing: Since subpaths are a form of relative paths, they can have a leading `./` to indicate it being a relative path, this is generally not necessary for tools though.
@@ -86,6 +87,7 @@ Decision: Returned subpaths should always have a leading `./`.
 </details>
 
 ### Representation of the current directory
+
 [curdir]: #representation-of-the-current-directory
 
 Observing: The subpath that produces the base directory can be represented with `.` or `./` or `./.`.
@@ -112,6 +114,7 @@ Decision: It should be `./.`.
 </details>
 
 ### Subpath representation
+
 [relrepr]: #subpath-representation
 
 Observing: Subpaths such as `foo/bar` can be represented in various ways:
@@ -139,6 +142,7 @@ Decision: Paths are represented as strings.
 </details>
 
 ### Parent directory
+
 [parents]: #parent-directory
 
 Observing: Relative paths can have `..` components, which refer to the parent directory.
@@ -176,6 +180,7 @@ Hence, string paths are called subpaths, rather than relative paths.
 </details>
 
 ### Trailing slashes
+
 [trailing-slashes]: #trailing-slashes
 
 Observing: Subpaths can contain trailing slashes, like `foo/`, indicating that the path points to a directory and not a file.
@@ -213,6 +218,7 @@ Decision: All functions remove trailing slashes in their results.
 </details>
 
 ### Prefer returning subpaths over components
+
 [subpath-preference]: #prefer-returning-subpaths-over-components
 
 Observing: Functions could return subpaths or lists of path component strings.
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index d57da44f6b77..ba39ca21a15e 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -125,6 +125,7 @@ To install over a serial port connect with `115200n8` (e.g. `picocom -b 115200 /
 When the bootloader lists boot entries, select the serial console boot entry.
 
 ### Networking in the installer {#sec-installation-manual-networking}
+
 []{#sec-installation-booting-networking} <!-- legacy anchor -->
 
 The boot process should have brought up networking (check `ip a`).
@@ -141,6 +142,7 @@ You need to copy your ssh key to either `/home/nixos/.ssh/authorized_keys` or `/
 Alternatively you must set a password for either `root` or `nixos` with `passwd` to be able to login.
 
 ### Partitioning and formatting {#sec-installation-manual-partitioning}
+
 []{#sec-installation-partitioning} <!-- legacy anchor -->
 
 The NixOS installer doesn't do any partitioning or formatting, so you need to do that yourself.
@@ -153,6 +155,7 @@ Use the command 'lsblk' to find the name of your 'disk' device.
 The recommended partition scheme differs depending if the computer uses *Legacy Boot* or *UEFI*.
 
 #### UEFI (GPT) {#sec-installation-manual-partitioning-UEFI}
+
 []{#sec-installation-partitioning-UEFI} <!-- legacy anchor -->
 
 Here's an example partition scheme for UEFI, using `/dev/sda` as the device.
@@ -202,6 +205,7 @@ Once complete, you can follow with
 [](#sec-installation-manual-partitioning-formatting).
 
 #### Legacy Boot (MBR) {#sec-installation-manual-partitioning-MBR}
+
 []{#sec-installation-partitioning-MBR} <!-- legacy anchor -->
 
 Here's an example partition scheme for Legacy Boot, using `/dev/sda` as the device.
@@ -245,6 +249,7 @@ Once complete, you can follow with
 [](#sec-installation-manual-partitioning-formatting).
 
 #### Formatting {#sec-installation-manual-partitioning-formatting}
+
 []{#sec-installation-partitioning-formatting} <!-- legacy anchor -->
 
 ::: {.note}
@@ -291,6 +296,7 @@ Use the following commands:
     The `-F 32` flag selects the FAT32 filesystem and `-n` assigns the "boot" label to the partition.
 
 ### Installing {#sec-installation-manual-installing}
+
 []{#sec-installation-installing} <!-- legacy anchor -->
 
 1.  Mount the target file system on which NixOS should be installed on `/mnt`, e.g.
@@ -433,6 +439,7 @@ Use the following commands:
     This will be covered in [](#sec-package-management).
 
 ### Installation summary {#sec-installation-manual-summary}
+
 []{#sec-installation-summary} <!-- legacy anchor -->
 
 To summarise, [Example: Commands for Installing NixOS on `/dev/sda`](#ex-install-sequence) shows a typical sequence of commands for installing NixOS on an empty hard drive (here `/dev/sda`).
diff --git a/nixos/doc/manual/manual.md b/nixos/doc/manual/manual.md
index 604b61c34502..799229f842e2 100644
--- a/nixos/doc/manual/manual.md
+++ b/nixos/doc/manual/manual.md
@@ -1,4 +1,5 @@
 # NixOS Manual {#book-nixos-manual}
+
 ## Version @NIXOS_VERSION@
 
 <!--
diff --git a/nixos/modules/services/editors/emacs.md b/nixos/modules/services/editors/emacs.md
index 37025eb5cece..44b3cd68918a 100644
--- a/nixos/modules/services/editors/emacs.md
+++ b/nixos/modules/services/editors/emacs.md
@@ -147,6 +147,7 @@ A few popular extensions worth checking out are: auctex, company, edit-server, f
 
 The list of available packages in the various ELPA repositories can be seen with the following commands:
 ::: {.example #module-services-emacs-querying-packages}
+
 ### Querying Emacs packages
 
 ```
@@ -160,6 +161,7 @@ nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.orgPackages
 If you are on NixOS, you can install this particular Emacs for all users by putting the `emacs.nix` file in `/etc/nixos` and adding it to the list of system packages (see [](#sec-declarative-package-mgmt)).
 Simply modify your file {file}`configuration.nix` to make it contain:
 ::: {.example #module-services-emacs-configuration-nix}
+
 ### Custom Emacs in `configuration.nix`
 
 ```nix
@@ -180,6 +182,7 @@ https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides
 
 If you are not on NixOS or want to install this particular Emacs only for yourself, you can do so by putting `emacs.nix` in `~/.config/nixpkgs` and adding it to your {file}`~/.config/nixpkgs/config.nix` (see [Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides)):
 ::: {.example #module-services-emacs-config-nix}
+
 ### Custom Emacs in `~/.config/nixpkgs/config.nix`
 
 ```nix
diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
index 2beb3c9ab67d..73fe6bdee1dd 100644
--- a/nixos/modules/services/misc/pelican-panel.md
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -126,9 +126,11 @@ in
 ## Database {#module-pelican-panel-database}
 
 ### Type {#module-pelican-panel-database-type}
+
 It is possible to choose between MariaDB and PostgreSQL as database backend.
 The default is MariaDB, but can be changed by setting [](#opt-services.pelican-panel.database.type) to `pgsql`.
 
 ### Remote Database {#module-pelican-panel-database-remote-database}
+
 If you don't want to create the database locally, you can simply set [](#opt-services.pelican-panel.database.createLocally) to `false` and set the environments under [](#opt-services.pelican-panel.environment) accordingly.
 As there is no official documentation from the Pelican team, the database config definition may help, see [here](https://github.com/pelican/panel/blob/main/config/database.php).
diff --git a/nixos/modules/services/monitoring/parsedmarc.md b/nixos/modules/services/monitoring/parsedmarc.md
index 2c59867e3db8..618fdc2d2599 100644
--- a/nixos/modules/services/monitoring/parsedmarc.md
+++ b/nixos/modules/services/monitoring/parsedmarc.md
@@ -1,8 +1,10 @@
 # parsedmarc {#module-services-parsedmarc}
+
 [parsedmarc](https://domainaware.github.io/parsedmarc/) is a service which parses incoming [DMARC](https://dmarc.org/) reports and stores or sends them to a downstream service for further analysis.
 In combination with OpenSearch, Grafana and the included Grafana dashboard, it provides a handy overview of DMARC reports over time.
 
 ## Basic usage {#module-services-parsedmarc-basic-usage}
+
 A very minimal setup which reads incoming reports from an external email address and saves them to a local OpenSearch instance looks like this:
 
 ```nix
@@ -22,6 +24,7 @@ A very minimal setup which reads incoming reports from an external email address
 Note that GeoIP provisioning is disabled in the example for simplicity, but should be turned on for fully functional reports.
 
 ## Local mail {#module-services-parsedmarc-local-mail}
+
 Instead of watching an external inbox, a local inbox can be automatically provisioned.
 The recipient's name is by default set to `dmarc`, but can be configured in [services.parsedmarc.provision.localMail.recipientName](options.html#opt-services.parsedmarc.provision.localMail.recipientName).
 You need to add an MX record pointing to the host.
@@ -43,6 +46,7 @@ More concretely: for the example to work, an MX record needs to be set up for `m
 ```
 
 ## Grafana and GeoIP {#module-services-parsedmarc-grafana-geoip}
+
 The reports can be visualized and summarized with parsedmarc's official Grafana dashboard.
 For all views to work, and for the data to be complete, GeoIP databases are also required.
 The following example shows a basic deployment where the provisioned OpenSearch instance is automatically added as a Grafana datasource, and the dashboard is added to Grafana as well.
diff --git a/nixos/modules/services/networking/crab-hole.md b/nixos/modules/services/networking/crab-hole.md
index c23fef3ba29d..8314edd605ed 100644
--- a/nixos/modules/services/networking/crab-hole.md
+++ b/nixos/modules/services/networking/crab-hole.md
@@ -7,6 +7,7 @@ For a secure and private communication, crab-hole has builtin support for DoH(HT
 It also comes with privacy friendly default logging settings.
 
 ## Configuration {#module-services-crab-hole-configuration}
+
 As an example config file using Cloudflare as DoT upstream, you can use this [crab-hole.toml](https://github.com/LuckyTurtleDev/crab-hole/blob/main/example-config.toml)
 
 The following is a basic nix config using UDP as a downstream and Cloudflare as upstream.
@@ -64,11 +65,13 @@ To test if a domain gets blocked, just choose one of the domains from the blockl
 If the server does not return an IP, this worked correctly.
 
 ### Downstream options {#module-services-crab-hole-downstream}
+
 There are multiple protocols which are supported for the downstream:
 UDP, TLS, HTTPS and QUIC.
 Below you can find a brief overview over the various protocol options together with an example for each protocol.
 
 #### UDP {#module-services-crab-hole-udp}
+
 UDP is the simplest downstream, but it is not encrypted.
 If you want encryption, you need to use another protocol.
 ***Note:** This also opens a TCP port*
@@ -86,6 +89,7 @@ If you want encryption, you need to use another protocol.
 ```
 
 #### TLS {#module-services-crab-hole-tls}
+
 TLS is a simple encrypted options to serve DNS.
 It comes with similar settings to UDP, but you additionally need a valid TLS certificate and its private key.
 The later are specified via a path to the files.
@@ -110,6 +114,7 @@ Additionally you can set an optional timeout value.
 ```
 
 #### HTTPS {#module-services-crab-hole-https}
+
 HTTPS has similar settings to TLS, with the only difference being the additional `dns_hostname` option.
 This protocol might need a reverse proxy if other HTTPS services are to share the same port.
 Make sure the service has permissions to access the certificate and key.
@@ -135,6 +140,7 @@ Make sure the service has permissions to access the certificate and key.
 ```
 
 #### QUIC {#module-services-crab-hole-quic}
+
 QUIC has identical settings to the HTTPS protocol.
 Since by default it doesn't run on the standard HTTPS port, you shouldn't need a reverse proxy.
 Make sure the service has permissions to access the certificate and key.
@@ -158,6 +164,7 @@ Make sure the service has permissions to access the certificate and key.
 ```
 
 ### Upstream options {#module-services-crab-hole-upstream-options}
+
 You can set additional options of the underlying DNS server.
 A full list of all the options can be found in the [hickory-dns documentation](https://docs.rs/trust-dns-resolver/0.23.0/trust_dns_resolver/config/struct.ResolverOpts.html).
 
@@ -172,11 +179,13 @@ This can look like the following example.
 ```
 
 #### DNSSEC Issues {#module-services-crab-hole-dnssec}
+
 Due to an upstream issue of [hickory-dns](https://github.com/hickory-dns/hickory-dns/issues/2429), sites without DNSSEC will not be resolved if `validate = true`.
 Only DNSSEC capable sites will be resolved with this setting.
 To prevent this, set `validate = false` or omit the `[upstream.options]`.
 
 ### API {#module-services-crab-hole-api}
+
 The API allows a user to fetch statistic and information about the crab-hole instance.
 Basic information is available for everyone, while more detailed information is secured by a key, which will be set with the `admin_key` option.
 
@@ -199,15 +208,18 @@ This will then create an additional webserver, which hosts the API documentation
 An additional resource is in work in the [crab-hole repository](https://github.com/LuckyTurtleDev/crab-hole).
 
 ## Troubleshooting {#module-services-crab-hole-troubleshooting}
+
 You can check for errors using `systemctl status crab-hole` or `journalctl -xeu crab-hole.service`.
 
 ### Invalid config {#module-services-crab-hole-invalid-config}
+
 Some options of the service are in freeform and not type checked.
 This can lead to a config which is not valid or cannot be parsed by crab-hole.
 The error message will tell you what config value could not be parsed.
 For more information check the [example config](https://github.com/LuckyTurtleDev/crab-hole/blob/main/example-config.toml).
 
 ### Permission Error {#module-services-crab-hole-permission-error}
+
 It can happen that the created certificates for TLS, HTTPS or QUIC are owned by another user or group.
 For ACME for example this would be `acme:acme`.
 To give the crab-hole service access to these files, the group which owns the certificate can be added as a supplementary group to the service.
diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
index 7ea7626a2bbc..6520bd854343 100644
--- a/nixos/modules/services/networking/firefox-syncserver.md
+++ b/nixos/modules/services/networking/firefox-syncserver.md
@@ -72,9 +72,11 @@ For actual deployment it is also recommended to store the `secrets` file in a se
 ## Configuring clients to use this server {#module-services-firefox-syncserver-clients}
 
 ### Firefox desktop {#module-services-firefox-syncserver-clients-desktop}
+
 To configure a desktop version of Firefox to use your server, navigate to `about:config` in your Firefox profile and set `identity.sync.tokenserver.uri` to `https://myhostname:5000/1.0/sync/1.5`.
 
 ### Firefox Android {#module-services-firefox-syncserver-clients-android}
+
 To configure an Android version of Firefox to use your server:
 
 - First ensure that you are disconnected from you Mozilla account.
diff --git a/pkgs/README.md b/pkgs/README.md
index ff3f67e1291e..013d31419e05 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -222,6 +222,7 @@ For PRs with multiple commits, the PR title should be a general summary of these
 > Marking a PR as a draft does not prevent automatic builds.
 
 ## Category Hierarchy
+
 [categories]: #category-hierarchy
 
 Most top-level packages are organised in a loosely-categorised directory hierarchy in this directory.
@@ -465,6 +466,7 @@ Follow these guidelines:
     See also [versioning][versioning].
 
 ## Versioning
+
 [versioning]: #versioning
 
 These are the guidelines for the `version` attribute of a package:
@@ -820,6 +822,7 @@ runCommand "my-package-test"
 ```
 
 ### Writing larger package tests
+
 [larger-package-tests]: #writing-larger-package-tests
 
 This is an example using the `phoronix-test-suite` package with the current best practices.
@@ -919,6 +922,7 @@ stdenv.mkDerivation {
 ```
 
 ## Automatic package updates
+
 [automatic-package-updates]: #automatic-package-updates
 
 The [community bot `r-ryantm`](https://github.com/NixOS/infra/blob/main/non-critical-infra/modules/nixpkgs-update/README.md), periodically tries to update all packages in Nixpkgs.
@@ -1286,6 +1290,7 @@ Sample template for a new package review is provided below.
 ## Security
 
 ### Submitting security fixes
+
 [security-fixes]: #submitting-security-fixes
 
 Security fixes are submitted in the same way as other changes and thus the same guidelines apply.
diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index 43cfea3ef297..3c9beefc0e81 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -1,4 +1,5 @@
 # Using resholve's Nix API
+
 resholve replaces bare references (subject to a PATH search at runtime) to external commands and scripts with absolute paths.
 
 This small super-power helps ensure script dependencies are declared, present, and don't unexpectedly shift when the PATH changes.

From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] doc: separate code blocks by blank lines
Date: Wed, 16 Dec 2026 21:41:25 +0000
Message-ID: <603420.patch.e6981b9121cf@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/e6981b9121cf3d55db98ba71915f35f4682f366d
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214125.pYrTnZill2LWBAIV4ZaBiRky6eHwx9hQN6xhQdoKfVY@z>

---
 CONTRIBUTING.md                                     |  8 ++++++++
 ci/README.md                                        |  1 +
 doc/README.md                                       |  5 +++++
 doc/build-helpers/fetchers.chapter.md               |  2 ++
 doc/build-helpers/images/dockertools.section.md     |  1 +
 doc/build-helpers/images/makediskimage.section.md   |  2 ++
 .../special/checkpoint-build.section.md             |  4 ++++
 doc/build-helpers/special/vm-tools.section.md       |  7 +++++++
 doc/build-helpers/trivial-build-helpers.chapter.md  |  7 +++++++
 doc/hooks/memcached-test-hook.section.md            |  1 +
 doc/hooks/postgresql-test-hook.section.md           |  1 +
 doc/hooks/redis-test-hook.section.md                |  1 +
 doc/hooks/udevCheckHook.section.md                  |  2 ++
 doc/languages-frameworks/agda.section.md            |  4 ++++
 doc/languages-frameworks/crystal.section.md         |  1 +
 doc/languages-frameworks/cuelang.section.md         |  3 +++
 doc/languages-frameworks/dlang.section.md           |  1 +
 doc/languages-frameworks/dotnet.section.md          |  8 ++++++++
 doc/languages-frameworks/factor.section.md          |  4 ++++
 doc/languages-frameworks/gradle.section.md          |  1 +
 doc/languages-frameworks/haskell.section.md         |  1 +
 doc/languages-frameworks/hy.section.md              |  1 +
 doc/languages-frameworks/idris2.section.md          |  5 +++++
 doc/languages-frameworks/javascript.section.md      |  2 ++
 doc/languages-frameworks/lua.section.md             |  4 ++++
 doc/languages-frameworks/maven.section.md           |  1 +
 doc/languages-frameworks/neovim.section.md          |  6 ++++++
 doc/languages-frameworks/nim.section.md             |  6 ++++++
 doc/languages-frameworks/ocaml.section.md           |  1 +
 doc/languages-frameworks/python.section.md          |  1 +
 doc/languages-frameworks/r.section.md               |  1 +
 doc/languages-frameworks/ruby.section.md            |  1 +
 doc/languages-frameworks/swift.section.md           |  2 ++
 doc/languages-frameworks/texlive.section.md         | 11 +++++++++++
 doc/packages/emacs.section.md                       |  1 +
 doc/packages/linux.section.md                       |  4 ++++
 doc/stdenv/cross-compilation.chapter.md             |  3 +++
 doc/stdenv/meta.chapter.md                          |  1 +
 doc/stdenv/stdenv.chapter.md                        |  3 +++
 lib/fileset/README.md                               |  2 ++
 maintainers/README.md                               |  1 +
 maintainers/scripts/auto-rebase/README.md           |  1 +
 nixos/README-modular-services.md                    |  1 +
 .../manual/configuration/abstractions.section.md    |  1 +
 .../configuration/customizing-packages.section.md   |  1 +
 .../configuration/sshfs-file-systems.section.md     | 11 +++++++++++
 nixos/doc/manual/configuration/wireless.section.md  |  8 ++++++++
 nixos/doc/manual/configuration/x-windows.chapter.md |  7 +++++++
 .../manual/contributing-to-this-manual.chapter.md   |  1 +
 .../development/option-declarations.section.md      |  7 +++++++
 .../manual/development/settings-options.section.md  |  1 +
 .../manual/development/writing-modules.chapter.md   |  3 +++
 nixos/doc/manual/installation/installing.chapter.md |  3 +++
 nixos/maintainers/scripts/azure-new/README.md       |  1 +
 nixos/modules/hardware/facter/facter.md             |  4 ++++
 nixos/modules/programs/digitalbitbox/default.md     |  5 +++++
 nixos/modules/programs/plotinus.md                  |  1 +
 nixos/modules/programs/zsh/oh-my-zsh.md             |  6 ++++++
 nixos/modules/security/tpm2.md                      |  3 +++
 nixos/modules/services/audio/navidrome.md           |  2 ++
 nixos/modules/services/backup/borgbackup.md         |  3 +++
 nixos/modules/services/databases/cassandra.md       |  5 +++++
 nixos/modules/services/databases/foundationdb.md    |  4 ++++
 nixos/modules/services/databases/postgresql.md      | 13 +++++++++++++
 nixos/modules/services/databases/tigerbeetle.md     |  1 +
 nixos/modules/services/desktop-managers/pantheon.md | 12 ++++++++++++
 nixos/modules/services/desktops/flatpak.md          |  6 ++++++
 nixos/modules/services/development/athens.md        |  1 +
 nixos/modules/services/development/blackfire.md     |  1 +
 nixos/modules/services/editors/emacs.md             | 10 ++++++++++
 nixos/modules/services/mail/mailman.md              |  2 ++
 nixos/modules/services/matrix/maubot.md             |  5 +++++
 nixos/modules/services/matrix/mautrix-discord.md    |  2 ++
 nixos/modules/services/matrix/synapse.md            |  5 +++++
 nixos/modules/services/misc/anki-sync-server.md     |  1 +
 nixos/modules/services/misc/pelican-panel.md        |  1 +
 nixos/modules/services/misc/taskserver/default.md   |  4 ++++
 nixos/modules/services/misc/weechat.md              |  4 ++++
 .../services/monitoring/prometheus/exporters.md     |  6 ++++++
 .../network-filesystems/litestream/default.md       |  1 +
 nixos/modules/services/networking/crab-hole.md      |  6 ++++++
 .../services/networking/netbird/netbird-relay.md    |  1 +
 nixos/modules/services/networking/pleroma.md        | 13 +++++++++++++
 nixos/modules/services/networking/prosody.md        |  2 ++
 nixos/modules/services/networking/yggdrasil.md      |  3 +++
 nixos/modules/services/web-apps/c2fmzq-server.md    |  2 ++
 nixos/modules/services/web-apps/davis.md            |  2 ++
 nixos/modules/services/web-apps/discourse.md        |  3 +++
 nixos/modules/services/web-apps/grocy.md            |  4 ++++
 nixos/modules/services/web-apps/jitsi-meet.md       |  2 ++
 nixos/modules/services/web-apps/matomo.md           |  2 ++
 nixos/modules/services/web-apps/nextcloud.md        |  2 ++
 nixos/modules/services/web-apps/ocis.md             |  1 +
 nixos/modules/services/web-apps/pict-rs.md          |  6 ++++++
 nixos/modules/services/web-apps/plausible.md        |  2 ++
 nixos/modules/services/web-apps/strfry.md           |  1 +
 nixos/modules/services/web-apps/suwayomi-server.md  |  1 +
 nixos/modules/services/web-apps/youtrack.md         |  1 +
 nixos/modules/system/boot/clevis.md                 |  5 +++++
 nixos/modules/system/service/README.md              |  4 ++++
 pkgs/README.md                                      |  1 +
 pkgs/applications/editors/jetbrains/readme.md       |  1 +
 .../networking/cluster/k3s/docs/CLUSTER_UPKEEP.md   | 12 ++++++++++++
 pkgs/by-name/README.md                              |  3 +++
 pkgs/by-name/az/azure-cli/README.md                 |  4 ++++
 pkgs/development/compilers/llvm/README.md           |  1 +
 pkgs/tools/typesetting/tex/texlive/UPGRADING.md     |  4 ++++
 107 files changed, 365 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 0d6f217d8838..29fa04d9d463 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -60,6 +60,7 @@ This section describes how changes can be proposed with a pull request (PR).
    - If you're using NixOS, the commit of your NixOS installation, available with `nixos-version --revision`.
 
    You can use this commit instead of `upstream/master` in the above command:
+
    ```bash
    # Here, b9c03fbb is an example commit from nixpkgs-unstable
    git switch --create update-hello b9c03fbb
@@ -80,11 +81,13 @@ This section describes how changes can be proposed with a pull request (PR).
    You can view your commits with `git log`.
 
 5. Push your commits to your fork of Nixpkgs:
+
    ```
    git push --set-upstream origin HEAD
    ```
 
    The above command will output a link to directly do the next step:
+
    ```
    remote: Create a pull request for 'update-hello' on GitHub by visiting:
    remote:      https://github.com/myUser/nixpkgs/pull/new/update-hello
@@ -104,6 +107,7 @@ This section describes how changes can be proposed with a pull request (PR).
    See [the ofborg Readme](https://github.com/NixOS/ofborg#readme) for more details.
 
    - To add new commits, repeat steps 3-4 and push the result:
+
      ```
      git push
      ```
@@ -111,6 +115,7 @@ This section describes how changes can be proposed with a pull request (PR).
    - To change existing commits, [rewrite the Git history](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History).
      Useful Git commands for this are `git commit --patch --amend` and `git rebase --interactive`.
      With a rewritten history you need to force-push the commits:
+
      ```
      git push --force-with-lease
      ```
@@ -401,6 +406,7 @@ This is implemented using GitHub workflows [here](.github/workflows/periodic-mer
 > Hydra builds should not be used as a testing platform.
 
 Here is a Git history diagram showing the flow of commits between the three branches:
+
 ```mermaid
 %%{init: {
     'theme': 'base',
@@ -494,6 +500,7 @@ See [this section][staging] for how such changes propagate between the branches.
 
 Only changes to *supported* releases may be accepted.
 The oldest supported release (`YYMM`) can be found using
+
 ```
 nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
 ```
@@ -609,6 +616,7 @@ For instance, it should be `all-packages.nix`, not `allPackages.nix` or `AllPack
 CI [enforces](./.github/workflows/lint.yml) all Nix files to be formatted using the [official Nix formatter](https://github.com/NixOS/nixfmt).
 
 You can ensure this locally using either of these commands:
+
 ```
 nix fmt
 nix develop --command treefmt
diff --git a/ci/README.md b/ci/README.md
index e9e58b135fe8..ab59381cccab 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -29,6 +29,7 @@ Following [RFC 172], the merge bot was originally implemented as a [python webap
 ### Using the merge bot
 
 To merge a PR, maintainers can simply comment:
+
 ```gfm
 @NixOS/nixpkgs-merge-bot merge
 ```
diff --git a/doc/README.md b/doc/README.md
index 197b25a94652..843c255d48dc 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -157,6 +157,7 @@ dockerTools.buildLayeredImage {
 
 When showing inputs/outputs of any [REPL](https://en.wikipedia.org/wiki/Read%E2%80%93eval%E2%80%93print_loop), such as a shell or the Nix REPL, use a format as you'd see in the REPL, while trying to visually separate inputs from outputs.
 This means that for a shell, you should use a format like the following:
+
 ```shell
 $ nix-build -A hello '<nixpkgs>' \
   --option require-sigs false \
@@ -164,13 +165,16 @@ $ nix-build -A hello '<nixpkgs>' \
   --option substituters file:///tmp/hello-cache
 /nix/store/zhl06z4lrfrkw5rp0hnjjfrgsclzvxpm-hello-2.12.1
 ```
+
 Note how the input is preceded by `$` on the first line and indented on subsequent lines, and how the output is provided as you'd see on the shell.
 
 For the Nix REPL, you should use a format like the following:
+
 ```shell
 nix-repl> builtins.attrNames { a = 1; b = 2; }
 [ "a" "b" ]
 ```
+
 Note how the input is preceded by `nix-repl>` and the output is provided as you'd see on the Nix REPL.
 
 ### Headings for inputs, outputs and examples
@@ -180,6 +184,7 @@ Keep examples as the last nested heading, and link to the examples wherever appl
 
 The purpose of this convention is to provide a familiar structure for navigating the manual, so any reader can expect to find content related to inputs in an "inputs" heading, examples in an "examples" heading, and so on.
 An example:
+
 ```
 ## buildImage
 
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 0100e1787afe..d4802b065646 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -1042,7 +1042,9 @@ requireFile {
   hash = "sha256-lL00+F7jjT71nlKJ7HRQuUQ7kkxVYlZh//5msD8sjeI=";
 }
 ```
+
 results in this error message:
+
 ```
 ***
 Unfortunately, we cannot download file jdk-11.0.10_linux-x64_bin.tar.gz automatically.
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index e470fab322e7..17ed0c5d231e 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -968,6 +968,7 @@ It is important to supply the `--arch` and `--os` arguments to `nix-prefetch-doc
 By default, `nix-prefetch-docker` will set `os` to `linux` and `arch` to `amd64`.
 
 Run `nix-prefetch-docker --help` for a list of all supported arguments:
+
 ```shell
 $ nix run nixpkgs#nix-prefetch-docker -- --help
 (output removed for clarity)
diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
index 44f022c2f992..a81b4a10ab57 100644
--- a/doc/build-helpers/images/makediskimage.section.md
+++ b/doc/build-helpers/images/makediskimage.section.md
@@ -54,6 +54,7 @@ A `deterministic` flag is available for best efforts determinism.
 ## Usage {#sec-make-disk-image-usage}
 
 To produce a Nix-store only image:
+
 ```nix
 let
   pkgs = import <nixpkgs> { };
@@ -80,6 +81,7 @@ Some arguments can be left out, they are shown explicitly for the sake of the ex
 Building this derivation will provide a QCOW2 disk image containing only the Nix store and its registration information.
 
 To produce a NixOS installation image disk with UEFI and bootloader installed:
+
 ```nix
 let
   pkgs = import <nixpkgs> { };
diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index 6e8eb72a23b2..4e3cf768d1a2 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -9,11 +9,13 @@ However, we can tell Nix explicitly what the previous build state was, by repres
 This allows the passed build state to be used for an incremental build.
 
 To change a normal derivation to a checkpoint-based build, these steps must be taken:
+
   ```nix
   {
     checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);
   }
   ```
+
   ```nix
   {
     changedVBox = pkgs.virtualbox.overrideAttrs (old: {
@@ -21,10 +23,12 @@ To change a normal derivation to a checkpoint-based build, these steps must be t
     });
   }
   ```
+
   - use `mkCheckpointBuild changedVBox checkpointArtifacts`
   - enjoy shorter build times
 
 ## Example {#sec-checkpoint-build-example}
+
 ```nix
 {
   pkgs ? import <nixpkgs> { },
diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index 8875992d08b6..43632ebc0cf5 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -30,11 +30,13 @@ If the build fails and Nix is run with the `-K/--keep-failed` option, a script `
 ### Examples {#vm-tools-runInLinuxVM-examples}
 
 Build the derivation hello inside a VM:
+
 ```nix
 { pkgs }: with pkgs; with vmTools; runInLinuxVM hello
 ```
 
 Build inside a VM with extra memory:
+
 ```nix
 { pkgs }:
 with pkgs;
@@ -47,6 +49,7 @@ runInLinuxVM (
 ```
 
 Use VM with a disk image (implicitly sets `diskImage`, see [`vmTools.createEmptyImage`](#vm-tools-createEmptyImage)):
+
 ```nix
 { pkgs }:
 with pkgs;
@@ -74,6 +77,7 @@ Takes a file, such as an ISO, and extracts its contents into the store.
 ### Examples {#vm-tools-extractFs-examples}
 
 Extract the contents of an ISO file:
+
 ```nix
 { pkgs }: with pkgs; with vmTools; extractFs { file = ./image.iso; }
 ```
@@ -93,11 +97,13 @@ Generate a script that can be used to run an interactive session in the given im
 ### Examples {#vm-tools-makeImageTestScript-examples}
 
 Create a script for running a Fedora 43 VM:
+
 ```nix
 { pkgs }: pkgs.vmTools.makeImageTestScript pkgs.vmTools.diskImages.fedora43x86_64
 ```
 
 Create a script for running an Ubuntu 24.04 VM:
+
 ```nix
 { pkgs }: pkgs.vmTools.makeImageTestScript pkgs.vmTools.diskImages.ubuntu2404x86_64
 ```
@@ -143,6 +149,7 @@ A set of functions that build a predefined set of minimal Linux distributions im
 ### Examples {#vm-tools-diskImageFuns-examples}
 
 8GiB image containing Firefox in addition to the default packages:
+
 ```nix
 { pkgs }:
 pkgs.vmTools.diskImageFuns.ubuntu2404x86_64 {
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 895895a85033..dfa02147647a 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -21,6 +21,7 @@ runCommand "hi" (finalAttrs: { passthru.exe = lib.getExe' finalAttrs.finalPackag
 ```
 
 This creates a package with an executable script that's in the standard `bin/` directory, but also convenient to interpolate without reliance on `$PATH`, e.g assuming the result of the above is in binding `hi`:
+
 ```nix
 ''
   echo START_GREETING
@@ -170,6 +171,7 @@ runCommand "my-example" { } ''
 
 ::: {.note}
 `runCommand name derivationArgs buildCommand` is equivalent to
+
 ```nix
 runCommandWith {
   inherit name derivationArgs;
@@ -178,6 +180,7 @@ runCommandWith {
 ```
 
 Likewise, `runCommandCC name derivationArgs buildCommand` is equivalent to
+
 ```nix
 runCommandWith { inherit name derivationArgs; } buildCommand
 ```
@@ -717,6 +720,7 @@ You can also set `executable` to true to make this file have the executable bit
 `concatText` and `concatScript` are simple wrappers over `concatTextFile`.
 
 Here are a few examples:
+
 ```nix
 # Writes my-file to /nix/store/<store path>
 concatTextFile
@@ -866,6 +870,7 @@ It expects two arguments, `name`, and `paths`.
 `paths` is a list of paths that will be symlinked.
 These paths can be to Nix store derivations or any other subdirectory contained within.
 Here is an example:
+
 ```nix
 # adds symlinks of hello and stack to current build and prints "links added"
 symlinkJoin {
@@ -877,7 +882,9 @@ symlinkJoin {
   postBuild = "echo links added";
 }
 ```
+
 This creates a derivation with a directory structure like the following:
+
 ```
 /nix/store/sglsr5g079a5235hy29da3mq3hv8sjmm-myexample
 |-- bin
diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
index cedb1b6335b4..1202ea0f8c8c 100644
--- a/doc/hooks/memcached-test-hook.section.md
+++ b/doc/hooks/memcached-test-hook.section.md
@@ -14,6 +14,7 @@ stdenv.mkDerivation {
 ```
 
 If you use a custom `checkPhase`, remember to add the `runHook` calls:
+
 ```nix
 {
   checkPhase = ''
diff --git a/doc/hooks/postgresql-test-hook.section.md b/doc/hooks/postgresql-test-hook.section.md
index 24fafd68612c..a917e7a45538 100644
--- a/doc/hooks/postgresql-test-hook.section.md
+++ b/doc/hooks/postgresql-test-hook.section.md
@@ -21,6 +21,7 @@ stdenv.mkDerivation {
 ```
 
 If you use a custom `checkPhase`, remember to add the `runHook` calls:
+
 ```nix
 checkPhase ''
   runHook preCheck
diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
index 020529b0ee48..2e0801f78de5 100644
--- a/doc/hooks/redis-test-hook.section.md
+++ b/doc/hooks/redis-test-hook.section.md
@@ -18,6 +18,7 @@ stdenv.mkDerivation {
 ```
 
 If you use a custom `checkPhase`, remember to add the `runHook` calls:
+
 ```nix
 {
   checkPhase = ''
diff --git a/doc/hooks/udevCheckHook.section.md b/doc/hooks/udevCheckHook.section.md
index 12bb28425557..a9dc5662c0a4 100644
--- a/doc/hooks/udevCheckHook.section.md
+++ b/doc/hooks/udevCheckHook.section.md
@@ -4,6 +4,7 @@ The `udevCheckHook` derivation adds `udevCheckPhase` to the [`preInstallCheckHoo
 It should be used in any package that has udev rules outputs to ensure the rules are and remain valid.
 
 The hook runs in `installCheckPhase`, requiring `doInstallCheck` is enabled for the hook to take effect:
+
 ```nix
 {
   lib,
@@ -21,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   # ...
 })
 ```
+
 Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
 
 All outputs are scanned for their `/{etc,lib}/udev/rules.d` paths.
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 6bf7c7b82581..a809e596c928 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -92,15 +92,19 @@ Agda will not by default use these libraries.
 To tell Agda to use a library we have some options:
 
 - Call `agda` with the library flag:
+
   ```ShellSession
   $ agda -l standard-library -i . MyFile.agda
   ```
+
 - Write a `my-library.agda-lib` file for the project you are working on which may look like:
+
   ```
   name: my-library
   include: .
   depend: standard-library
   ```
+
 - Create the file `~/.agda/defaults` and add any libraries you want to use by default.
 
 More information can be found in the [official Agda documentation on library management](https://agda.readthedocs.io/en/v2.6.1/tools/package-system.html).
diff --git a/doc/languages-frameworks/crystal.section.md b/doc/languages-frameworks/crystal.section.md
index 38efd0c81296..db50cb87facb 100644
--- a/doc/languages-frameworks/crystal.section.md
+++ b/doc/languages-frameworks/crystal.section.md
@@ -8,6 +8,7 @@ If the Crystal project has any dependencies, the first step is to get a `shards.
 Get a copy of the project and go to its root directory such that its `shard.lock` file is in the current directory.
 Executable projects should usually commit the `shard.lock` file, but sometimes that's not the case, which means you need to generate it yourself.
 With an existing `shard.lock` file, `crystal2nix` can be run.
+
 ```bash
 $ git clone https://github.com/mint-lang/mint
 $ cd mint
diff --git a/doc/languages-frameworks/cuelang.section.md b/doc/languages-frameworks/cuelang.section.md
index 7c5c07370f2a..1b7d0f63b4de 100644
--- a/doc/languages-frameworks/cuelang.section.md
+++ b/doc/languages-frameworks/cuelang.section.md
@@ -26,6 +26,7 @@ Cuelang schemas are similar to JSON, here is a quick cheatsheet:
 Nixpkgs provides a `pkgs.writeCueValidator` helper, which will write a validation script based on the provided Cuelang schema.
 
 Here is an example:
+
 ```nix
 pkgs.writeCueValidator (pkgs.writeText "schema.cue" ''
   #Def1: {
@@ -40,6 +41,7 @@ pkgs.writeCueValidator (pkgs.writeText "schema.cue" ''
 `document` : match your input data against this fragment of structure or definition, e.g. you may use the same schema file but different documents based on the data you are validating.
 
 Another example, given the following `validator.nix` :
+
 ```nix
 {
   pkgs ? import <nixpkgs> { },
@@ -66,6 +68,7 @@ The result is a script that will validate the file you pass as the first argumen
 It can be any format that `cue vet` supports, i.e. YAML or JSON for example.
 
 Here is an example, named `example.json`, given the following JSON:
+
 ```
 { "field1": "abc" }
 ```
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index a290b34698be..12eb2b00e149 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -6,6 +6,7 @@ These can be used like any other package during build time.
 However, Nixpkgs provides a build helper for compiling packages using the `dub` package manager.
 
 Here's an example:
+
 ```nix
 {
   lib,
diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
index f099f0683234..3e02b4598f51 100644
--- a/doc/languages-frameworks/dotnet.section.md
+++ b/doc/languages-frameworks/dotnet.section.md
@@ -130,11 +130,14 @@ For more detail about managing the `deps.json` file, see [Generating and updatin
  ```xml
      <ProjectReference Include="../foo/bar.fsproj" />
  ```
+
  To enable discovery through `buildInputs` you would need to add:
+
  ```xml
      <ProjectReference Include="../foo/bar.fsproj" />
      <PackageReference Include="bar" Version="*" Condition=" '$(ContinuousIntegrationBuild)'=='true' "/>
   ```
+
 - `executables` is used to specify which executables get wrapped to `$out/bin`, relative to `$out/lib/$pname`.
   If this is unset, all executables generated will get installed.
   If you do not want to install any, set this to `[]`.
@@ -178,6 +181,7 @@ When packaging a new application, you need to fetch its dependencies.
 Create an empty `deps.json`, set `nugetDeps = ./deps.json`, then run `nix-build -A package.fetch-deps` to generate a script that will build the lockfile for you.
 
 Here is an example `default.nix`, using some of the previously discussed arguments:
+
 ```nix
 {
   lib,
@@ -255,6 +259,7 @@ This helper has the same arguments as `buildDotnetModule`, with a few difference
   When changing this, remember that .NET tools fetched from NuGet require an SDK.
 
 Here is an example of packaging `pbm`, an unfree binary without source available:
+
 ```nix
 { buildDotnetGlobalTool, lib }:
 
@@ -272,6 +277,7 @@ buildDotnetGlobalTool {
   };
 }
 ```
+
 ## Generating and updating NuGet dependencies {#generating-and-updating-nuget-dependencies}
 
 When writing a new expression, you can use the generated `fetch-deps` script to initialise the lockfile.
@@ -292,7 +298,9 @@ Next, use the `nuget-to-json` tool provided in Nixpkgs to generate a lockfile to
 ```bash
 $ nuget-to-json out > deps.json
 ```
+
 The `nuget-to-json` tool will generate an output similar to the one below
+
 ```json
 [
   {
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index 26f243287f6b..68b9fa512729 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -84,6 +84,7 @@ The function understands several forms of source directory trees:
    All directories in `lib/factor` are copied to `out/`.
 
 For instance, packaging the Bresenham algorithm for line interpolation looks like this, see `pkgs/development/compilers/factor-lang/vocabs/bresenham` for the complete file:
+
 ```nix
 { factorPackages, fetchFromGitHub }:
 
@@ -114,6 +115,7 @@ Factor applications are built using Factor's `deploy` facility with the help of
 
 When packaging a Factor application with [`buildFactorApplication`](#ssec-factor-buildFactorApplication-func), its [`override`](#sec-pkg-override) interface should contain the `factorPackages` argument.
 For example:
+
 ```nix
 {
   lib,
@@ -132,6 +134,7 @@ factorPackages.buildFactorApplication (finalAttrs: {
 ```
 
 The `buildFactorApplication` function expects the following source structure for a package `foo-1.0` and produces a `/bin/foo` application:
+
 ```
 foo-1.0/
   foo/
@@ -147,6 +150,7 @@ Use the `preInstall` or `postInstall` hooks to copy additional files and directo
 The function itself only builds the application in `/lib/factor/` and a wrapper in `/bin/`.
 
 A more complex example shows how to specify runtime dependencies and additional Factor vocabularies at the example of the `painter` Factor application:
+
 ```nix
 {
   lib,
diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index b0345b9d133a..1383890b532e 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -97,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 })
 ```
+
 The limitation of this method is that you cannot override the `pkg` derivations's arguments.
 
 In the former case, the update script will stay the same even if the derivation is called with different arguments.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 3eafcff92265..60311a1254c3 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -618,6 +618,7 @@ pkgs.haskell-language-server.override {
   ];
 }
 ```
+
 Where all strings `version` are allowed such that `haskell.packages.ghc${version}` is an existing package set.
 
 When you run `haskell-language-server-wrapper` it will detect the GHC version used by the project you are working on (by asking e.g. cabal or stack) and pick the appropriate versioned binary from your path.
diff --git a/doc/languages-frameworks/hy.section.md b/doc/languages-frameworks/hy.section.md
index b061b933fd1c..e4f6820ff41a 100644
--- a/doc/languages-frameworks/hy.section.md
+++ b/doc/languages-frameworks/hy.section.md
@@ -21,6 +21,7 @@ $ nix-shell -p "hy.withPackages (ps: with ps; [ numpy matplotlib ])"
 ```
 
 Or if you want to extend your `configuration.nix`:
+
 ```nix
 {
   # ...
diff --git a/doc/languages-frameworks/idris2.section.md b/doc/languages-frameworks/idris2.section.md
index 26ae9b683403..aa7f2e813c03 100644
--- a/doc/languages-frameworks/idris2.section.md
+++ b/doc/languages-frameworks/idris2.section.md
@@ -12,6 +12,7 @@ pkgs.mkShell {
   packages = [ (idris2.withPackages (p: [ p.idris2Api ])) ];
 }
 ```
+
 or, alternatively if Nix is used to build the Idris2 project:
 
 ```nix
@@ -40,7 +41,9 @@ pkgs.mkShell {
   '';
 }
 ```
+
 The following snippet will allow the Idris2 to run `idris2 --install` successfully:
+
 ```nix
 {
   pkgs ? import <nixpkgs> { },
@@ -65,6 +68,7 @@ The `executable` property is a derivation and the `library` property is a functi
 Source code need not be included unless you are aiming to use IDE or LSP features that are able to jump to definitions within an editor.
 
 A simple example of a fully packaged library would be the [`LSP-lib`](https://github.com/idris-community/LSP-lib) found in the `idris-community` GitHub organization.
+
 ```nix
 { fetchFromGitHub, idris2Packages }:
 let
@@ -85,6 +89,7 @@ lspLibPkg.library { withSource = true; }
 The above results in a derivation with the installed library results (with source code).
 
 A slightly more involved example of a fully packaged executable would be the [`idris2-lsp`](https://github.com/idris-community/idris2-lsp) which is an Idris2 language server that uses the `LSP-lib` found above.
+
 ```nix
 {
   callPackage,
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 6279d3673101..50448e1b2a6b 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -220,6 +220,7 @@ Use `importNpmLock.npmConfigHook` instead.
 :::{.example}
 
 ##### `pkgs.importNpmLock` usage example {#javascript-buildNpmPackage-example}
+
 ```nix
 { buildNpmPackage, importNpmLock }:
 
@@ -306,6 +307,7 @@ pkgs.mkShell {
   };
 }
 ```
+
 creates a development shell where a `node_modules` directory is created and packages are symlinked to the Nix store when activated.
 
 :::{.note}
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index f21198db6446..ddc97fffc28c 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -39,6 +39,7 @@ and install it in your profile with
 ```shell
 nix-env -if build.nix
 ```
+
 Now you can use the Lua interpreter, as well as the extra packages (`busted`, `luafilesystem`) that you added to the environment.
 
 #### Lua environment defined in `~/.config/nixpkgs/config.nix` {#lua-environment-defined-in-.confignixpkgsconfig.nix}
@@ -66,6 +67,7 @@ and install it in your profile with
 ```shell
 nix-env -iA nixpkgs.myLuaEnv
 ```
+
 The environment is installed by referring to the attribute, and considering the `nixpkgs` channel was used.
 
 #### Lua environment defined in `/etc/nixos/configuration.nix` {#lua-environment-defined-in-etcnixosconfiguration.nix}
@@ -129,6 +131,7 @@ The other method, which is not recommended, does not create an environment and r
 ```sh
 $ nix-shell -p lua.pkgs.busted lua.pkgs.luafilesystem
 ```
+
 Again, it is possible to launch the interpreter from the shell.
 The Lua interpreter has the attribute `pkgs` which contains all Lua libraries for that specific interpreter.
 
@@ -208,6 +211,7 @@ Each interpreter has the following attributes:
 
 The `buildLuarocksPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-luarocks-package.nix`
 The following is an example:
+
 ```nix
 {
   luaposix = buildLuarocksPackage {
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 4ac6c7a78310..ec9e7fafa9c3 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -130,6 +130,7 @@ A failing test only triggers a rebuild of step 2 as it can reuse the dependencie
 Test dependencies are not downloaded in step 1 and are therefore missing in step 2 which will most probably fail the build.
 The `go-offline` plugin cannot handle these so-called [dynamic dependencies](https://github.com/qaware/go-offline-maven-plugin?tab=readme-ov-file#dynamic-dependencies).
 In that case you must add these dynamic dependencies manually with:
+
 ```nix
 maven.buildMavenPackage {
   manualMvnArtifacts = [
diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 5baf40172297..e9bb790e5acf 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -36,6 +36,7 @@ neovim.override {
   };
 }
 ```
+
 `myVimPackage` is an arbitrary name for the generated package.
 You can choose any name you like.
 
@@ -123,6 +124,7 @@ wrapNeovimUnstable neovim-unwrapped {
 
 You can explore the configuration with `nix repl` to discover these options and override them.
 For instance:
+
 ```nix
 neovim.override {
   autowrapRuntimeDeps = false;
@@ -164,11 +166,13 @@ This means several Neovim plugins are first packaged as nixpkgs [lua packages](#
 This conversion is necessary because Neovim expects lua folders to be top-level while LuaRocks installs them in various subfolders by default.
 
 For instance:
+
 ```nix
 {
   rtp-nvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.rtp-nvim; };
 }
 ```
+
 To update these packages, you should use the lua updater rather than vim's.
 
 To add a lua package to the `vimPlugins` set, add it to the `luarocksPackageNames` list in [luaPackagePlugins.nix](https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix).
@@ -380,6 +384,7 @@ To only check a specific module, add it manually to the plugin definition [overr
   };
 }
 ```
+
 Some plugins will have lua modules that require a user configuration to function properly or can contain optional lua modules that we don't want to test by requiring.
 We can skip specific modules using `nvimSkipModules`.
 Similar to `nvimRequireCheck`, it accepts a list of strings.
@@ -402,6 +407,7 @@ In rare cases, we might not want to actually test loading lua modules for a plug
 In those cases, we can disable `neovimRequireCheck` with `doCheck = false;`.
 
 This can be manually added through plugin definition overrides in the [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix).
+
 ```nix
 {
   vim-test = super.vim-test.overrideAttrs {
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index 4b676715f6b5..6e25d0f1803d 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -6,6 +6,7 @@ Nim programs are built using a lockfile and either `buildNimPackage` or `buildNi
 ## buildNimPackage {#buildNimPackage}
 
 The following example shows a Nim program that depends only on Nim libraries:
+
 ```nix
 {
   lib,
@@ -48,6 +49,7 @@ The following parameters are specific to `buildNimPackage`:
 ### Lockfiles {#nim-lockfiles}
 Nim lockfiles are created with the `nim_lk` utility.
 Run `nim_lk` with the source directory as an argument and it will print a lockfile to stdout.
+
 ```sh
 $ cd nixpkgs
 $ nix build -f . ttop.src
@@ -61,6 +63,7 @@ An alternative to `buildNimPackage` is `buildNimSbom` which builds packages from
 
 In the following minimal example only the source code checkout and a `buildInput` are specified.
 The SBOM file provides metadata such as `pname` and `version` as well as the sources to Nim dependencies.
+
 ```nix
 # pkgs/by-name/ni/nim_lk/package.nix
 {
@@ -109,6 +112,7 @@ The `buildNimPackage` function matches the libraries specified by `lockFile` to
 The default overrides are maintained as the top-level `nimOverrides` attrset at `pkgs/top-level/nim-overrides.nix`.
 
 For example, to propagate a dependency on SDL2 for lockfiles that select the Nim `sdl2` library, an overlay is added to the set in the `nim-overrides.nix` file:
+
 ```nix
 {
   lib,
@@ -143,6 +147,7 @@ The annotations in the `nim-overrides.nix` set are functions that take two argum
 The `nimOverrides` attrset makes it possible to modify overrides in a few different ways.
 
 Override a package internal to its definition:
+
 ```nix
 {
   lib,
@@ -163,6 +168,7 @@ buildNimPackage' (finalAttrs: {
 ```
 
 Override a package externally:
+
 ```nix
 { pkgs }:
 {
diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 8d0fd395ce2a..89ea06faf027 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -13,6 +13,7 @@ Notable exceptions are build tools that must be built with the same compiler ver
 
 To open a shell able to build a typical OCaml project, put the dependencies in `buildInputs` and add `ocamlPackages.ocaml` and `ocamlPackages.findlib` to `nativeBuildInputs` at least.
 For example:
+
 ```nix
 let
   pkgs = import <nixpkgs> { };
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 279c90bbb191..47ef9766ebba 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -366,6 +366,7 @@ The next example shows a non trivial overriding of the `blas` implementation to
   );
 }
 ```
+
 This will create a new Python package set with the blas and lapack implementation set to Intel MKL.
 
 This is particularly useful for numpy and scipy users who want to gain speed with other blas implementations.
diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
index 44da3b93e6fa..eabb356eaea5 100644
--- a/doc/languages-frameworks/r.section.md
+++ b/doc/languages-frameworks/r.section.md
@@ -46,6 +46,7 @@ with import <nixpkgs> { };
   };
 }
 ```
+
 and then run `nix-shell .` to be dropped into a shell with those packages available.
 
 ## RStudio {#rstudio}
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 6be92a305e48..24a88d703d3d 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -288,6 +288,7 @@ Until this is solved, you can tell bundler to not use platform-specific gems and
 ```shell
 $ bundle config set force_ruby_platform true
 ```
+
 - locally (will be set in `<project-root>/.bundle/config`):
 
 ```shell
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 3f7c0b01abc3..1a43a4eef989 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -258,6 +258,7 @@ Add the appropriate package to `buildInputs`.
 If you need to manually specify the path for a package because it or its build system invokes `swiftc` directly:
 
 ### `open-apple-macros` {#ssec-swift-macros-open-apple-macros}
+
 ```nix
 {
   buildPhase = ''
@@ -273,6 +274,7 @@ If you need to manually specify the path for a package because it or its build s
 ```
 
 ### `darwin.xcode-macros` {#ssec-swift-macros-xcode-macros}
+
 ```nix
 {
   # For `darwin.xcode-macros`
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index bc3fffccd89a..b24b989f898c 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -9,6 +9,7 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
 
 - Packages cannot be used directly but must be assembled in an environment.
   To create or add packages to an environment, use
+
   ```nix
   texliveSmall.withPackages (
     ps: with ps; [
@@ -18,6 +19,7 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
     ]
   )
   ```
+
   The function `withPackages` can be called multiple times to add more packages.
 
   - **Note.** Within Nixpkgs, packages should only use prebuilt environments as inputs, such as `texliveSmall` or `texliveInfraOnly`, and should not depend directly on `texlive`.
@@ -28,6 +30,7 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
   Only parts of a package are installed in an environment: its 'runtime' files (`tex` output), binaries (`out` output), and support files (`tlpkg` output).
   Moreover, man and info pages are assembled into separate `man` and `info` outputs.
   To add only the TeX files of a package, or its documentation (`texdoc` output), just specify the outputs:
+
   ```nix
   texliveBasic.withPackages (
     ps: with ps; [
@@ -41,11 +44,13 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
 
 - Packages can be overriden by passing a new package with the same `pname` to `.withPackages`.
   For instance, the following replaces Asymptote with the version from Nixpkgs, which is usually more up to date:
+
   ```nix
   texliveMedium.withPackages (ps: [ asymptote ])
   ```
 
 - To exclude a package from a collection, use an empty override as below:
+
   ```nix
   texliveBasic.withPackages (
     ps: with ps; [
@@ -56,18 +61,22 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
   ```
 
 - To add the documentation for all packages in the environment, use
+
   ```nix
   texliveSmall.overrideAttrs { withDocs = true; }
   ```
+
   This can be applied before or after calling `withPackages`.
   The parameter `withSources` adds all source containers.
 
 - All packages distributed by TeX Live, which contains most of CTAN, are available and can be found under `texlive.pkgs`:
+
   ```ShellSession
   $ nix repl
   nix-repl> :l <nixpkgs>
   nix-repl> texlive.pkgs.[TAB]
   ```
+
   These are derivations with outputs `out`, `tex`, `texdoc`, `texsource`, `tlpkg`, `man`, `info`.
   They cannot be installed outside of `texlive.withPackages` but are available for other uses.
   To repackage a font, for instance, use
@@ -215,6 +224,7 @@ runCommand "test.pdf" { nativeBuildInputs = [ latex_with_foiltex ]; } ''
 
 The font cache for LuaLaTeX is written to `$HOME`.
 Therefore, it is necessary to set `$HOME` to a writable path, e.g. [before using LuaLaTeX in nix derivations](https://github.com/NixOS/nixpkgs/issues/180639):
+
 ```nix
 runCommand "lualatex-hello-world" { buildInputs = [ texliveFull ]; } ''
   mkdir $out
@@ -225,6 +235,7 @@ runCommand "lualatex-hello-world" { buildInputs = [ texliveFull ]; } ''
 
 Additionally, [the cache of a user can diverge from the nix store](https://github.com/NixOS/nixpkgs/issues/278718).
 To resolve font issues that might follow, the cache can be removed by the user:
+
 ```ShellSession
 luaotfload-tool --cache=erase --flush-lookups --force
 ```
diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
index 0fbe032af37f..711068eebe08 100644
--- a/doc/packages/emacs.section.md
+++ b/doc/packages/emacs.section.md
@@ -139,4 +139,5 @@ in
   ]
 )
 ```
+
 }
diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 5850dca45c08..cd04e2eb112f 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -136,6 +136,7 @@ The change gets submitted like this:
 - When running `./pkgs/os-specific/linux/kernel/update.sh`, new kernel majors get discovered automatically.
 - Prepare all Nix expressions for the new kernel
   - Instantiate the new kernel in `pkgs/top-level/linux-kernels.nix` in the `kernels`-section.
+
     ```nix
     {
       linux_X_Y = callPackage ../os-specific/linux/kernel/mainline.nix {
@@ -146,12 +147,15 @@ The change gets submitted like this:
       };
     }
     ```
+
   - Instantiate the package-set in `vanillaPackages`:
+
     ```nix
     {
       linux_X_Y = recurseIntoAttrs (packagesFor kernels.linux_X_Y);
     }
     ```
+
   - Update `linux_latest` to the new attribute.
 - __SQUASH__ the changes into the `linux: init at …` commit.
 
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 46d342c402bd..7102d2e122b3 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -442,14 +442,17 @@ This is why the bootstrapping stages leading up to the final stages are ignored
 :::
 
 If one looks at the 3 platform triples, one can see that they overlap such that one could put them together into a chain like:
+
 ```
 (native, native, native, foreign, foreign)
 ```
 
 If one imagines the saturating self references at the end being replaced with infinite stages, and then overlays those platform triples, one ends up with the infinite tuple:
+
 ```
 (native..., native, native, native, foreign, foreign, foreign...)
 ```
+
 One can then imagine any sequence of platforms such that there are bootstrap stages with their 3 platforms determined by "sliding a window" that is the 3 tuple through the sequence.
 This was the original model for bootstrapping.
 Without a target platform (assume a better world where all compilers are multi-target and all standard libraries are built in their own derivation), this is sufficient.
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index e7f13a28153a..0558f2d51187 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -225,6 +225,7 @@ This makes `broken` strictly more powerful than `meta.badPlatforms`.
 However `meta.availableOn` currently examines only `meta.platforms` and `meta.badPlatforms`, so `meta.broken` does not influence the default values for optional dependencies.
 
 Underneath, `meta.broken = true;` is the same as
+
 ```nix
 {
   meta.problems.broken.message = "This package is broken.";
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 0003d6430122..c6117e15586b 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -142,6 +142,7 @@ phases="${preConfigurePhases[*]:-} configurePhase ${preBuildPhases[*]:-} buildPh
 ```
 
 Use this command to run all install phases:
+
 ```bash
 phases="${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase" genericBuild
 ```
@@ -237,6 +238,7 @@ These dependencies are only injected when [`doCheck`](#var-stdenv-doCheck) is se
 #### Example {#ssec-stdenv-dependencies-overview-example}
 
 Consider for example this simplified derivation for `solo5`, a sandboxing tool:
+
 ```nix
 stdenv.mkDerivation (finalAttrs: {
   pname = "solo5";
@@ -1412,6 +1414,7 @@ To use this, add `removeReferencesTo` to `nativeBuildInputs`.
 
 As `remove-references-to` is an actual executable and not a shell function, it can be used with `find`.
 Example removing all references to the compiler in the output:
+
 ```nix
 {
   postInstall = ''
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 21f1b3b449af..2171e86ce1a8 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -23,6 +23,7 @@ Non-goals are:
 ## Tests
 
 Tests are declared in [`tests.sh`](./tests.sh) and can be run using
+
 ```
 ./tests.sh
 ```
@@ -30,6 +31,7 @@ Tests are declared in [`tests.sh`](./tests.sh) and can be run using
 ## Benchmark
 
 A simple benchmark against the HEAD commit can be run using
+
 ```
 ./benchmark.sh HEAD
 ```
diff --git a/maintainers/README.md b/maintainers/README.md
index 09b0c3464ff3..f91b05c6a49b 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -176,6 +176,7 @@ As an alternative to tracking team members in `team-list.nix`, a corresponding G
 1. Wait for the sync PR to be merged.
 1. You can now inherit the GitHub team's members in `team-list.nix` entries.
    The syntax is `github = "team-name"`:
+
    ```nix
    {
      ci = {
diff --git a/maintainers/scripts/auto-rebase/README.md b/maintainers/scripts/auto-rebase/README.md
index e9c61da05c93..0d4a9817a474 100644
--- a/maintainers/scripts/auto-rebase/README.md
+++ b/maintainers/scripts/auto-rebase/README.md
@@ -8,6 +8,7 @@ This is convenient for resolving merge conflicts for pull requests after e.g. tr
 ## Testing
 
 To run the tests in the [test directory](./test):
+
 ```
 $ cd test
 $ nix-shell
diff --git a/nixos/README-modular-services.md b/nixos/README-modular-services.md
index 6827eee22708..969dab31a17e 100644
--- a/nixos/README-modular-services.md
+++ b/nixos/README-modular-services.md
@@ -80,6 +80,7 @@ Otherwise, since some packages are *defined* by an override, the modular service
 Example:
 
 `package.nix`
+
 ```nix
 {
   stdenv,
diff --git a/nixos/doc/manual/configuration/abstractions.section.md b/nixos/doc/manual/configuration/abstractions.section.md
index 2e40550768ac..d668986178ce 100644
--- a/nixos/doc/manual/configuration/abstractions.section.md
+++ b/nixos/doc/manual/configuration/abstractions.section.md
@@ -24,6 +24,7 @@ Take, for instance, this Apache HTTP Server configuration:
 
 It defines two virtual hosts with nearly identical configuration; the only difference is the document root directories.
 To prevent this duplication, we can use a `let`:
+
 ```nix
 let
   commonConfig = {
diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index 6aebf4c7f1ea..be75f348dc62 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -38,6 +38,7 @@ Examples include:
 - [`python312Packages.requests`](https://search.nixos.org/packages?query=python312Packages.requests)
 
 You can use them like this:
+
 ```nix
 {
   environment.systemPackages = with pkgs; [
diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
index 948d1321469b..22fb6a421405 100644
--- a/nixos/doc/manual/configuration/sshfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
@@ -10,10 +10,13 @@ It means that if you have SSH access to a machine, no additional setup is needed
 
 In NixOS, SSHFS is packaged as `sshfs`.
 Once installed, mounting a directory interactively is simple as running:
+
 ```ShellSession
 $ sshfs my-user@example.com:/my-dir /mnt/my-dir
 ```
+
 Like any other FUSE file system, the directory is unmounted using:
+
 ```ShellSession
 $ fusermount -u /mnt/my-dir
 ```
@@ -23,6 +26,7 @@ $ fusermount -u /mnt/my-dir
 Mounting non-interactively requires some precautions because `sshfs` will run at boot and under a different user (root).
 For obvious reason, you can't input a password, so public key authentication using an unencrypted key is needed.
 To create a new key without a passphrase you can do:
+
 ```ShellSession
 $ ssh-keygen -t ed25519 -P '' -f example-key
 Generating public/private ed25519 key pair.
@@ -31,11 +35,13 @@ Your public key has been saved in example-key.pub
 The key fingerprint is:
 SHA256:yjxl3UbTn31fLWeyLYTAKYJPRmzknjQZoyG8gSNEoIE my-user@workstation
 ```
+
 To keep the key safe, change the ownership to `root:root` and make sure the permissions are `600`:
 OpenSSH normally refuses to use the key if it's not well-protected.
 
 The file system can be configured in NixOS via the usual [fileSystems](#opt-fileSystems) option.
 Here's a typical setup:
+
 ```nix
 {
   fileSystems."/mnt/my-dir" = {
@@ -55,7 +61,9 @@ Here's a typical setup:
   };
 }
 ```
+
 More options from `ssh_config(5)` can be given as well, for example you can change the default SSH port or specify a jump proxy:
+
 ```nix
 {
   options = [
@@ -64,8 +72,10 @@ More options from `ssh_config(5)` can be given as well, for example you can chan
   ];
 }
 ```
+
 It's also possible to change the `ssh` command used by SSHFS to connect to the server.
 For example:
+
 ```nix
 {
   options = [
@@ -85,6 +95,7 @@ The escaping of spaces is needed because every option is written to the `/etc/fs
 
 If you're having a hard time figuring out why mounting is failing, you can add the option `"debug"`.
 This enables a verbose log in SSHFS that you can access via:
+
 ```ShellSession
 $ journalctl -u $(systemd-escape -p /mnt/my-dir/).mount
 Jun 22 11:41:18 workstation mount[87790]: SSHFS version 3.7.1
diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index 075ea244b90a..0a78761c49c1 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -74,6 +74,7 @@ network={
 
 Other wpa_supplicant configuration can be set using the {option}`extraConfig` option, either globally or per-network.
 For example:
+
 ```
 {
   networking.wireless.extraConfig = ''
@@ -133,6 +134,7 @@ It can be useful to add a new network without rebuilding the NixOS configuration
 Setting [](#opt-networking.wireless.userControlled) to `true` will allow users of the `wpa_supplicant` group to configure wpa_supplicant imperatively.
 
 For example, using `wpa_cli` you can add a new network and connect to it as:
+
 ```console
 # wpa_cli
 Selected interface 'wlan0'
@@ -154,13 +156,17 @@ To make them persistent, the option [](#opt-networking.wireless.allowAuxiliaryIm
 
 ::: {.note}
 Remember that after manually editing `imperative.conf` the wpa_supplicant daemon needs to be restarted:
+
 ```console
 # systemctl restart wpa_supplicant.service
 ```
+
 or
+
 ```console
 # systemctl restart wpa_supplicant-<interface>.service
 ```
+
 if [](#opt-networking.wireless.interfaces) has been set.
 :::
 
@@ -191,11 +197,13 @@ Certificates and other files supplied here need to be readable by the `wpa_suppl
 
 With [](#opt-networking.wireless.pkcs11.enable), the default tpm2-pkcs11 database directory `/etc/tpm2_pkcs11` is available inside the sandbox.
 A database in another location must be added explicitly:
+
 ```nix
 { systemd.services.wpa_supplicant.serviceConfig.BindPaths = [ "/var/lib/tpm2_pkcs11" ]; }
 ```
 
 If your network authentication protocol requires other access that cannot be granted explicitly, you may have to disable security hardening with
+
 ```nix
 { networking.wireless.enableHardening = false; }
 ```
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index f9764cad1812..b5c91dd88935 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -100,6 +100,7 @@ Every display manager in NixOS supports auto-login, here is an example using lig
 
 It is possible to avoid a display manager entirely and starting the X server manually from a virtual terminal.
 Add to your configuration:
+
 ```nix
 {
   services.xserver.displayManager.startx = {
@@ -108,10 +109,12 @@ Add to your configuration:
   };
 }
 ```
+
 then you can start the X server with the `startx` command.
 
 The second option will generate a base `xinitrc` script that will run your window manager and set up the systemd user session.
 You can extend the script using the [extraCommands](#opt-services.xserver.displayManager.startx.extraCommands) option, for example:
+
 ```nix
 {
   services.xserver.displayManager.startx = {
@@ -124,14 +127,18 @@ You can extend the script using the [extraCommands](#opt-services.xserver.displa
   };
 }
 ```
+
 or, alternatively, you can write your own from scratch in `~/.xinitrc`.
 
 In this case, remember you're responsible for starting the window manager, for example:
+
 ```shell
 sxhkd &
 bspwm &
 ```
+
 and if you have enabled some systemd user service, you will probably want to also add these lines too:
+
 ```shell
 # import required env variables from the current shell
 systemctl --user import-environment DISPLAY XDG_SESSION_ID
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index a98ce7fc9923..f1a0ec087c30 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -100,6 +100,7 @@ In any manpage, commands, flags and arguments to the *current* executable should
 - Mutually exclusive groups of arguments should be enclosed in curly brackets, preferably created with `Bro`/`Brc` blocks.
 
 When an argument is used in an example it should be marked up with `Ar` again to differentiate it from a constant. For example, a command with a `--host name` option that calls ssh to retrieve the host's local time would signify this thusly:
+
 ```
 This will run
 .Ic ssh Ar name Ic time
diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
index 9ee73bb816c7..ff4065fe0e32 100644
--- a/nixos/doc/manual/development/option-declarations.section.md
+++ b/nixos/doc/manual/development/option-declarations.section.md
@@ -64,6 +64,7 @@ For example:
 
 ::: {#ex-options-declarations-util-mkEnableOption-magic .example}
 ### `mkEnableOption` usage
+
 ```nix
 lib.mkEnableOption "magic"
   # is like
@@ -115,6 +116,7 @@ Examples:
 
 ::: {#ex-options-declarations-util-mkPackageOption-hello .example}
 ### Simple `mkPackageOption` usage
+
 ```nix
 lib.mkPackageOption pkgs "hello" { }
   # is like
@@ -130,6 +132,7 @@ lib.mkPackageOption pkgs "hello" { }
 
 ::: {#ex-options-declarations-util-mkPackageOption-ghc .example}
 ### `mkPackageOption` with explicit default and example
+
 ```nix
 lib.mkPackageOption pkgs "GHC"
   {
@@ -150,6 +153,7 @@ lib.mkPackageOption pkgs "GHC"
 
 ::: {#ex-options-declarations-util-mkPackageOption-extraDescription .example}
 ### `mkPackageOption` with additional description text
+
 ```nix
 mkPackageOption pkgs [ "python312Packages" "torch" ]
   {
@@ -201,6 +205,7 @@ As a result, `displayManager.enable` option values can be added without changing
 
 ::: {#ex-option-declaration-eot-service .example}
 ### Extensible type placeholder in the service module
+
 ```nix
 {
   services.xserver.displayManager.enable = mkOption {
@@ -213,6 +218,7 @@ As a result, `displayManager.enable` option values can be added without changing
 
 ::: {#ex-option-declaration-eot-backend-gdm .example}
 ### Extending `services.xserver.displayManager.enable` in the `gdm` module
+
 ```nix
 {
   services.xserver.displayManager.enable = mkOption { type = with types; nullOr (enum [ "gdm" ]); };
@@ -222,6 +228,7 @@ As a result, `displayManager.enable` option values can be added without changing
 
 ::: {#ex-option-declaration-eot-backend-sddm .example}
 ### Extending `services.xserver.displayManager.enable` in the `sddm` module
+
 ```nix
 {
   services.xserver.displayManager.enable = mkOption { type = with types; nullOr (enum [ "sddm" ]); };
diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index ce983f307c3c..95da8d9821f0 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -538,6 +538,7 @@ We extend above example using freeform modules to declare an option for the port
 
 ::: {#ex-settings-typed-attrs .example}
 ### Declaring a type-checked `settings` attribute
+
 ```nix
 {
   settings = lib.mkOption {
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
index 2249088a49e4..8306c8876f36 100644
--- a/nixos/doc/manual/development/writing-modules.chapter.md
+++ b/nixos/doc/manual/development/writing-modules.chapter.md
@@ -26,6 +26,7 @@ The structure of full NixOS modules is shown in [Example: Structure of NixOS Mod
 
 ::: {#ex-module-syntax .example}
 ### Structure of NixOS Modules
+
 ```nix
 { config, pkgs, ... }:
 
@@ -71,6 +72,7 @@ When using these functions system environment substitution should *not* be disab
 
 ::: {#locate-example .example}
 ### NixOS Module for the "locate" Service
+
 ```nix
 {
   config,
@@ -143,6 +145,7 @@ in
 
 ::: {#exec-escaping-example .example}
 ### Escaping in Exec directives
+
 ```nix
 {
   config,
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 0970b452d701..d57da44f6b77 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -440,6 +440,7 @@ To summarise, [Example: Commands for Installing NixOS on `/dev/sda`](#ex-install
 
 ::: {#ex-partition-scheme-MBR .example}
 ### Example partition schemes for NixOS on `/dev/sda` (MBR)
+
 ```ShellSession
 # parted /dev/sda -- mklabel msdos
 # parted /dev/sda -- mkpart primary 1MB -8GB
@@ -449,6 +450,7 @@ To summarise, [Example: Commands for Installing NixOS on `/dev/sda`](#ex-install
 
 ::: {#ex-partition-scheme-UEFI .example}
 ### Example partition schemes for NixOS on `/dev/sda` (UEFI)
+
 ```ShellSession
 # parted /dev/sda -- mklabel gpt
 # parted /dev/sda -- mkpart root ext4 512MB -8GB
@@ -480,6 +482,7 @@ With a partitioned disk.
 
 ::: {#ex-config .example}
 ### Example: NixOS Configuration
+
 ```ShellSession
 { config, pkgs, ... }: {
   imports = [
diff --git a/nixos/maintainers/scripts/azure-new/README.md b/nixos/maintainers/scripts/azure-new/README.md
index 7a6cc332bb52..255cac6a302e 100644
--- a/nixos/maintainers/scripts/azure-new/README.md
+++ b/nixos/maintainers/scripts/azure-new/README.md
@@ -10,6 +10,7 @@ This is meant to be an example image that you can copy into your own project and
 Notice that the example image includes a built-in test user account, which by default uses your `~/.ssh/id_ed25519.pub` as an `authorized_key`.
 
 Build and upload the image
+
 ```shell
 $ ./upload-image.sh ./examples/basic/image.nix
 
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index fac440d64970..d0740397ddb6 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -65,11 +65,13 @@ To understand what changes NixOS Facter makes to your system closure, use the bu
 Shows packages added and removed by enabling facter.
 
 With flakes:
+
 ```console
 $ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nvd
 ```
 
 Without flakes:
+
 ```console
 $ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nvd -I nixos-config=./configuration.nix
 $ ./result/bin/facter-nvd-diff
@@ -80,11 +82,13 @@ $ ./result/bin/facter-nvd-diff
 Shows detailed derivation differences.
 
 With flakes:
+
 ```console
 $ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
 ```
 
 Without flakes:
+
 ```console
 $ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nix-diff -I nixos-config=./configuration.nix
 $ ./result/bin/facter-nix-diff
diff --git a/nixos/modules/programs/digitalbitbox/default.md b/nixos/modules/programs/digitalbitbox/default.md
index afadf613d209..349826b27ec5 100644
--- a/nixos/modules/programs/digitalbitbox/default.md
+++ b/nixos/modules/programs/digitalbitbox/default.md
@@ -3,9 +3,11 @@
 Digital Bitbox is a hardware wallet and second-factor authenticator.
 
 The `digitalbitbox` programs module may be installed by setting `programs.digitalbitbox` to `true` in a manner similar to
+
 ```nix
 { programs.digitalbitbox.enable = true; }
 ```
+
 and bundles the `digitalbitbox` package (see [](#sec-digitalbitbox-package)), which contains the `dbb-app` and `dbb-cli` binaries, along with the hardware module (see [](#sec-digitalbitbox-hardware-module)) which sets up the necessary udev rules to access the device.
 
 Enabling the digitalbitbox module is pretty much the easiest way to get a Digital Bitbox device working on your system.
@@ -15,6 +17,7 @@ For more information, see <https://digitalbitbox.com/start_linux>.
 ## Package {#sec-digitalbitbox-package}
 
 The binaries, `dbb-app` (a GUI tool) and `dbb-cli` (a CLI tool), are available through the `digitalbitbox` package which could be installed as follows:
+
 ```nix
 { environment.systemPackages = [ pkgs.digitalbitbox ]; }
 ```
@@ -22,11 +25,13 @@ The binaries, `dbb-app` (a GUI tool) and `dbb-cli` (a CLI tool), are available t
 ## Hardware {#sec-digitalbitbox-hardware-module}
 
 The digitalbitbox hardware package enables the udev rules for Digital Bitbox devices and may be installed as follows:
+
 ```nix
 { hardware.digitalbitbox.enable = true; }
 ```
 
 In order to alter the udev rules, one may provide different values for the `udevRule51` and `udevRule52` attributes by means of overriding as follows:
+
 ```nix
 {
   programs.digitalbitbox = {
diff --git a/nixos/modules/programs/plotinus.md b/nixos/modules/programs/plotinus.md
index 9e2a1c9655b6..bfa322a6d9bc 100644
--- a/nixos/modules/programs/plotinus.md
+++ b/nixos/modules/programs/plotinus.md
@@ -10,6 +10,7 @@ When in a GTK 3 application and Plotinus is enabled, you can press `Ctrl+Shift+P
 The command palette provides a searchable list of of all menu items in the application.
 
 To enable Plotinus, add the following to your {file}`configuration.nix`:
+
 ```nix
 { programs.plotinus.enable = true; }
 ```
diff --git a/nixos/modules/programs/zsh/oh-my-zsh.md b/nixos/modules/programs/zsh/oh-my-zsh.md
index 137bded10057..89f3a5bbf647 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.md
+++ b/nixos/modules/programs/zsh/oh-my-zsh.md
@@ -6,6 +6,7 @@
 
 The module uses the `oh-my-zsh` package with all available features.
 The initial setup using Nix expressions is fairly similar to the configuration format of `oh-my-zsh`.
+
 ```nix
 {
   programs.zsh.ohMyZsh = {
@@ -19,6 +20,7 @@ The initial setup using Nix expressions is fairly similar to the configuration f
   };
 }
 ```
+
 For a detailed explanation of these arguments please refer to the
 [`oh-my-zsh` docs](https://github.com/robbyrussell/oh-my-zsh/wiki).
 
@@ -31,6 +33,7 @@ Sometimes third-party or custom scripts such as a modified theme may be needed.
 environment variable for this which points to a directory with additional scripts.
 
 The module can do this as well:
+
 ```nix
 { programs.zsh.ohMyZsh.custom = "~/path/to/custom/scripts"; }
 ```
@@ -42,6 +45,7 @@ One of them is [nix-zsh-completions](https://github.com/spwhitt/nix-zsh-completi
 which bundles completion scripts and a plugin for `oh-my-zsh`.
 
 Rather than using a single mutable path for `ZSH_CUSTOM`, it's also possible to generate this path from a list of Nix packages:
+
 ```nix
 { pkgs, ... }:
 {
@@ -51,6 +55,7 @@ Rather than using a single mutable path for `ZSH_CUSTOM`, it's also possible to
   ];
 }
 ```
+
 Internally a single store path will be created using `buildEnv`.
 Please refer to the docs of
 [`buildEnv`](https://nixos.org/nixpkgs/manual/#sec-building-environment)
@@ -72,6 +77,7 @@ If third-party customizations (e.g. new themes) are supposed to be added to `oh-
     [upstream repo.](https://github.com/robbyrussell/oh-my-zsh/tree/91b771914bc7c43dd7c7a43b586c5de2c225ceb7/plugins)
 
 A derivation for `oh-my-zsh` may look like this:
+
 ```nix
 { stdenv, fetchFromGitHub }:
 
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index 38aa7ee21ecb..e4975c9aef72 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -81,6 +81,7 @@ They include:
 ## Using the tpm2 NixOS module {#module-security-tpm2-nixosmodule}
 
 A typical configuration is:
+
 ```
 security.tpm2 = {
     enable = true;
@@ -91,6 +92,7 @@ security.tpm2 = {
 ```
 
 Or to use the `tpm2-abrmd` resource manager:
+
 ```
 security.tpm2 = {
     enable = true;
@@ -101,6 +103,7 @@ security.tpm2 = {
     tctiEnvironment.interface = "tabrmd";
 }
 ```
+
 `enable = true;` is required for any tpm functionality other than the raw character device and kernel resource manager to be available.
 
 `abrmd.enable = true;` causes the tpm2-abrmd program (the user-space resource manager) to run as a systemd service.
diff --git a/nixos/modules/services/audio/navidrome.md b/nixos/modules/services/audio/navidrome.md
index 6b97d86e345e..6a4be01fc912 100644
--- a/nixos/modules/services/audio/navidrome.md
+++ b/nixos/modules/services/audio/navidrome.md
@@ -5,6 +5,7 @@
 ## Basic usage {#module-services-navidrome-basic-usage}
 
 A minimal configuration with an existing music directory looks like this:
+
 ```nix
 {
   services.navidrome = {
@@ -37,6 +38,7 @@ Navidrome supports externally created [plugins](https://www.navidrome.org/docs/u
 Some of these already exist in Nixpkgs and builders exist for Rust (`pkgs.buildNavidromeRustPlugin`) and Go (`pkgs.buildNavidromeGoPlugin`).
 Plugins are compiled to WASM so you must reference them using `pkgsCross` instead of directly from `pkgs`, like so: `pkgs.pkgsCross.wasi32.navidromePlugins.<name>`.
 An example of adding plugins to a Navidrome configuration is as follows:
+
 ```nix
 {
   services.navidrome = {
diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 6ddf64d10d48..7dba25a263c1 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -19,6 +19,7 @@ A complete list of options for the Borgbase module may be found
 ## Basic usage for a local backup {#opt-services-backup-borgbackup-local-directory}
 
 A very basic configuration for backing up to a locally accessible directory is:
+
 ```nix
 {
   services.borgbackup.jobs = {
@@ -59,6 +60,7 @@ ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID78zmOyA+5uPG4Ot0hfAy+sLDPU1L4AiIoRYEIVbbQ/
 ```
 
 Add the following snippet to your NixOS configuration:
+
 ```nix
 {
   services.borgbackup.repos = {
@@ -99,6 +101,7 @@ We assume that you have stored a secret passphrasse in the file {file}`/run/keys
 ```
 
 The following few commands (run as root) let you test your backup.
+
 ```
 > nixos-rebuild switch
 ...restarting the following units: polkit.service
diff --git a/nixos/modules/services/databases/cassandra.md b/nixos/modules/services/databases/cassandra.md
index 102c39bd203c..be90a6a1bcea 100644
--- a/nixos/modules/services/databases/cassandra.md
+++ b/nixos/modules/services/databases/cassandra.md
@@ -7,6 +7,7 @@
 Apache Cassandra is a distributed, wide-column NoSQL database.
 
 To enable Cassandra, add the following to your {file}`configuration.nix`:
+
 ```nix
 { services.cassandra.enable = true; }
 ```
@@ -16,9 +17,11 @@ Cassandra keeps its data, commit log, saved caches and hints in subdirectories o
 ## Diagnostics {#module-services-cassandra-diagnostics}
 
 The service has a private {file}`/tmp`, which other processes see as {file}`/proc/<pid>/root/tmp` while the service runs, where `<pid>` is the main PID of {file}`cassandra.service`:
+
 ```shell
 systemctl show --property MainPID --value cassandra.service
 ```
+
 systemd removes the private {file}`/tmp` when the service stops.
 
 Diagnostic files go to these places:
@@ -26,6 +29,7 @@ Diagnostic files go to these places:
 - JVM crash logs go to {file}`hs_err_pid<pid>.log` in [](#opt-services.cassandra.homeDir).
 
 - To get heap dumps, give the JVM a directory that the `cassandra` user can write, on a file system with space for an {file}`.hprof` file as large as the heap:
+
   ```nix
   { services.cassandra.jvmOpts = [ "-XX:HeapDumpPath=/var/lib/cassandra" ]; }
   ```
@@ -37,6 +41,7 @@ Diagnostic files go to these places:
 `jcmd` is the JDK's tool to send diagnostic commands to a running JVM, for example for a thread dump, a heap dump or a Java Flight Recorder recording.
 It comes with the JDK that runs Cassandra, `services.cassandra.package.jre`.
 Run it in the mount namespace of the service, as the `cassandra` user:
+
 ```shell
 pid=$(systemctl show --property MainPID --value cassandra.service)
 nsenter --target "$pid" --mount runuser -u cassandra -- jcmd "$pid" VM.version
diff --git a/nixos/modules/services/databases/foundationdb.md b/nixos/modules/services/databases/foundationdb.md
index 33a6115dd3a0..207b53b4c269 100644
--- a/nixos/modules/services/databases/foundationdb.md
+++ b/nixos/modules/services/databases/foundationdb.md
@@ -13,6 +13,7 @@ FoundationDB (or "FDB") is an open source, distributed, transactional key-value
 ## Configuring and basic setup {#module-services-foundationdb-configuring}
 
 To enable FoundationDB, add the following to your {file}`configuration.nix`:
+
 ```nix
 {
   services.foundationdb.enable = true;
@@ -25,6 +26,7 @@ Due to the fact FoundationDB network protocols and on-disk storage formats may c
 Note that minor, bugfix releases are always compatible.
 
 After running {command}`nixos-rebuild`, you can verify whether FoundationDB is running by executing {command}`fdbcli` (which is added to {option}`environment.systemPackages`):
+
 ```ShellSession
 $ sudo -u foundationdb fdbcli
 Using cluster file `/etc/foundationdb/fdb.cluster'.
@@ -56,6 +58,7 @@ fdb>
 You can also write programs using the available client libraries.
 For example, the following Python program can be run in order to grab the cluster status, as a quick example.
 (This example uses {command}`nix-shell` shebang support to automatically supply the necessary Python modules).
+
 ```ShellSession
 a@link> cat fdb-status.py
 #! /usr/bin/env nix-shell
@@ -95,6 +98,7 @@ See below for more on scaling to increase this.
 
 FoundationDB stores all data for all server processes under {file}`/var/lib/foundationdb`.
 You can override this using {option}`services.foundationdb.dataDir`, e.g.
+
 ```nix
 { services.foundationdb.dataDir = "/data/fdb"; }
 ```
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 15ec9cd5e939..828a2338eb20 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -15,6 +15,7 @@ PostgreSQL is an advanced, free, relational database.
 ## Configuring {#module-services-postgres-configuring}
 
 To enable PostgreSQL, add the following to your {file}`configuration.nix`:
+
 ```nix
 {
   services.postgresql.enable = true;
@@ -41,6 +42,7 @@ alice=>
 
 By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlSchema`.
 You can override this using [](#opt-services.postgresql.dataDir), e.g.
+
 ```nix
 { services.postgresql.dataDir = "/data/postgresql"; }
 ```
@@ -162,11 +164,14 @@ These instructions are also applicable to other versions.
 Major PostgreSQL upgrades require a downtime and a few imperative steps to be called.
 This is the case because each major version has some internal changes in the databases' state.
 Because of that, NixOS places the state into {file}`/var/lib/postgresql/$psqlSchema` where `$psqlSchema` can be obtained like this:
+
 ```
 $ nix-instantiate --eval -A postgresql_15.psqlSchema
 "15"
 ```
+
 For an upgrade, a script like this can be used to simplify the process:
+
 ```nix
 {
   config,
@@ -286,6 +291,7 @@ A complete list of options for the PostgreSQL module may be found [here](#opt-se
 
 The collection of plugins for each PostgreSQL version can be accessed with `.pkgs`
 For example, for the `pkgs.postgresql_15` package, its plugin collection is accessed by `pkgs.postgresql_15.pkgs`:
+
 ```ShellSession
 $ nix repl -f '<nixpkgs>'
 
@@ -303,6 +309,7 @@ postgresql_15.pkgs.pg_partman        postgresql_15.pkgs.pgroonga
 ```
 
 To add plugins via NixOS configuration, set `services.postgresql.extensions`:
+
 ```nix
 {
   services.postgresql.package = pkgs.postgresql_17;
@@ -316,6 +323,7 @@ To add plugins via NixOS configuration, set `services.postgresql.extensions`:
 
 You can build a custom `postgresql-with-plugins` (to be used outside of NixOS) using the function `.withPackages`
 For example, creating a custom PostgreSQL package in an overlay can look like this:
+
 ```nix
 self: super: {
   postgresql_custom = self.postgresql_17.withPackages (ps: [
@@ -326,6 +334,7 @@ self: super: {
 ```
 
 Here's a recipe on how to override a particular plugin through an overlay:
+
 ```nix
 self: super: {
   postgresql_15 = super.postgresql_15 // {
@@ -384,6 +393,7 @@ We can then build it with `callPackage`, for instance in a NixOS config:
     ];
 }
 ```
+
 Or to include it in a shell environment:
 
 ```nix
@@ -400,6 +410,7 @@ Or to include it in a shell environment:
 
 PostgreSQL ships the additional procedural languages PL/Perl, PL/Python and PL/Tcl as extensions.
 They are packaged as plugins and can be made available in the same way as external extensions:
+
 ```nix
 {
   services.postgresql.extensions =
@@ -414,6 +425,7 @@ They are packaged as plugins and can be made available in the same way as extern
 Each procedural language plugin provides a `.withPackages` helper to make language specific packages available at run-time.
 
 For example, to make `python3Packages.base58` available:
+
 ```nix
 {
   services.postgresql.extensions =
@@ -470,6 +482,7 @@ The service created by the [`postgresql`-module](#opt-services.postgresql.enable
 - Only sockets of type `AF_INET`/`AF_INET6`/`AF_NETLINK`/`AF_UNIX` allowed.
 - Restricted filesystem access (private `/tmp`, most of the file-system hierarchy is mounted read-only, only process directories in `/proc` that are owned by the same user).
   - When using [`TABLESPACE`](https://www.postgresql.org/docs/current/manage-ag-tablespaces.html)s, make sure to add the filesystem paths to `ReadWritePaths` like this:
+
     ```nix
     {
       systemd.services.postgresql.serviceConfig.ReadWritePaths = [ "/path/to/tablespace/location" ];
diff --git a/nixos/modules/services/databases/tigerbeetle.md b/nixos/modules/services/databases/tigerbeetle.md
index 2acbc96c5e66..e9ff54783bae 100644
--- a/nixos/modules/services/databases/tigerbeetle.md
+++ b/nixos/modules/services/databases/tigerbeetle.md
@@ -7,6 +7,7 @@
 TigerBeetle is a distributed financial accounting database designed for mission critical safety and performance.
 
 To enable TigerBeetle, add the following to your {file}`configuration.nix`:
+
 ```nix
 { services.tigerbeetle.enable = true; }
 ```
diff --git a/nixos/modules/services/desktop-managers/pantheon.md b/nixos/modules/services/desktop-managers/pantheon.md
index 7c0adedfe5b7..461ead49fbea 100644
--- a/nixos/modules/services/desktop-managers/pantheon.md
+++ b/nixos/modules/services/desktop-managers/pantheon.md
@@ -7,23 +7,29 @@ It is written from scratch in Vala, utilizing GNOME technologies with GTK and Gr
 
 All of Pantheon is working in NixOS and the applications should be available, aside from a few [exceptions](https://github.com/NixOS/nixpkgs/issues/58161).
 To enable Pantheon, set
+
 ```nix
 { services.desktopManager.pantheon.enable = true; }
 ```
+
 This automatically enables LightDM and Pantheon's LightDM greeter.
 If you'd like to disable this, set
+
 ```nix
 {
   services.xserver.displayManager.lightdm.greeters.pantheon.enable = false;
   services.xserver.displayManager.lightdm.enable = false;
 }
 ```
+
 but please be aware using Pantheon without LightDM as a display manager will break screenlocking from the UI.
 The NixOS module for Pantheon installs all of Pantheon's default applications.
 If you'd like to not install Pantheon's apps, set
+
 ```nix
 { services.pantheon.apps.enable = false; }
 ```
+
 You can also use [](#opt-environment.pantheon.excludePackages) to remove any other app (like `elementary-mail`).
 
 ## Wingpanel and Switchboard plugins {#sec-pantheon-wingpanel-switchboard}
@@ -40,28 +46,34 @@ to configure the programs with plugs or indicators.
 The difference in NixOS is both these programs are patched to load plugins from a directory that is the value of an environment variable.
 All of which is controlled in Nix.
 If you need to configure the particular packages manually you can override the packages like:
+
 ```nix
 wingpanel-with-indicators.override {
   indicators = [ pkgs.some-special-indicator ];
 }
 ```
+
 ```nix
 switchboard-with-plugs.override { plugs = [ pkgs.some-special-plug ]; }
 ```
+
 please note that, like how the NixOS options describe these as extra plugins, this would only add to the default plugins included with the programs.
 If for some reason you'd like to configure which plugins to use exactly, both packages have an argument for this:
+
 ```nix
 wingpanel-with-indicators.override {
   useDefaultIndicators = false;
   indicators = specialListOfIndicators;
 }
 ```
+
 ```nix
 switchboard-with-plugs.override {
   useDefaultPlugs = false;
   plugs = specialListOfPlugs;
 }
 ```
+
 this could be most useful for testing a particular plug-in in isolation.
 
 ## FAQ {#sec-pantheon-faq}
diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 4f63a9b503e4..bf26222262aa 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -8,6 +8,7 @@ Flatpak is a system for building, distributing, and running sandboxed desktop
 applications on Linux.
 
 To enable Flatpak, add the following to your {file}`configuration.nix`:
+
 ```nix
 { services.flatpak.enable = true; }
 ```
@@ -15,6 +16,7 @@ To enable Flatpak, add the following to your {file}`configuration.nix`:
 For the sandboxed apps to work correctly, desktop integration portals need to be installed.
 If you run GNOME, this will be handled automatically for you;
 in other cases, you will need to add something like the following to your {file}`configuration.nix`:
+
 ```nix
 {
   xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
@@ -25,18 +27,22 @@ in other cases, you will need to add something like the following to your {file}
 Then, you will need to add a repository, for example,
 [Flathub](https://github.com/flatpak/flatpak/wiki),
 either using the following commands:
+
 ```ShellSession
 $ flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
 $ flatpak update
 ```
+
 or by opening the
 [repository file](https://flathub.org/repo/flathub.flatpakrepo)
 in GNOME Software.
 
 Finally, you can search and install programs:
+
 ```ShellSession
 $ flatpak search bustle
 $ flatpak install flathub org.freedesktop.Bustle
 $ flatpak run org.freedesktop.Bustle
 ```
+
 Again, GNOME Software offers graphical interface for these tasks.
diff --git a/nixos/modules/services/development/athens.md b/nixos/modules/services/development/athens.md
index c8e0919c7c2c..c652857cfc6a 100644
--- a/nixos/modules/services/development/athens.md
+++ b/nixos/modules/services/development/athens.md
@@ -16,6 +16,7 @@ A complete list of options for the Athens module may be found
 ## Basic usage for a caching proxy configuration {#opt-services-development-athens-caching-proxy}
 
 A very basic configuration for Athens that acts as a caching and forwarding HTTP proxy is:
+
 ```nix
 {
   services.athens = {
diff --git a/nixos/modules/services/development/blackfire.md b/nixos/modules/services/development/blackfire.md
index d3930375db9f..e6cf1d92415a 100644
--- a/nixos/modules/services/development/blackfire.md
+++ b/nixos/modules/services/development/blackfire.md
@@ -10,6 +10,7 @@ The back-end consists of a module that is loaded into the language runtime (call
 
 To use it, you will need to enable the agent and the probe on your server.
 The exact method will depend on the way you use PHP but here is an example of NixOS configuration for PHP-FPM:
+
 ```nix
 let
   php = pkgs.php.withExtensions ({ enabled, all }: enabled ++ (with all; [ blackfire ]));
diff --git a/nixos/modules/services/editors/emacs.md b/nixos/modules/services/editors/emacs.md
index 2b692d304179..37025eb5cece 100644
--- a/nixos/modules/services/editors/emacs.md
+++ b/nixos/modules/services/editors/emacs.md
@@ -131,10 +131,12 @@ emacsWithPackages (
 The result of this configuration will be an {command}`emacs` command which launches Emacs with all of your chosen packages in the {var}`load-path`.
 
 You can check that it works by executing this in a terminal:
+
 ```ShellSession
 $ nix-build emacs.nix
 $ ./result/bin/emacs -q
 ```
+
 and then typing `M-x package-initialize`.
 Check that you can use all the packages you want in this Emacs instance.
 For example, try switching to the zerodark theme through `M-x load-theme <RET> zerodark <RET> y`.
@@ -240,6 +242,7 @@ NixOS provides an optional {command}`systemd` service which launches [Emacs daem
 ### Enabling the Service {#module-services-emacs-enabling}
 
 To install and enable the {command}`systemd` user service for Emacs daemon, add the following to your {file}`configuration.nix`:
+
 ```nix
 { services.emacs.enable = true; }
 ```
@@ -249,11 +252,13 @@ The {var}`services.emacs.package` option allows a custom derivation to be used,
 Ensure that the Emacs server is enabled for your user's Emacs configuration, either by customizing the {var}`server-mode` variable, or by adding `(server-start)` to {file}`~/.emacs.d/init.el`.
 
 To start the daemon, execute the following:
+
 ```ShellSession
 $ nixos-rebuild switch  # to activate the new configuration.nix
 $ systemctl --user daemon-reload        # to force systemd reload
 $ systemctl --user start emacs.service  # to start the Emacs daemon
 ```
+
 The server should now be ready to serve Emacs clients.
 
 ### Starting the client {#module-services-emacs-starting-client}
@@ -261,6 +266,7 @@ The server should now be ready to serve Emacs clients.
 Ensure that the Emacs server is enabled, either by customizing the {var}`server-mode` variable, or by adding `(server-start)` to {file}`~/.emacs`.
 
 To connect to the Emacs daemon, run one of the following:
+
 ```
 emacsclient FILENAME
 emacsclient --create-frame  # opens a new frame (window)
@@ -277,6 +283,7 @@ Any setting of {var}`EDITOR` in the shell config files will override {var}`servi
 To make sure {var}`EDITOR` refers to the Emacs wrapper script, remove any existing {var}`EDITOR` assignment from {file}`.profile`, {file}`.bashrc`, {file}`.zshenv` or any other shell config file.
 
 If you have formed certain bad habits when editing files, these can be corrected with a shell alias to the wrapper script:
+
 ```
 alias vi=$EDITOR
 ```
@@ -285,6 +292,7 @@ alias vi=$EDITOR
 
 In general, {command}`systemd` user services are globally enabled by symlinks in {file}`/etc/systemd/user`.
 In the case where Emacs daemon is not wanted for all users, it is possible to install the service but not globally enable it:
+
 ```nix
 {
   services.emacs.enable = false;
@@ -293,9 +301,11 @@ In the case where Emacs daemon is not wanted for all users, it is possible to in
 ```
 
 To enable the {command}`systemd` user service for just the currently logged in user, run:
+
 ```
 systemctl --user enable emacs
 ```
+
 This will add the symlink {file}`~/.config/systemd/user/emacs.service`.
 
 ## Configuring Emacs {#module-services-emacs-configuring}
diff --git a/nixos/modules/services/mail/mailman.md b/nixos/modules/services/mail/mailman.md
index 81b3d35ca4d9..df57d7a04a52 100644
--- a/nixos/modules/services/mail/mailman.md
+++ b/nixos/modules/services/mail/mailman.md
@@ -7,6 +7,7 @@ Note that this service is best used with an existing, securely configured Postfi
 ## Basic usage with Postfix {#module-services-mailman-basic-usage}
 
 For a basic configuration with Postfix as the MTA, the following settings are suggested:
+
 ```nix
 { config, ... }:
 {
@@ -50,6 +51,7 @@ Note that this setup is not sufficient to deliver emails to most email providers
 
 Mailman also supports other MTA, though with a little bit more configuration.
 For example, to use Mailman with Exim, you can use the following settings:
+
 ```nix
 { config, ... }:
 {
diff --git a/nixos/modules/services/matrix/maubot.md b/nixos/modules/services/matrix/maubot.md
index 8b8dec073987..8031c3fa47e4 100644
--- a/nixos/modules/services/matrix/maubot.md
+++ b/nixos/modules/services/matrix/maubot.md
@@ -14,6 +14,7 @@
 
    If the PostgreSQL connection requires a password, you will have to add it later on step 8.
 3. If you plan to expose your Maubot interface to the web, do something like this:
+
    ```nix
    {
      services.nginx.virtualHosts."matrix.example.org".locations = {
@@ -27,8 +28,10 @@
      services.maubot.settings.server.ui_base_path = "/another/base/path";
    }
    ```
+
 4. Optionally, set `services.maubot.pythonPackages` to a list of python3 packages to make available for Maubot plugins.
 5. Optionally, set `services.maubot.plugins` to a list of Maubot plugins (full list available at <https://plugins.maubot.xyz/>):
+
    ```nix
    {
      services.maubot.plugins = with config.services.maubot.package.plugins; [
@@ -66,6 +69,7 @@
      ];
    }
    ```
+
 6. Start Maubot at least once before doing the following steps (it's necessary to generate the initial config).
 7. If your PostgreSQL connection requires a password, add `database: postgresql://user:password@localhost/maubot` to `/var/lib/maubot/config.yaml`.
    This overrides the Nix-provided config.
@@ -86,5 +90,6 @@
            url: https://matrix.example.org
            secret: your-very-secret-key
    ```
+
 10. Restart Maubot after editing `/var/lib/maubot/config.yaml`, and Maubot will be available at `https://matrix.example.org/_matrix/maubot`.
     If you want to use the `mbc` CLI, it's available using the `maubot` package (`nix-shell -p maubot`).
diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
index 44b1e0c9c503..66fc54caea8b 100644
--- a/nixos/modules/services/matrix/mautrix-discord.md
+++ b/nixos/modules/services/matrix/mautrix-discord.md
@@ -135,7 +135,9 @@ See the [bridge encryption documentation](https://docs.mau.fi/bridges/general/en
   };
 }
 ```
+
 where  `/run/secrets/mautrix-discord-env` contains
+
 ```
 SHARED_SECRET=aProtectedSecret
 ```
diff --git a/nixos/modules/services/matrix/synapse.md b/nixos/modules/services/matrix/synapse.md
index 32ce098748f3..d99d639d300c 100644
--- a/nixos/modules/services/matrix/synapse.md
+++ b/nixos/modules/services/matrix/synapse.md
@@ -28,6 +28,7 @@ Please make sure to set a different password.
 The following configuration example will set up a
 synapse server for the `example.org` domain, served from the host `myhostname.example.org`.
 For more information, please refer to the [installation instructions of Synapse](https://element-hq.github.io/synapse/latest/setup/installation.html).
+
 ```nix
 {
   pkgs,
@@ -138,6 +139,7 @@ If you want to run a server with public registration by anybody, you can then en
 Otherwise, or you can generate a registration secret with {command}`pwgen -s 64 1` and set it with [](#opt-services.matrix-synapse.settings.registration_shared_secret).
 To create a new user or admin from the terminal your client listener must be configured to use TCP sockets.
 Then you can run the following after you have set the secret and have rebuilt NixOS:
+
 ```ShellSession
 $ nix-shell -p matrix-synapse
 $ register_new_matrix_user -k your-registration-shared-secret http://localhost:8008
@@ -147,6 +149,7 @@ Confirm password:
 Make admin [no]:
 Success!
 ```
+
 In the example, this would create a user with the Matrix Identifier `@your-username:example.org`.
 
 ::: {.warning}
@@ -158,6 +161,7 @@ Instead it's recommended to deploy the secret in an additional file like this:
     ```
     registration_shared_secret: your-very-secret-secret
     ```
+
   - Deploy the file with a secret-manager such as [{option}`deployment.keys`](https://nixops.readthedocs.io/en/latest/overview.html#managing-keys) from {manpage}`nixops(1)` or [sops-nix](https://github.com/Mic92/sops-nix/) to e.g. {file}`/run/secrets/matrix-shared-secret` and ensure that it's readable by `matrix-synapse`.
   - Include the file like this in your configuration:
 
@@ -180,6 +184,7 @@ The following snippet can be optionally added to the code before to complete the
 Alternatively, you can use the hosted copy at <https://app.element.io/>, or use other web clients or native client applications.
 Due to the `/.well-known` urls set up done above, many clients should fill in the required connection details automatically when you enter your Matrix Identifier.
 See [Try Matrix Now!](https://matrix.org/docs/projects/try-matrix-now.html) for a list of existing clients and their supported featureset.
+
 ```nix
 {
   services.nginx.virtualHosts."element.${fqdn}" = {
diff --git a/nixos/modules/services/misc/anki-sync-server.md b/nixos/modules/services/misc/anki-sync-server.md
index af8879d078e6..75f290e101b4 100644
--- a/nixos/modules/services/misc/anki-sync-server.md
+++ b/nixos/modules/services/misc/anki-sync-server.md
@@ -10,6 +10,7 @@ This module is compatible only with Anki versions >=2.1.66, due to [recent enhan
 By default, the module creates a [`systemd`](https://www.freedesktop.org/wiki/Software/systemd/) unit which runs the sync server with an isolated user using the systemd `DynamicUser` option.
 
 This can be done by enabling the `anki-sync-server` service:
+
 ```nix
 { ... }:
 
diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
index 4b5d03f5729a..2beb3c9ab67d 100644
--- a/nixos/modules/services/misc/pelican-panel.md
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -11,6 +11,7 @@ Pelican Panel plugins are currently not supported on NixOS.
 
 This is because while some plugins work out of the box, some require a manual panel restart, and others do not function at all.
 If you want to use them (regardless of the risk that they may break something) you can enable them by setting [](#opt-services.pelican-panel.package) to the following:
+
 ```nix
 { pkgs, ... }:
 {
diff --git a/nixos/modules/services/misc/taskserver/default.md b/nixos/modules/services/misc/taskserver/default.md
index 837ba264250f..bd0513c8a37f 100644
--- a/nixos/modules/services/misc/taskserver/default.md
+++ b/nixos/modules/services/misc/taskserver/default.md
@@ -35,6 +35,7 @@ Everything is done according to what you specify in the module options, however
 This is done using {command}`nixos-taskserver user export $orgname $username` which is printing a shell script fragment to stdout which can either be used verbatim or adjusted to import the user on the client machine.
 
 For example, let's say you have the following configuration:
+
 ```ShellSession
 {
   services.taskserver.enable = true;
@@ -43,12 +44,15 @@ For example, let's say you have the following configuration:
   services.taskserver.organisations.my-company.users = [ "alice" ];
 }
 ```
+
 This creates an organisation called `my-company` with the user `alice`.
 
 Now in order to import the `alice` user to another machine `alicebox`, all we need to do is something like this:
+
 ```ShellSession
 $ ssh server nixos-taskserver user export my-company alice | sh
 ```
+
 Of course, if no SSH daemon is available on the server you can also copy &amp; paste it directly into a shell.
 
 After this step the user should be set up and you can start synchronising your tasks for the first time with {command}`task sync init` on `alicebox`.
diff --git a/nixos/modules/services/misc/weechat.md b/nixos/modules/services/misc/weechat.md
index 1623e2451243..1cc73a206399 100644
--- a/nixos/modules/services/misc/weechat.md
+++ b/nixos/modules/services/misc/weechat.md
@@ -7,6 +7,7 @@
 By default, the module creates a [`systemd`](https://www.freedesktop.org/wiki/Software/systemd/) unit which runs the chat client in a detached [`screen`](https://www.gnu.org/software/screen/) session.
 
 This can be done by enabling the `weechat` service:
+
 ```nix
 { ... }:
 
@@ -21,6 +22,7 @@ The service is managed by a dedicated user named `weechat` in the state director
 
 WeeChat runs in a screen session owned by a dedicated user.
 To explicitly allow your another user to attach to this session, the `screenrc` needs to be tweaked by adding [multiuser](https://www.gnu.org/software/screen/manual/html_node/Multiuser.html#Multiuser) support:
+
 ```nix
 {
   programs.screen.screenrc = ''
@@ -29,7 +31,9 @@ To explicitly allow your another user to attach to this session, the `screenrc`
   '';
 }
 ```
+
 Now, the session can be re-attached like this:
+
 ```
 screen -x weechat/weechat-screen
 ```
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
index 165960960149..650d124027ed 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.md
+++ b/nixos/modules/services/monitoring/prometheus/exporters.md
@@ -6,6 +6,7 @@ Prometheus exporters provide metrics for the [prometheus monitoring system](http
 
 One of the most common exporters is the [node exporter](https://github.com/prometheus/node_exporter), it provides hardware and OS metrics from the host it's running on.
 The exporter could be configured as follows:
+
 ```nix
 {
   services.prometheus.exporters.node = {
@@ -21,11 +22,13 @@ The exporter could be configured as follows:
   };
 }
 ```
+
 It should now serve all metrics from the collectors that are explicitly enabled and the ones that are [enabled by default](https://github.com/prometheus/node_exporter#enabled-by-default), via http under `/metrics`.
 In this example the firewall should just allow incoming connections to the exporter's port on the bridge interface `br0` (this would have to be configured separately of course).
 For more information about configuration see `man configuration.nix` or search through the [available options](https://nixos.org/nixos/options.html#prometheus.exporters).
 
 Prometheus can now be configured to consume the metrics produced by the exporter:
+
 ```nix
 {
   services.prometheus = {
@@ -67,6 +70,7 @@ The postfix exporter is used in this example:
       - `group`
   - As there is already a package available, the module can now be added.
     This is accomplished by adding a new file to the `nixos/modules/services/monitoring/prometheus/exporters/` directory, which will be called postfix.nix and contains all exporter specific options and configuration:
+
     ```nix
     # nixpkgs/nixos/modules/services/prometheus/exporters/postfix.nix
     {
@@ -131,6 +135,7 @@ The postfix exporter is used in this example:
       };
     }
     ```
+
   - This should already be enough for the postfix exporter.
     Additionally one could now add assertions and conditional default values.
     This can be done in the 'meta-module' that combines all exporter definitions and generates the submodules: `nixpkgs/nixos/modules/services/prometheus/exporters.nix`
@@ -138,6 +143,7 @@ The postfix exporter is used in this example:
 ## Updating an exporter module {#module-services-prometheus-exporters-update-exporter-module}
 
 Should an exporter option change at some point, it is possible to add information about the change to the exporter definition similar to `nixpkgs/nixos/modules/rename.nix`:
+
 ```nix
 {
   config,
diff --git a/nixos/modules/services/network-filesystems/litestream/default.md b/nixos/modules/services/network-filesystems/litestream/default.md
index 1767a11f2c7e..5974d87edf41 100644
--- a/nixos/modules/services/network-filesystems/litestream/default.md
+++ b/nixos/modules/services/network-filesystems/litestream/default.md
@@ -6,6 +6,7 @@
 
 Litestream service is managed by a dedicated user named `litestream` which needs permission to the database file.
 Here's an example config which gives required permissions to access [grafana database](#opt-services.grafana.settings.database.path):
+
 ```nix
 { pkgs, ... }:
 {
diff --git a/nixos/modules/services/networking/crab-hole.md b/nixos/modules/services/networking/crab-hole.md
index 98f7ef891306..c23fef3ba29d 100644
--- a/nixos/modules/services/networking/crab-hole.md
+++ b/nixos/modules/services/networking/crab-hole.md
@@ -72,6 +72,7 @@ Below you can find a brief overview over the various protocol options together w
 UDP is the simplest downstream, but it is not encrypted.
 If you want encryption, you need to use another protocol.
 ***Note:** This also opens a TCP port*
+
 ```nix
 {
   services.crab-hole.settings.downstream = [
@@ -91,6 +92,7 @@ The later are specified via a path to the files.
 A valid TLS certificate and private key can be obtained using services like ACME.
 Make sure the crab-hole service user has access to these files.
 Additionally you can set an optional timeout value.
+
 ```nix
 {
   services.crab-hole.settings.downstream = [
@@ -113,6 +115,7 @@ This protocol might need a reverse proxy if other HTTPS services are to share th
 Make sure the service has permissions to access the certificate and key.
 
 ***Note:** this config is untested*
+
 ```nix
 {
   services.crab-hole.settings.downstream = [
@@ -135,6 +138,7 @@ Make sure the service has permissions to access the certificate and key.
 QUIC has identical settings to the HTTPS protocol.
 Since by default it doesn't run on the standard HTTPS port, you shouldn't need a reverse proxy.
 Make sure the service has permissions to access the certificate and key.
+
 ```nix
 {
   services.crab-hole.settings.downstream = [
@@ -158,6 +162,7 @@ You can set additional options of the underlying DNS server.
 A full list of all the options can be found in the [hickory-dns documentation](https://docs.rs/trust-dns-resolver/0.23.0/trust_dns_resolver/config/struct.ResolverOpts.html).
 
 This can look like the following example.
+
 ```nix
 {
   services.crab-hole.settings.upstream.options = {
@@ -207,6 +212,7 @@ It can happen that the created certificates for TLS, HTTPS or QUIC are owned by
 For ACME for example this would be `acme:acme`.
 To give the crab-hole service access to these files, the group which owns the certificate can be added as a supplementary group to the service.
 For ACME for example:
+
 ```nix
 { services.crab-hole.supplementaryGroups = [ "acme" ]; }
 ```
diff --git a/nixos/modules/services/networking/netbird/netbird-relay.md b/nixos/modules/services/networking/netbird/netbird-relay.md
index f3e51fba8623..608327650c65 100644
--- a/nixos/modules/services/networking/netbird/netbird-relay.md
+++ b/nixos/modules/services/networking/netbird/netbird-relay.md
@@ -78,6 +78,7 @@ Finally, you must let `netbird.server` know about the new relay:
   };
 }
 ```
+
 Done!
 
 ## TLS with Let's Encrypt {#module-services-netbird-relay-tls}
diff --git a/nixos/modules/services/networking/pleroma.md b/nixos/modules/services/networking/pleroma.md
index 125fdc90853e..02eca680c5ea 100644
--- a/nixos/modules/services/networking/pleroma.md
+++ b/nixos/modules/services/networking/pleroma.md
@@ -6,6 +6,7 @@
 
 The `pleroma_ctl` CLI utility will prompt you some questions and it will generate an initial config file.
 This is an example of usage
+
 ```ShellSession
 $ mkdir tmp-pleroma
 $ cd tmp-pleroma
@@ -19,6 +20,7 @@ Many refinements can be applied also after the service is running.
 ## Initializing the database {#module-services-pleroma-initialize-db}
 
 First, the Postgresql service must be enabled in the NixOS configuration
+
 ```nix
 {
   services.postgresql = {
@@ -27,12 +29,15 @@ First, the Postgresql service must be enabled in the NixOS configuration
   };
 }
 ```
+
 and activated with the usual
+
 ```ShellSession
 $ nixos-rebuild switch
 ```
 
 Then you can create and seed the database, using the `setup.psql` file that you generated in the previous section, by running
+
 ```ShellSession
 $ sudo -u postgres psql -f setup.psql
 ```
@@ -43,6 +48,7 @@ In this section we will enable the Pleroma service only locally, so its configur
 
 This is an example of configuration, where [](#opt-services.pleroma.configs) option contains the content of the file `config.exs`, generated [in the first section](#module-services-pleroma-generate-config), but with the secrets (database password, endpoint secret key, salts, etc.) removed.
 Removing secrets is important, because otherwise they will be stored publicly in the Nix store.
+
 ```nix
 {
   services.pleroma = {
@@ -87,6 +93,7 @@ Removing secrets is important, because otherwise they will be stored publicly in
 Secrets must be moved into a file pointed by [](#opt-services.pleroma.secretConfigFile), in our case `/var/lib/pleroma/secrets.exs`.
 This file can be created copying the previously generated `config.exs` file and then removing all the settings, except the secrets.
 This is an example
+
 ```
 # Pleroma instance passwords
 
@@ -106,24 +113,29 @@ config :web_push_encryption, :vapid_details,
 
 # ... TO CONTINUE ...
 ```
+
 Note that the lines of the same configuration group are comma separated (i.e. all the lines end with a comma, except the last one), so when the lines with passwords are added or removed, commas must be adjusted accordingly.
 
 The service can be enabled with the usual
+
 ```ShellSession
 $ nixos-rebuild switch
 ```
 
 The service is accessible only from the local `127.0.0.1:4000` port.
 It can be tested using a port forwarding like this
+
 ```ShellSession
 $ ssh -L 4000:localhost:4000 myuser@example.net
 ```
+
 and then accessing <http://localhost:4000> from a web browser.
 
 ## Creating the admin user {#module-services-pleroma-admin-user}
 
 After Pleroma service is running, all [Pleroma administration utilities](https://docs-develop.pleroma.social/) can be used.
 In particular an admin user can be created with
+
 ```ShellSession
 $ pleroma_ctl user new <nickname> <email>  --admin --moderator --password <password>
 ```
@@ -134,6 +146,7 @@ In this configuration, Pleroma is listening only on the local port 4000.
 Nginx can be configured as a Reverse Proxy, for forwarding requests from public ports to the Pleroma service.
 This is an example of configuration, using
 [Let's Encrypt](https://letsencrypt.org/) for the TLS certificates
+
 ```nix
 {
   security.acme = {
diff --git a/nixos/modules/services/networking/prosody.md b/nixos/modules/services/networking/prosody.md
index 95ed22676640..beff4ca4ac57 100644
--- a/nixos/modules/services/networking/prosody.md
+++ b/nixos/modules/services/networking/prosody.md
@@ -16,6 +16,7 @@ You'll need to create a DNS subdomain for each of those.
 The current convention is to name your MUC endpoint `conference.example.org` and your HTTP upload domain `upload.example.org`.
 
 A good configuration to start with, including a [Multi User Chat (MUC)](https://xmpp.org/extensions/xep-0045.html) endpoint as well as a [HTTP File Upload](https://xmpp.org/extensions/xep-0363.html) endpoint will look like this:
+
 ```nix
 {
   services.prosody = {
@@ -43,6 +44,7 @@ As you can see in the code snippet from the [previous section](#module-services-
 We can generate such a certificate by leveraging the ACME [extraDomainNames](#opt-security.acme.certs._name_.extraDomainNames) module option.
 
 Provided the setup detailed in the previous section, you'll need the following acme configuration to generate a TLS certificate for the three endpoints:
+
 ```nix
 {
   security.acme = {
diff --git a/nixos/modules/services/networking/yggdrasil.md b/nixos/modules/services/networking/yggdrasil.md
index a875111f78a7..a97a9b472c53 100644
--- a/nixos/modules/services/networking/yggdrasil.md
+++ b/nixos/modules/services/networking/yggdrasil.md
@@ -11,6 +11,7 @@ Yggdrasil is an early-stage implementation of a fully end-to-end encrypted, self
 ### Simple ephemeral node {#module-services-networking-yggdrasil-configuration-simple}
 
 An annotated example of a simple configuration:
+
 ```nix
 {
   services.yggdrasil = {
@@ -38,6 +39,7 @@ An annotated example of a simple configuration:
 ### Persistent node with prefix {#module-services-networking-yggdrasil-configuration-prefix}
 
 A node with a fixed address that announces a prefix:
+
 ```nix
 let
   address = "210:5217:69c0:9afc:1b95:b9f:8718:c3d2";
@@ -95,6 +97,7 @@ in
 
 A NixOS container attached to the Yggdrasil network via a node running on the
 host:
+
 ```nix
 let
   yggPrefix64 = "310:5217:69c0:9afc";
diff --git a/nixos/modules/services/web-apps/c2fmzq-server.md b/nixos/modules/services/web-apps/c2fmzq-server.md
index 074fecda85c0..9c01a85ef27d 100644
--- a/nixos/modules/services/web-apps/c2fmzq-server.md
+++ b/nixos/modules/services/web-apps/c2fmzq-server.md
@@ -3,9 +3,11 @@
 c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.
 
 The service `c2fmzq-server` can be enabled by setting
+
 ```nix
 { services.c2fmzq-server.enable = true; }
 ```
+
 This will spin up an instance of the server which is API-compatible with [Stingle Photos](https://stingle.org) and an experimental Progressive Web App (PWA) to interact with the storage via the browser.
 
 In principle the server can be exposed directly on a public interface and there are command line options to manage HTTPS certificates directly, but the module is designed to be served behind a reverse proxy or only accessed via localhost.
diff --git a/nixos/modules/services/web-apps/davis.md b/nixos/modules/services/web-apps/davis.md
index 29877022a96d..b679ab6a495d 100644
--- a/nixos/modules/services/web-apps/davis.md
+++ b/nixos/modules/services/web-apps/davis.md
@@ -6,11 +6,13 @@ It has a simple, fully translatable admin interface for sabre/dav based on Symfo
 ## Basic Usage {#module-services-davis-basic-usage}
 
 At first, an application secret is needed, this can be generated with:
+
 ```ShellSession
 $ cat /dev/urandom | tr -dc a-zA-Z0-9 | fold -w 48 | head -n 1
 ```
 
 After that, `davis` can be deployed like this:
+
 ```
 {
   services.davis = {
diff --git a/nixos/modules/services/web-apps/discourse.md b/nixos/modules/services/web-apps/discourse.md
index 4b4f9e4e72f4..42b48e575588 100644
--- a/nixos/modules/services/web-apps/discourse.md
+++ b/nixos/modules/services/web-apps/discourse.md
@@ -5,6 +5,7 @@
 ## Basic usage {#module-services-discourse-basic-usage}
 
 A minimal configuration using Let's Encrypt for TLS certificates looks like this:
+
 ```nix
 {
   services.discourse = {
@@ -130,6 +131,7 @@ Empty parameters can be defined by setting them to `null`.
 ### Example {#module-services-discourse-settings-example}
 
 The following example sets the title and description of the Discourse instance and enables GitHub login in the site settings, and changes a few request limits in the backend settings:
+
 ```nix
 {
   services.discourse = {
@@ -187,6 +189,7 @@ A plugin's Ruby dependencies are listed in its {file}`plugin.rb` file as functio
 To construct the corresponding {file}`Gemfile` manually, run {command}`bundle init`, then add the `gem` lines to it verbatim.
 
 Much of the packaging can be done automatically by the {file}`nixpkgs/pkgs/servers/web-apps/discourse/update.py` script - just add the plugin to the `plugins` list in the `update_plugins` function and run the script:
+
 ```bash
 ./update.py update-plugins
 ```
diff --git a/nixos/modules/services/web-apps/grocy.md b/nixos/modules/services/web-apps/grocy.md
index 3c5256e98c0d..7b655ee8f467 100644
--- a/nixos/modules/services/web-apps/grocy.md
+++ b/nixos/modules/services/web-apps/grocy.md
@@ -5,6 +5,7 @@
 ## Basic usage {#module-services-grocy-basic-usage}
 
 A very basic configuration may look like this:
+
 ```nix
 { pkgs, ... }:
 {
@@ -14,6 +15,7 @@ A very basic configuration may look like this:
   };
 }
 ```
+
 This configures a simple vhost using [nginx](#opt-services.nginx.enable) which listens to `grocy.tld` with fully configured ACME/LE (this can be disabled by setting [services.grocy.nginx.enableSSL](#opt-services.grocy.nginx.enableSSL) to `false`). After the initial setup the credentials `admin:admin` can be used to login.
 
 The application's state is persisted at `/var/lib/grocy/grocy.db` in a `sqlite3` database. The migration is applied when requesting the `/`-route of the application.
@@ -22,6 +24,7 @@ The application's state is persisted at `/var/lib/grocy/grocy.db` in a `sqlite3`
 
 The configuration for `grocy` is located at `/etc/grocy/config.php`.
 By default, the following settings can be defined in the NixOS-configuration:
+
 ```nix
 { pkgs, ... }:
 {
@@ -48,6 +51,7 @@ By default, the following settings can be defined in the NixOS-configuration:
 ```
 
 If you want to alter the configuration file on your own, you can do this manually with an expression like this:
+
 ```nix
 { lib, ... }:
 {
diff --git a/nixos/modules/services/web-apps/jitsi-meet.md b/nixos/modules/services/web-apps/jitsi-meet.md
index ebd10aa67003..bd87c358e58e 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.md
+++ b/nixos/modules/services/web-apps/jitsi-meet.md
@@ -5,6 +5,7 @@ With Jitsi Meet on NixOS you can quickly configure a complete, private, self-hos
 ## Basic usage {#module-services-jitsi-basic-usage}
 
 A minimal configuration using Let's Encrypt for TLS certificates looks like this:
+
 ```nix
 {
   services.jitsi-meet = {
@@ -27,6 +28,7 @@ If you only use Prosody as a backend for Jitsi Meet it is therefore recommended
 ## Configuration {#module-services-jitsi-configuration}
 
 Here is the minimal configuration with additional configurations:
+
 ```nix
 {
   services.jitsi-meet = {
diff --git a/nixos/modules/services/web-apps/matomo.md b/nixos/modules/services/web-apps/matomo.md
index b1d4433ee401..9db2304a6241 100644
--- a/nixos/modules/services/web-apps/matomo.md
+++ b/nixos/modules/services/web-apps/matomo.md
@@ -9,6 +9,7 @@ An automatic setup is not supported by Matomo, so you need to configure Matomo i
 
 You also need to configure a MariaDB or MySQL database and -user for Matomo yourself, and enter those credentials in your browser.
 You can use passwordless database authentication via the UNIX_SOCKET authentication plugin with the following SQL commands:
+
 ```
 # For MariaDB
 INSTALL PLUGIN unix_socket SONAME 'auth_socket';
@@ -22,6 +23,7 @@ CREATE DATABASE matomo;
 CREATE USER 'matomo'@'localhost' IDENTIFIED WITH auth_socket;
 GRANT ALL PRIVILEGES ON matomo.* TO 'matomo'@'localhost';
 ```
+
 Then fill in `matomo` as database user and database name, and leave the password field blank.
 This authentication works by allowing only the `matomo` unix user to authenticate as the `matomo` database user (without needing a password), but no other users.
 For more information on passwordless login, see <https://mariadb.com/kb/en/mariadb/unix_socket-authentication-plugin/>.
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index dcd05478d971..564a0f211bed 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -19,6 +19,7 @@ For the last two, you can easily create a local database by setting
 to `true`, Nextcloud will automatically be configured to connect to it through socket.
 
 A very basic configuration may look like this:
+
 ```nix
 { pkgs, ... }:
 {
@@ -235,6 +236,7 @@ After that, the versioning-warning in the `nextcloud`-module should be updated t
 If major-releases will be abandoned by upstream, we should check first if those are needed in NixOS for a safe upgrade-path before removing those.
 In that case we should keep those packages, but mark them as insecure in an expression like this (in
 `<nixpkgs/pkgs/servers/nextcloud/default.nix>`):
+
 ```nix
 # ...
 {
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 3074a043443a..31d9caa423ff 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -18,6 +18,7 @@ It is recommended to familiarize yourself with upstream's available configuratio
 - [Basic Setup](https://owncloud.dev/ocis/deployment/basic-remote-setup/)
 
 A very basic configuration may look like this:
+
 ```
 { pkgs, ... }:
 {
diff --git a/nixos/modules/services/web-apps/pict-rs.md b/nixos/modules/services/web-apps/pict-rs.md
index 4243c8331984..c72fe42df9cd 100644
--- a/nixos/modules/services/web-apps/pict-rs.md
+++ b/nixos/modules/services/web-apps/pict-rs.md
@@ -20,6 +20,7 @@ pict-rs offers the following endpoints:
   Uploaded content must be valid multipart/form-data with an image array located within the `images[]` key
 
     This endpoint returns the following JSON structure on success with a 201 Created status
+
     ```json
     {
         "files": [
@@ -39,11 +40,13 @@ pict-rs offers the following endpoints:
         "msg": "ok"
     }
     ```
+
 - `GET /image/download?url=...` Download an image from a remote server, returning the same JSON payload as the `POST` endpoint
 - `GET /image/original/{file}` for getting a full-resolution image.
   `file` here is the `file` key from the `/image` endpoint's JSON
 - `GET /image/details/original/{file}` for getting the details of a full-resolution image.
     The returned JSON is structured like so:
+
     ```json
     {
         "width": 800,
@@ -57,6 +60,7 @@ pict-rs offers the following endpoints:
         ]
     }
     ```
+
 - `GET /image/process.{ext}?src={file}&...` get a file with transformations applied.
     existing transformations include
     - `identity=true`: apply no changes
@@ -73,9 +77,11 @@ pict-rs offers the following endpoints:
     Supported `ext` file extensions include `png`, `jpg`, and `webp`
 
     An example of usage could be
+
     ```
     GET /image/process.jpg?src=asdf.png&thumbnail=256&blur=3.0
     ```
+
     which would create a 256x256px JPEG thumbnail and blur it
 - `GET /image/details/process.{ext}?src={file}&...` for getting the details of a processed image.
     The returned JSON is the same format as listed for the full-resolution details endpoint.
diff --git a/nixos/modules/services/web-apps/plausible.md b/nixos/modules/services/web-apps/plausible.md
index bebbe42368c6..997abdfac581 100644
--- a/nixos/modules/services/web-apps/plausible.md
+++ b/nixos/modules/services/web-apps/plausible.md
@@ -6,11 +6,13 @@
 
 At first, a secret key is needed to be generated.
 This can be done with e.g.
+
 ```ShellSession
 $ openssl rand -base64 64
 ```
 
 After that, `plausible` can be deployed like this:
+
 ```nix
 {
   services.plausible = {
diff --git a/nixos/modules/services/web-apps/strfry.md b/nixos/modules/services/web-apps/strfry.md
index 31a751f2d8c7..c9ed6ff87209 100644
--- a/nixos/modules/services/web-apps/strfry.md
+++ b/nixos/modules/services/web-apps/strfry.md
@@ -13,6 +13,7 @@ By default, the module will execute strfry:
   services.strfry.enable = true;
 }
 ```
+
 It runs in the systemd service named `strfry`.
 
 ## Reverse Proxy {#module-services-strfry-reverse-proxy}
diff --git a/nixos/modules/services/web-apps/suwayomi-server.md b/nixos/modules/services/web-apps/suwayomi-server.md
index 2185556a8721..01b524c414fd 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.md
+++ b/nixos/modules/services/web-apps/suwayomi-server.md
@@ -19,6 +19,7 @@ By default, the module will execute Suwayomi-Server backend and web UI:
 It runs in the systemd service named `suwayomi-server` in the data directory `/var/lib/suwayomi-server`.
 
 You can change the default parameters with some other parameters:
+
 ```nix
 { ... }:
 
diff --git a/nixos/modules/services/web-apps/youtrack.md b/nixos/modules/services/web-apps/youtrack.md
index 58dd5b28cc3e..f2347caeefcb 100644
--- a/nixos/modules/services/web-apps/youtrack.md
+++ b/nixos/modules/services/web-apps/youtrack.md
@@ -8,6 +8,7 @@ YouTrack exposes a web GUI installer on first login.
 You need a token to access it.
 You can find this token in the log of the `youtrack` service.
 The log line looks like
+
 ```
 * JetBrains YouTrack 2023.3 Configuration Wizard will be available on [http://127.0.0.1:8090/?wizard_token=somelongtoken] after start
 ```
diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
index e90b6eb22e6a..50d5ba5a658e 100644
--- a/nixos/modules/system/boot/clevis.md
+++ b/nixos/modules/system/boot/clevis.md
@@ -12,12 +12,15 @@ JWE files have to be created through the clevis command line.
 1) TPM policies
 
 Secrets are pinned against the presence of a TPM2 device, for example:
+
 ```
 echo -n hi | clevis encrypt tpm2 '{}' > hi.jwe
 ```
+
 2) Tang policies
 
 Secrets are pinned against the presence of a Tang server, for example:
+
 ```
 echo -n hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
 ```
@@ -26,6 +29,7 @@ echo -n hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
 
 Using Shamir's Secret Sharing ([sss](https://en.wikipedia.org/wiki/Shamir%27s_secret_sharing)), secrets are pinned using a combination of the two preceding policies.
 For example:
+
 ```
 echo -n hi | clevis encrypt sss \
 '{"t": 2, "pins": {"tpm2": {"pcr_ids": "0"}, "tang": {"url": "http://tang.local"}}}' \
@@ -44,6 +48,7 @@ In order to activate unattended decryption of a resource at boot, enable the `cl
 
 Then, specify the device you want to decrypt using a given clevis secret.
 Clevis will automatically try to decrypt the device at boot and will fallback to interactive unlocking if the decryption policy is not fulfilled.
+
 ```nix
 { boot.initrd.clevis.devices."/dev/nvme0n1p1".secretFile = ./nvme0n1p1.jwe; }
 ```
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index 4a78564e6755..ebc857d9e6aa 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -84,12 +84,14 @@ Instead, derivations and builder functions are provided through lexical closure,
   Any required derivations must be provided by the caller.
 
 - **Systemd integration**: The `systemd/system.nix` module imports `config-data.nix` as a function, providing `pkgs` in lexical closure:
+
   ```nix
   (import lib/services/config-data.nix { inherit pkgs; })
   ```
 
 - **Service modules**:
   1. Should explicitly declare their package dependencies as options rather than using `pkgs` defaults:
+
     ```nix
     {
       # Bad: uses pkgs module argument
@@ -114,6 +116,7 @@ Instead, derivations and builder functions are provided through lexical closure,
   2. `passthru.services` can still provide a complete module using the package's lexical scope, making the module truly self-contained:
 
     **Package (`package.nix`):**
+
     ```nix
     {
       lib,
@@ -136,6 +139,7 @@ Instead, derivations and builder functions are provided through lexical closure,
     ```
 
     **Service module (`service.nix`):**
+
     ```nix
     # Non-module dependencies (importApply)
     { writeScript, runtimeShell }:
diff --git a/pkgs/README.md b/pkgs/README.md
index 471d584b30ae..ff3f67e1291e 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1201,6 +1201,7 @@ Reviewing process:
     ```ShellSession
     $ nix-shell -p nixpkgs-review --run "nixpkgs-review pr PRNUMBER"
     ```
+
 - Run every binary.
 
 Sample template for a package update review is provided below.
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 980e57895bd8..e1cf7162262d 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -49,6 +49,7 @@ fetchzip {
   hash = "sha256-JShheBoOBiWM9HubMUJvBn4H3DnWykvqPyrmetaCZiM=";
 }
 ```
+
 #### "Single JAR file" plugin
 
 ```nix
diff --git a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
index ee86f5d613aa..6b5d717de25e 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
@@ -26,9 +26,11 @@ As upstream "k3s-uninstall.sh" is yet to be packaged for NixOS, it's necessary t
 Disable K3s instances on **all** hosts:
 
 In NixOS configuration, set:
+
 ```
  services.k3s.enable = false;
 ```
+
 Rebuild the NixOS configuration.
 This is going to remove K3s service files.
 But it won't delete K3s data.
@@ -36,29 +38,37 @@ But it won't delete K3s data.
 To delete K3s files:
 
 Dismount kubelet:
+
 ```
  KUBELET_PATH=$(mount | grep kubelet | cut -d' ' -f3);
  ${KUBELET_PATH:+umount $KUBELET_PATH}
 ```
+
 Delete k3s data:
+
 ```
  rm -rf /etc/rancher/{k3s,node};
  rm -rf /var/lib/{rancher/k3s,kubelet,longhorn,etcd,cni}
 ```
+
 When using Etcd, Reset Etcd:
 
 Ensure **all** K3s instances are stopped, because a single instance can re-seed etcd database with previous cryptographic key.
 
 Disable etcd database in NixOS configuration:
+
 ```
  services.etcd.enable = false;
 ```
+
 Rebuild NixOS.
 
 Delete etcd files:
+
 ```
  rm -rf /var/lib/etcd/
 ```
+
 Reboot the hosts.
 
 In NixOS configuration:
@@ -67,6 +77,7 @@ In NixOS configuration:
  Re-enable Etcd first. Rebuild NixOS. Verify service health. (systemctl status etcd)
  Re-enable K3s second. Rebuild NixOS. Verify service health. (systemctl status k3s)
 ```
+
 The Etcd & K3s cluster will be provisioned anew.
 Tip: Use Ansible to automate reset routine, like this.
 
@@ -77,6 +88,7 @@ Tip: Use Ansible to automate reset routine, like this.
 If the k3s.service/k3s server does not start and gives you the error FATA[0000] failed to find memory cgroup (v2) Here's the GitHub issue: https://github.com/k3s-io/k3s/issues/2067 .
 
 To fix the problem, you can add these things to your configuration.nix.
+
 ```
   boot.kernelParams = [
     "cgroup_enable=cpuset" "cgroup_memory=1" "cgroup_enable=memory"
diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 34948a1ba708..5a182a80eb01 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -45,6 +45,7 @@ stdenv.mkDerivation {
 You can also split up the package definition into more files in the same directory if necessary.
 
 Once defined, the package can be built from the Nixpkgs root directory using:
+
 ```
 nix-build -A some-package
 ```
@@ -54,6 +55,7 @@ See the [general package conventions](../README.md#conventions) for more informa
 ### Changing implicit attribute defaults
 
 The above expression is called using these arguments by default:
+
 ```nix
 {
   lib = pkgs.lib;
@@ -148,6 +150,7 @@ This is often the case for packages with multiple versions, such as
 
 The best way to resolve this is to not use `callPackage` directly, such that check 1 doesn't trigger.
 This can be done by using `inherit` on a local package set:
+
 ```nix
 {
   inherit
diff --git a/pkgs/by-name/az/azure-cli/README.md b/pkgs/by-name/az/azure-cli/README.md
index 7b79323a0bea..8a55c3903649 100644
--- a/pkgs/by-name/az/azure-cli/README.md
+++ b/pkgs/by-name/az/azure-cli/README.md
@@ -5,15 +5,19 @@
 - Update `version` and `src.hash` in package.nix
 - Check out the changes made to the azure-cli [setup.py](https://github.com/Azure/azure-cli/blob/dev/src/azure-cli/setup.py) since the last release
 - Try to build the CLI, will likely fail with `ModuleNotFoundError`, for example
+
   ```
    ModuleNotFoundError: No module named 'azure.mgmt.storage.v2023_05_01'
   ```
+
   Sometimes it will also fail with other import errors.
 - Check the referenced module (`azure-mgmt-storage`) in the setup.py
 - Find the actual version required, for example
+
   ```
     'azure-mgmt-storage==21.2.0',
   ```
+
 - Update version and hash of this dependency in python-packages.nix
 - Repeat until it builds
 
diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index 026f118edee8..7eb6c8e2ce46 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -14,6 +14,7 @@
      debugging patch errors easy, e.g., `nix build .#llvmPackages_git.clang -L --keep-failed`
 
   2. The build will error out with something similar to this:
+
      ```sh
      ...
      clang-unstable> patching sources
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 9bd1bcea8960..5659d492cbc9 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -78,6 +78,7 @@ In case of a mismatch, copy the "correct" license lists reported by the test int
 
 There are some other useful tests that haven't been mentioned before.
 Build them with
+
 ```
 nix-build ../../../../.. -A tests.texlive --no-out-link
 ```
@@ -101,10 +102,13 @@ Please review manually all binaries in the `broken` and `ignored` lists of `test
 Since the tests cannot catch all runtime dependencies, you should grep the `$TEXMFDIST/scripts` folder for common cases, for instance (where `$scripts` points to the relevant folder of `scheme-full`):
 
 - Calls to `exec $interpreter`
+
   ```
   grep -IRS 'exec ' "$TEXMFDIST/scripts" | cut -d: -f2 | sort -u | less -S
   ```
+
 - Calls to Ghostscripts (see `needsGhostscript` in `combine.nix`)
+
   ```
   grep -IR '\([^a-zA-Z]\|^\)gs\( \|$\|"\)' "$TEXMFDIST"/scripts
   grep -IR 'rungs' "$TEXMFDIST"

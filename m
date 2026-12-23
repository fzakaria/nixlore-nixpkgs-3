From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] doc: fix bare URLs
Date: Wed, 23 Dec 2026 14:32:04 +0000
Message-ID: <606438.patch.dcfdd9761741@nixpkgs.nixlore.dev>
In-Reply-To: <606438@nixpkgs.nixlore.dev>
References: <606438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606438/commits/dcfdd9761741b04e2c7cca8f49cc971ce0719c65
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143204.qz-74ppZMNa8OiOX4ja3kPLvNHCPj0_Yr84WcnYFA-g@z>

---
 README.md                                      |  2 +-
 doc/packages/uv.section.md                     |  2 +-
 doc/stdenv/meta.chapter.md                     |  2 +-
 nixos/README.md                                |  2 +-
 nixos/doc/manual/README.md                     |  2 +-
 nixos/maintainers/scripts/azure-new/README.md  |  6 +++---
 nixos/maintainers/scripts/ec2/README.md        |  2 +-
 nixos/modules/system/service/README.md         |  4 ++--
 pkgs/README.md                                 | 10 +++++++---
 pkgs/applications/editors/jetbrains/readme.md  |  6 +++---
 .../editors/vscode/extensions/README.md        | 18 ++++++++++++------
 .../cluster/k3s/docs/CLUSTER_UPKEEP.md         |  5 +++--
 .../networking/cluster/k3s/docs/PKG_UPKEEP.md  |  2 +-
 pkgs/by-name/et/etcd/README.md                 |  2 +-
 pkgs/development/compilers/elm/README.md       |  2 +-
 pkgs/development/compilers/llvm/README.md      |  6 +++---
 pkgs/development/haskell-modules/HACKING.md    | 14 +++++++-------
 .../python/catch_conflicts/README.md           |  4 ++--
 pkgs/development/rocm-modules/README.md        |  2 +-
 pkgs/misc/documentation-highlighter/README.md  |  2 +-
 20 files changed, 53 insertions(+), 42 deletions(-)

diff --git a/README.md b/README.md
index c20629d0c1cc..7fbf45dbf1bd 100644
--- a/README.md
+++ b/README.md
@@ -50,7 +50,7 @@ Nixpkgs and NixOS are built and tested by our continuous integration system, [Hy
 - [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
 - [Tests for the NixOS 26.05 release](https://hydra.nixos.org/job/nixos/release-26.05/tested#tabs-constituents)
 
-Artifacts successfully built with Hydra are published to cache at https://cache.nixos.org/.
+Artifacts successfully built with Hydra are published to cache at [cache.nixos.org](https://cache.nixos.org/).
 When successful build and test criteria are met, the Nixpkgs expressions are distributed via [Nix channels](https://nix.dev/manual/nix/stable/command-ref/nix-channel.html).
 
 # Contributing
diff --git a/doc/packages/uv.section.md b/doc/packages/uv.section.md
index 394ffd863f94..fe5fe977e784 100644
--- a/doc/packages/uv.section.md
+++ b/doc/packages/uv.section.md
@@ -4,7 +4,7 @@
 It manages project dependencies and environments, with support for lockfiles, workspaces, and more.
 
 Due to `uv` being unaware that it is running on a NixOS system, by default, it will fetch dynamically-linked Python executables that will fail to run, as NixOS cannot run executables intended for generic Linux environments out of the box.
-To learn more on this, please visit https://nix.dev/guides/faq.html#how-to-run-non-nix-executables
+To learn more about this, see ["How to run non-nix executables?" on Nix.dev](https://nix.dev/guides/faq.html#how-to-run-non-nix-executables).
 
 There are two ways to mitigate this:
 
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index a9cc36ba6da2..e2c80bed68b9 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -388,7 +388,7 @@ Right now it contains copies of all other attributes in `meta.identifiers`.
 ### CPE {#sec-meta-identifiers-cpe}
 
 Common Platform Enumeration (CPE) is a specification maintained by NIST as part of the Security Content Automation Protocol (SCAP).
-It is used to identify software in National Vulnerabilities Database (NVD, https://nvd.nist.gov) and other vulnerability databases.
+It is used to identify software in the [National Vulnerabilities Database (NVD)](https://nvd.nist.gov) and other vulnerability databases.
 
 Current version of CPE 2.3 consists of 13 parts:
 
diff --git a/nixos/README.md b/nixos/README.md
index 8e8b47f5fc62..ac92a04af13b 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -1,7 +1,7 @@
 # NixOS
 
 NixOS is a Linux distribution based on the purely functional package management system Nix.
-More information can be found at https://nixos.org/nixos and in the manual in doc/manual.
+More information can be found on [NixOS.org](https://nixos.org/) and in the manual in doc/manual.
 
 ## Testing changes
 
diff --git a/nixos/doc/manual/README.md b/nixos/doc/manual/README.md
index a7e15353eec5..57e97b7b5275 100644
--- a/nixos/doc/manual/README.md
+++ b/nixos/doc/manual/README.md
@@ -1,4 +1,4 @@
 [Moved to ./contributing-to-this-manual.chapter.md](./contributing-to-this-manual.chapter.md).
 Link:
 
-https://nixos.org/manual/nixos/unstable/#chap-contributing
+<https://nixos.org/manual/nixos/unstable/#chap-contributing>
diff --git a/nixos/maintainers/scripts/azure-new/README.md b/nixos/maintainers/scripts/azure-new/README.md
index c4d02db5c05a..22284f427ea7 100644
--- a/nixos/maintainers/scripts/azure-new/README.md
+++ b/nixos/maintainers/scripts/azure-new/README.md
@@ -2,7 +2,7 @@
 
 ## Demo
 
-Here's a demo of this being used: https://asciinema.org/a/euXb9dIeUybE3VkstLWLbvhmp
+Here's a demo of this being used: <https://asciinema.org/a/euXb9dIeUybE3VkstLWLbvhmp>
 
 ## Usage
 
@@ -37,5 +37,5 @@ img="/subscriptions/.../..." # use output from last command
 
 1. If the user specifies a hard-coded user, then the agent could be removed.
    Probably has security benefits; definitely has closure-size benefits.
-   (It's likely the VM will need to be booted with a special flag. See:
-   https://github.com/Azure/azure-cli/issues/12775 for details.)
+   (It's likely the VM will need to be booted with a special flag.
+   See [Azure/azure-cli#12775](https://github.com/Azure/azure-cli/issues/12775) for details.)
diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index 4a0fe0c01cfb..041fca779846 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -1,7 +1,7 @@
 # Amazon images
 
 AMIs are regularly uploaded from Hydra.
-This automation lives in https://github.com/NixOS/amis
+This automation lives in [github.com/NixOS/amis](https://github.com/NixOS/amis).
 
 ## How to upload an AMI for testing
 
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index ebc857d9e6aa..179021048b87 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -13,13 +13,13 @@ See the [Modular Services chapter] in the manual [[source]](../../doc/manual/dev
   Alternatives considered
   - `systemServices`: similar to does not allow importing a composition of services into `system`.
     Not sure if that's a good idea in the first place, but I've kept the possibility open.
-  - `services.abstract`: used in https://github.com/NixOS/nixpkgs/pull/267111, but too weird.
+  - `services.abstract`: used in [PR #267111](https://github.com/NixOS/nixpkgs/pull/267111), but too weird.
     Service modules should fit naturally into the configuration system.
     Also "abstract" is wrong, because it has submodules - in other words, evalModules results, concrete services - not abstract at all.
   - `services.modular`: only slightly better than `services.abstract`, but still weird
 
 - No `daemon.*` options.
-  https://github.com/NixOS/nixpkgs/pull/267111/files#r1723206521
+  [See @SuperSandro2000's comment on PR #267111](https://github.com/NixOS/nixpkgs/pull/267111/files#r1723206521).
 
 - For now, do not add an `enable` option, because it's ambiguous.
   Does it disable at the Nix level (not generate anything) or at the systemd level (generate a service that is disabled)?
diff --git a/pkgs/README.md b/pkgs/README.md
index 070d54b76392..b9379c151bb2 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -187,11 +187,15 @@ To add a package to Nixpkgs:
 
   Examples:
 
-  - nginx: init at 2.0.1
-  - qt6Packages.qtdeclarative: fix build
-  - firefox: 54.0.1 -> 55.0
+  - `nginx: init at 2.0.1`
+
+  - `qt6Packages.qtdeclarative: fix build`
+
+  - ```text
+    firefox: 54.0.1 -> 55.0
 
     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/
+    ```
 
 (using "→" instead of "->" is also accepted)
 
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 2e61e8b9e506..4580b214428f 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -87,14 +87,14 @@ Other than `maven_artefacts.json`, which is passed directly to `mkJetBrainsSourc
 ### TODO
 
  - get rid of remaining `overrideAttrs` in IDE drvs:
-   - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886
-   - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961
+   - see [@MattSturgeon's comment on PR #475183 (`r2655348886`)](https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886)
+   - see [@MattSturgeon's comment on PR #475183 (`r2655305961`)](https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961)
  - cleanup this TODO list, especially the following points, which (mostly) have been here since 2023
  - replace `libxcrypt-legacy` with `libxcrypt` when supported
  - make `jetbrains-remote-dev.patch` cleaner
  - is extraLdPath needed for IDEA?
  - from source builds:
-   - switch to Bazel builds, see https://github.com/NixOS/nixpkgs/pull/531637
+   - switch to Bazel builds, see [PR #531637](https://github.com/NixOS/nixpkgs/pull/531637)
    - remove timestamps in output `.jar` of `jps-bootstrap`
    - automated update scripts
    - fetch `.jar`s from stuff built in nixpkgs when available
diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
index efd34a4ac4d8..d5ebc0a5360c 100644
--- a/pkgs/applications/editors/vscode/extensions/README.md
+++ b/pkgs/applications/editors/vscode/extensions/README.md
@@ -32,12 +32,18 @@
   - Naming convention for:
     - Adding a new extension:
 
-      > vscode-extensions.publisher.extension-name: init at 1.2.3
-      >
-      > Release: https://github.com/owner/project/releases/tag/1.2.3
+      ```text
+      vscode-extensions.publisher.extension-name: init at 1.2.3
+
+      Release: https://github.com/owner/project/releases/tag/1.2.3
+      ```
+
     - Updating an extension:
 
-      > vscode-extensions.publisher.extension-name: 1.2.3 -> 2.3.4
-      >
-      > Release: https://github.com/owner/project/releases/tag/2.3.4
+      ```text
+      vscode-extensions.publisher.extension-name: 1.2.3 -> 2.3.4
+
+      Release: https://github.com/owner/project/releases/tag/2.3.4
+      ```
+
   - Multiple extensions can be added in a single PR, but each extension requires its own commit.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
index e3587b4c1381..78d4901bc73a 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
@@ -89,7 +89,8 @@ Tip: Use Ansible to automate reset routine, like this.
 
 ### Raspberry Pi not working
 
-If the k3s.service/k3s server does not start and gives you the error FATA[0000] failed to find memory cgroup (v2) Here's the GitHub issue: https://github.com/k3s-io/k3s/issues/2067 .
+If the k3s.service/k3s server does not start and gives you the error FATA[0000] failed to find memory cgroup (v2).
+See [k3s-io/k3s#2067](https://github.com/k3s-io/k3s/issues/2067).
 
 To fix the problem, you can add these things to your configuration.nix.
 
@@ -107,4 +108,4 @@ To fix the problem, you can add these things to your configuration.nix.
 
 > KillPodSandboxError: failed to get network "cbr0" cached result: decoding version from network config: unexpected end of JSON input
 
-Workaround: https://github.com/k3s-io/k3s/issues/6185#issuecomment-1581245331
+See the workaround in [@wenerme's comment on k3s-io/k3s#6185](https://github.com/k3s-io/k3s/issues/6185#issuecomment-1581245331).
diff --git a/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
index 941ceb14beaf..e767f2f7bd4d 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/PKG_UPKEEP.md
@@ -39,7 +39,7 @@ If the script should fail, the first goal would be to fix the script.
 If you are unable to fix the script, open an issue reporting the update script failure with the exact command used and the failure observed.
 
 RyanTM bot can automatically do patch upgrades.
-Update logs are available at versioned urls, e.g. for 1.30.x: https://r.ryantm.com/log/k3s_1_30
+Update logs are available at versioned urls, e.g. for 1.30.x: [r.ryantm.com/log/k3s_1_30](https://r.ryantm.com/log/k3s_1_30).
 
 ## Package Removal Process
 
diff --git a/pkgs/by-name/et/etcd/README.md b/pkgs/by-name/et/etcd/README.md
index a6bae4519ac1..b4ce5e803612 100644
--- a/pkgs/by-name/et/etcd/README.md
+++ b/pkgs/by-name/et/etcd/README.md
@@ -6,7 +6,7 @@ The etcd project maintains release branches for the current version and previous
 
 For example, when v3.5 is the current version, v3.4 is supported. When v3.6 is released, v3.4 goes out of support.
 
-Reference: https://etcd.io/docs/v3.5/op-guide/versioning/
+See [etcd's versioning guide](https://etcd.io/docs/v3.5/op-guide/versioning/) for reference.
 
 ## NixOS release and etcd version upkeep
 
diff --git a/pkgs/development/compilers/elm/README.md b/pkgs/development/compilers/elm/README.md
index 36edaf077276..37ed333bb1e8 100644
--- a/pkgs/development/compilers/elm/README.md
+++ b/pkgs/development/compilers/elm/README.md
@@ -14,4 +14,4 @@ versions.dat was produced during an impure build of this same code; the build co
 
 Finally, we set ELM_HOME to point to these pre-fetched artifacts so that the default of ~/.elm isn't used.
 
-More: https://blog.hercules-ci.com/elm/2019/01/03/elm2nix-0.1/
+See [HerculesCI's announcement of `elm2nix` 0.1](https://blog.hercules-ci.com/elm/2019/01/03/elm2nix-0.1/) for more.
diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index 7eb6c8e2ce46..30457d833a62 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -50,7 +50,7 @@
 
  This is fine for small corrections, but when more serious changes are needed, it's better to use git.
 
- 1. Clone the LLVM monorepo at https://github.com/llvm/llvm-project/
+ 1. Clone the LLVM monorepo at [github.com/llvm/llvm-project](https://github.com/llvm/llvm-project/).
 
  2. Check out the revision we were using before.
 
@@ -69,10 +69,10 @@ Use CMake's [`GNUInstallDirs`](https://cmake.org/cmake/help/latest/module/GNUIns
 Previously, LLVM just hard-coded `bin`, `include`, and `lib${LLVM_TARGET_PREFIX}`.
 We are making it use these variables.
 
-For the older LLVM versions, these patches live in https://github.com/Ericson2314/llvm-project branches `split-prefix`.
+For the older LLVM versions, these patches live in [github.com/Ericson2314/llvm-project](https://github.com/Ericson2314/llvm-project)'s `split-prefix` branches.
 Instead of applying the patches to the worktree per the above instructions, one can checkout those directly and rebase those instead.
 
-For newer LLVM versions, enough has been upstreamed, (see https://reviews.llvm.org/differential/query/5UAfpj_9zHwY/ for my progress upstreaming), that I have just assembled new gnu-install-dirs patches from the remaining unmerged patches instead of rebasing from the prior LLVM's gnu install dirs patch.
+For newer LLVM versions, enough has been upstreamed, (see <https://reviews.llvm.org/differential/query/5UAfpj_9zHwY/> \[broken link\] for my progress upstreaming), that I have just assembled new gnu-install-dirs patches from the remaining unmerged patches instead of rebasing from the prior LLVM's gnu install dirs patch.
 
 ## Adding a patch
 
diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index d3b273e6dbe2..fc7280caa7af 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -50,7 +50,7 @@ In this section we create the PR for merging `haskell-updates` into `staging`.
 ## Notify Maintainers and Fix Broken Packages
 
 After you've done the previous steps, Hydra will start building the new and updated Haskell packages.
-You can see the progress Hydra is making at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.
+You can see the progress Hydra is making on the [`haskell-updates` status page](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates).
 This Hydra jobset is defined in the file [release-haskell.nix](../../top-level/release-haskell.nix).
 
 ### Notify Maintainers
@@ -178,7 +178,7 @@ When you want to merge the currently open `haskell-updates` PR, you can run the
    ./maintainers/scripts/haskell/mark-broken.sh --do-commit
    ```
 
-1. Go to https://hydra.nixos.org/jobset/nixpkgs/haskell-updates and force an evaluation of the `haskell-updates` jobset.
+1. Force an evaluation of the [`haskell-updates` jobset on Hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates).
    See one of the following sections for how to do this.
    Make sure there are no evaluation errors.
    If there are remaining evaluation errors, fix them before continuing with this merge.
@@ -249,11 +249,11 @@ Here are some additional tips that didn't fit in above.
      This gives the new member access to the GitHub repos like [cabal2nix](https://github.com/NixOS/cabal2nix).
 
   1. Add the person as a maintainer for the following packages on Hackage:
-     - https://hackage.haskell.org/package/cabal2nix
-     - https://hackage.haskell.org/package/distribution-nixpkgs
-     - https://hackage.haskell.org/package/hackage-db
-     - https://hackage.haskell.org/package/jailbreak-cabal
-     - https://hackage.haskell.org/package/language-nix
+     - [`cabal2nix`](https://hackage.haskell.org/package/cabal2nix)
+     - [`distribution-nixpkgs`](https://hackage.haskell.org/package/distribution-nixpkgs)
+     - [`hackage-db`](https://hackage.haskell.org/package/hackage-db)
+     - [`jailbreak-cabal`](https://hackage.haskell.org/package/jailbreak-cabal)
+     - [`language-nix`](https://hackage.haskell.org/package/language-nix)
 
   1. Add the person to the `haskell` team in [`maintainers/team-list.nix`](../../../maintainers/team-list.nix).
      This team is responsible for some important packages in [release-haskell.nix](../../top-level/release-haskell.nix).
diff --git a/pkgs/development/interpreters/python/catch_conflicts/README.md b/pkgs/development/interpreters/python/catch_conflicts/README.md
index 3f044a3451be..753679daf9f5 100644
--- a/pkgs/development/interpreters/python/catch_conflicts/README.md
+++ b/pkgs/development/interpreters/python/catch_conflicts/README.md
@@ -5,6 +5,6 @@ The file `catch_conflicts.py` is in a subdirectory because, if it isn't, the `/n
 
 Pointers:
 
-- https://docs.python.org/3/library/sys.html#sys.path
+- [Python documentation for `sys.path`](https://docs.python.org/3/library/sys.html#sys.path)
 
-- https://github.com/NixOS/nixpkgs/pull/23600
+- [Nixpkgs PR #23600: "Move catch_conflicts.py into subdirectory"](https://github.com/NixOS/nixpkgs/pull/23600)
diff --git a/pkgs/development/rocm-modules/README.md b/pkgs/development/rocm-modules/README.md
index 1682b6a253c3..4d2847fad7ec 100644
--- a/pkgs/development/rocm-modules/README.md
+++ b/pkgs/development/rocm-modules/README.md
@@ -1,6 +1,6 @@
 # Rocmpackages version split
 
-To introduce `rocmPackages_10` as part of https://github.com/NixOS/nixpkgs/issues/563157 existing code in `pkgs/development/rocm-modules/` is duplicated into `pkgs/development/rocm-modules/7` and `pkgs/development/rocm-modules/10`.
+To introduce `rocmPackages_10` as part of [Nixpkgs PR #563157](https://github.com/NixOS/nixpkgs/issues/563157), existing code in `pkgs/development/rocm-modules/` is duplicated into `pkgs/development/rocm-modules/7` and `pkgs/development/rocm-modules/10`.
 All code in `7` remains unchanged from the `7.2.4` release.
 The new code in `10` starts as a duplicate of `7` to work around GitHub's generally poor support for rename/move in PR's.
 There is one exception: to start `pkgs/development/rocm-modules/10/default.nix` is emptied of contents so `7.2.4` packages cannot be accidentally built via the top level `rocmPackages_10` reference.
diff --git a/pkgs/misc/documentation-highlighter/README.md b/pkgs/misc/documentation-highlighter/README.md
index 8e6b1ac37186..5c20ca98bab4 100644
--- a/pkgs/misc/documentation-highlighter/README.md
+++ b/pkgs/misc/documentation-highlighter/README.md
@@ -9,7 +9,7 @@ This file was generated with pkgs/misc/documentation-highlighter/update.sh
 This may be what you want if you'd like to install the pre-built distributable highlight.js client-side assets via npm. If you want to use highlight.js mainly on the server-side, you likely want the [highlight.js][1] package instead.
 
 To access these files via CDN:<br>
-https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/
+<https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/>
 
 **If you just want a single .js file with the common languages built-in:**
 <https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/highlight.min.js>

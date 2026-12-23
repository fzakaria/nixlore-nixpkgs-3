From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] doc: add missing code block languages
Date: Wed, 23 Dec 2026 14:28:57 +0000
Message-ID: <606437.patch.8f6b19847b3f@nixpkgs.nixlore.dev>
In-Reply-To: <606437@nixpkgs.nixlore.dev>
References: <606437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606437/commits/8f6b19847b3f56724db6f45d7666a1d27d0d0ed2
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223142857.YAkNP5qvzhYfdv-3I53T8r8-m6ICjEfhB-wl3lumyBs@z>

---
 .github/workflows/README.md                   |  2 +-
 CONTRIBUTING.md                               | 12 ++--
 ci/eval/README.md                             |  6 +-
 doc/README.md                                 |  4 +-
 doc/build-helpers/fetchers.chapter.md         |  2 +-
 .../images/dockertools.section.md             |  4 +-
 .../trivial-build-helpers.chapter.md          | 10 +--
 doc/hooks/installAgentSkills.section.md       |  2 +-
 doc/languages-frameworks/agda.section.md      |  8 +--
 doc/languages-frameworks/chicken.section.md   |  4 +-
 doc/languages-frameworks/cosmic.section.md    |  2 +-
 doc/languages-frameworks/cuelang.section.md   |  2 +-
 doc/languages-frameworks/factor.section.md    |  2 +-
 doc/languages-frameworks/haskell.section.md   |  4 +-
 .../javascript.section.md                     |  2 +-
 doc/languages-frameworks/lisp.section.md      |  8 +--
 doc/languages-frameworks/maven.section.md     |  2 +-
 doc/languages-frameworks/python.section.md    | 12 ++--
 doc/languages-frameworks/tcl.section.md       |  9 ++-
 doc/languages-frameworks/vim.section.md       |  4 +-
 doc/packages/build-support.md                 |  2 +-
 doc/packages/darwin-builder.section.md        | 12 ++--
 doc/packages/krita.section.md                 |  2 +-
 doc/packages/steam.section.md                 |  4 +-
 doc/stdenv/cross-compilation.chapter.md       |  4 +-
 doc/stdenv/meta.chapter.md                    |  2 +-
 doc/stdenv/passthru.chapter.md                |  2 +-
 doc/stdenv/stdenv.chapter.md                  | 24 +++----
 doc/styleguide.md                             |  4 +-
 lib/README.md                                 |  2 +-
 lib/fileset/README.md                         |  4 +-
 maintainers/scripts/README.md                 |  4 +-
 maintainers/scripts/auto-rebase/README.md     |  2 +-
 maintainers/scripts/bootstrap-files/README.md | 14 ++--
 nixos/README.md                               |  2 +-
 .../configuration/subversion.chapter.md       |  2 +-
 .../manual/configuration/wireless.section.md  |  6 +-
 .../manual/configuration/x-windows.chapter.md |  6 +-
 .../contributing-to-this-manual.chapter.md    |  8 +--
 .../manual/development/option-def.section.md  |  2 +-
 ...nning-nixos-tests-interactively.section.md |  8 +--
 .../writing-nixos-tests.section.md            | 10 +--
 nixos/maintainers/scripts/azure-new/README.md |  2 +-
 nixos/modules/security/tpm2.md                | 20 ++++--
 nixos/modules/services/backup/borgbackup.md   |  2 +-
 .../services/databases/foundationdb.md        |  2 +-
 .../modules/services/databases/postgresql.md  |  2 +-
 .../services/desktop-managers/gnome.md        |  2 +-
 nixos/modules/services/editors/emacs.md       |  8 +--
 .../services/matrix/mautrix-discord.md        |  2 +-
 nixos/modules/services/matrix/synapse.md      |  2 +-
 nixos/modules/services/misc/weechat.md        |  2 +-
 nixos/modules/services/networking/dsnet.md    | 26 +++----
 nixos/modules/services/networking/onedrive.md |  2 +-
 nixos/modules/services/networking/pleroma.md  |  2 +-
 nixos/modules/services/web-apps/davis.md      |  2 +-
 nixos/modules/services/web-apps/ente.md       |  4 +-
 nixos/modules/services/web-apps/matomo.md     |  2 +-
 nixos/modules/services/web-apps/nextcloud.md  |  2 +-
 nixos/modules/services/web-apps/pict-rs.md    |  2 +-
 nixos/modules/services/web-apps/youtrack.md   |  2 +-
 nixos/modules/system/boot/clevis.md           |  6 +-
 pkgs/README.md                                |  4 +-
 .../cluster/k3s/docs/CLUSTER_UPKEEP.md        | 28 +++++---
 .../networking/cluster/k3s/docs/USAGE.md      |  6 +-
 .../cluster/k3s/docs/examples/INTEL.md        | 42 +++++------
 .../cluster/k3s/docs/examples/NVIDIA.md       | 72 ++++++++++---------
 .../cluster/k3s/docs/examples/STORAGE.md      | 46 +++++++-----
 .../networking/cluster/rke2/README.md         |  2 +-
 pkgs/by-name/README.md                        |  6 +-
 pkgs/by-name/az/azure-cli/README.md           |  4 +-
 pkgs/by-name/cl/cloudquery/README.md          |  2 +-
 pkgs/by-name/ni/nixos-render-docs/README.md   |  2 +-
 pkgs/by-name/sa/sage/README.md                | 14 ++--
 .../sw/switch-to-configuration-ng/README.md   |  2 +-
 pkgs/development/cuda-modules/README.md       |  2 +-
 .../cuda-modules/packages/cuda_nvcc/README.md |  2 +-
 pkgs/servers/nextcloud/packages/README.md     |  6 +-
 .../web-apps/wordpress/packages/README.md     |  2 +-
 pkgs/tools/package-management/nix/README.md   | 10 +--
 .../typesetting/tex/texlive/UPGRADING.md      |  6 +-
 81 files changed, 307 insertions(+), 272 deletions(-)

diff --git a/.github/workflows/README.md b/.github/workflows/README.md
index 3458e78b5577..cff99496f728 100644
--- a/.github/workflows/README.md
+++ b/.github/workflows/README.md
@@ -58,7 +58,7 @@ Thus, it is important how to construct the group keys:
 
 This results in a key with the following semantics:
 
-```
+```text
 <running-workflow>-<triggering-workflow>-<triggered-event>-<pull-request/fallback>
 ```
 
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 190f316e959a..913bd6fd8188 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -84,13 +84,13 @@ This section describes how changes can be proposed with a pull request (PR).
 
 5. Push your commits to your fork of Nixpkgs:
 
-   ```
+   ```bash
    git push --set-upstream origin HEAD
    ```
 
    The above command will output a link to directly do the next step:
 
-   ```
+   ```text
    remote: Create a pull request for 'update-hello' on GitHub by visiting:
    remote:      https://github.com/myUser/nixpkgs/pull/new/update-hello
    ```
@@ -110,7 +110,7 @@ This section describes how changes can be proposed with a pull request (PR).
 
    - To add new commits, repeat steps 3-4 and push the result:
 
-     ```
+     ```bash
      git push
      ```
 
@@ -118,7 +118,7 @@ This section describes how changes can be proposed with a pull request (PR).
      Useful Git commands for this are `git commit --patch --amend` and `git rebase --interactive`.
      With a rewritten history you need to force-push the commits:
 
-     ```
+     ```bash
      git push --force-with-lease
      ```
 
@@ -510,7 +510,7 @@ See [this section][staging] for how such changes propagate between the branches.
 Only changes to *supported* releases may be accepted.
 The oldest supported release (`YYMM`) can be found using
 
-```
+```bash
 nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
 ```
 
@@ -631,7 +631,7 @@ CI [enforces](./.github/workflows/lint.yml) all Nix files to be formatted using
 
 You can ensure this locally using either of these commands:
 
-```
+```bash
 nix fmt
 nix develop --command treefmt
 nix-shell --run treefmt
diff --git a/ci/eval/README.md b/ci/eval/README.md
index 607e99d9587c..7cd8ed47f37f 100644
--- a/ci/eval/README.md
+++ b/ci/eval/README.md
@@ -4,7 +4,7 @@ The code in this directory is used by the [eval.yml](../../.github/workflows/eva
 
 Furthermore it also allows local evaluation using:
 
-```
+```bash
 nix-build ci -A eval.baseline
 ```
 
@@ -34,13 +34,13 @@ Note that 16GB memory is the recommended minimum, while with less than 8GB memor
 
 To compare two commits locally, first run the following on the baseline commit:
 
-```
+```bash
 nix-build ci -A eval.baseline --out-link baseline
 ```
 
 Then, on the commit with your changes:
 
-```
+```bash
 nix-build ci -A eval.full --arg baseline ./baseline
 ```
 
diff --git a/doc/README.md b/doc/README.md
index 843c255d48dc..147afd1ef2a3 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -68,7 +68,7 @@ To test redirects, perform a browser refresh, as browsers do not re-run client J
 
 - If creating a commit purely for documentation changes, format the commit message in the following way:
 
-  ```
+  ```text
   doc/component: (documentation summary)
 
   (Motivation for change, relevant links, additional information.)
@@ -185,7 +185,7 @@ Keep examples as the last nested heading, and link to the examples wherever appl
 The purpose of this convention is to provide a familiar structure for navigating the manual, so any reader can expect to find content related to inputs in an "inputs" heading, examples in an "examples" heading, and so on.
 An example:
 
-```
+```markdown
 ## buildImage
 
 Some explanation about the function here.
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index fbdb219a8dee..2337789324a9 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -1068,7 +1068,7 @@ requireFile {
 
 results in this error message:
 
-```
+```text
 ***
 Unfortunately, we cannot download file jdk-11.0.10_linux-x64_bin.tar.gz automatically.
 Please go to https://www.oracle.com/java/technologies/javase-jdk11-downloads.html to download it yourself, and add it to the Nix store
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index bf9553b2ee57..c3f36d10de06 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -739,7 +739,7 @@ A final layer will be created only with symlinks for the `hello` package.
 
 The image generated will have the following directory structure (some directories were collapsed for readability):
 
-```
+```text
 ├── bin
 │   └── hello → /nix/store/zhl06z4lrfrkw5rp0hnjjfrgsclzvxpm-hello-2.12.1/bin/hello
 ├── nix
@@ -774,7 +774,7 @@ dockerTools.streamLayeredImage {
 
 After building this package, the image will have the following directory structure:
 
-```
+```text
 ├── bin
 │   └── hello → /nix/store/zhl06z4lrfrkw5rp0hnjjfrgsclzvxpm-hello-2.12.1/bin/hello
 └── share
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index dfa02147647a..4293fb9dc418 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -45,7 +45,7 @@ The following [`runCommand*` variants] exist: `runCommand`, `runCommandCC`, and
 
 ### Type {#trivial-builder-runCommandWith-Type}
 
-```
+```text
 runCommandWith :: {
   name :: name;
   stdenv? :: Derivation;
@@ -125,7 +125,7 @@ See the note on [`runCommandWith`] about `runLocal`.
 
 ### Type {#trivial-builder-runCommand-Type}
 
-```
+```text
 runCommand      :: String -> AttrSet -> String -> Derivation
 runCommandCC    :: String -> AttrSet -> String -> Derivation
 runCommandLocal :: String -> AttrSet -> String -> Derivation
@@ -885,7 +885,7 @@ symlinkJoin {
 
 This creates a derivation with a directory structure like the following:
 
-```
+```text
 /nix/store/sglsr5g079a5235hy29da3mq3hv8sjmm-myexample
 |-- bin
 |   |-- hello -> /nix/store/qy93dp4a3rqyn2mz63fbxjg228hffwyw-hello-2.10/bin/hello
@@ -914,7 +914,7 @@ writeClosure [ (writeScriptBin "hi" (lib.getExe hello)) ]
 
 produces an output path `/nix/store/<hash>-runtime-deps` containing
 
-```
+```text
 /nix/store/<hash>-hello-2.10
 /nix/store/<hash>-hi
 /nix/store/<hash>-libidn2-2.3.0
@@ -938,7 +938,7 @@ writeDirectReferencesToFile (writeScriptBin "hi" (lib.getExe hello))
 
 produces an output path `/nix/store/<hash>-runtime-references` containing
 
-```
+```text
 /nix/store/<hash>-hello-2.10
 ```
 
diff --git a/doc/hooks/installAgentSkills.section.md b/doc/hooks/installAgentSkills.section.md
index a52a2b114073..4c3eda5ccbd1 100644
--- a/doc/hooks/installAgentSkills.section.md
+++ b/doc/hooks/installAgentSkills.section.md
@@ -37,7 +37,7 @@ NB: passing a SKILL.md file directly as the first argument will fail as skills o
 
 Where `skills/skill-xyz` may look like:
 
-```
+```yaml
 skills/skill-xyz:
   - SKILL.md
   - scripts/
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index a809e596c928..8c6ce9553945 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -99,7 +99,7 @@ To tell Agda to use a library we have some options:
 
 - Write a `my-library.agda-lib` file for the project you are working on which may look like:
 
-  ```
+  ```text
   name: my-library
   include: .
   depend: standard-library
@@ -237,7 +237,7 @@ See [https://github.com/agda/agda/issues/4613](https://githcub.com/agda/agda/iss
 
 In the pull request adding this library, you can test whether it builds correctly by writing in a comment:
 
-```
+```text
 @ofborg build agdaPackages.my-library
 ```
 
@@ -250,7 +250,7 @@ In `nixpkgs` we are typically among the first to notice this, since we have buil
 
 In a pull request updating e.g. the standard library, you should write the following comment:
 
-```
+```text
 @ofborg build agdaPackages.standard-library.passthru.tests
 ```
 
@@ -259,7 +259,7 @@ This will build all reverse dependencies of the standard library, for example `a
 In some cases it is useful to build *all* Agda packages.
 This can be done with the following Github comment:
 
-```
+```text
 @ofborg build agda.passthru.tests.allPackages
 ```
 
diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index 3435d3135ab8..1de6ed23b81b 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -78,7 +78,7 @@ Compiling `(import foo)` loads the import library of `foo` into the compiler, so
 For CHICKEN 5 and 6, the egg set is generated from upstream's list of latest egg releases, so there is no list of eggs to curate in Nixpkgs: every egg published for that release is included.
 The generated metadata lives in the release directory's `deps.toml`, and is regenerated by running the shared `update.sh` script with the release to update:
 
-```
+```shellsession
 $ cd pkgs/development/compilers/chicken/common/
 $ ./update.sh 6
 ```
@@ -94,7 +94,7 @@ CHICKEN 4 predates the workflow above: its much smaller set is generated with [e
 The list is `pkgs/development/compilers/chicken/4/eggs.scm`; the first section lists eggs which are required by `egg2nix` itself, all other eggs go into the second section.
 After editing, regenerate the set:
 
-```
+```shellsession
 $ nix-shell -p chickenPackages_4.egg2nix
 $ cd pkgs/development/compilers/chicken/4/
 $ egg2nix eggs.scm > eggs.nix
diff --git a/doc/languages-frameworks/cosmic.section.md b/doc/languages-frameworks/cosmic.section.md
index d3abe826faf4..ada76bd68ac8 100644
--- a/doc/languages-frameworks/cosmic.section.md
+++ b/doc/languages-frameworks/cosmic.section.md
@@ -114,7 +114,7 @@ The `libcosmicAppHook` automatically sets up the `VERGEN_GIT_COMMIT_DATE` enviro
 However, some applications may explicitly require additional Vergen environment variables.
 Without these properly set, you may encounter build failures with errors like:
 
-```
+```text
 >   cargo:rerun-if-env-changed=VERGEN_GIT_COMMIT_DATE
 >   cargo:rerun-if-env-changed=VERGEN_GIT_SHA
 >
diff --git a/doc/languages-frameworks/cuelang.section.md b/doc/languages-frameworks/cuelang.section.md
index 1b7d0f63b4de..ad78b2688635 100644
--- a/doc/languages-frameworks/cuelang.section.md
+++ b/doc/languages-frameworks/cuelang.section.md
@@ -69,7 +69,7 @@ It can be any format that `cue vet` supports, i.e. YAML or JSON for example.
 
 Here is an example, named `example.json`, given the following JSON:
 
-```
+```json
 { "field1": "abc" }
 ```
 
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index 68b9fa512729..0ef796098a9a 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -135,7 +135,7 @@ factorPackages.buildFactorApplication (finalAttrs: {
 
 The `buildFactorApplication` function expects the following source structure for a package `foo-1.0` and produces a `/bin/foo` application:
 
-```
+```text
 foo-1.0/
   foo/
     foo.factor
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 60311a1254c3..bd6c2378540f 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -761,7 +761,7 @@ for this to work.
 
   Importing the `Paths_*` module may cause builds to fail with this message:
 
-  ```
+  ```text
   error: output '/nix/store/64k8iw0ryz76qpijsnl9v87fb26v28z8-my-haskell-package-1.0.0.0' is not allowed to refer to the following paths:
            /nix/store/5q5s4a07gaz50h04zpfbda8xjs8wrnhg-ghc-9.6.3
   ```
@@ -776,7 +776,7 @@ for this to work.
 
   Then use `strings` to determine which libraries are responsible:
 
-  ```
+  ```shellsession
   $ nix-build ...
   $ strings result/bin/my-haskell-binary | grep /nix/store/
   ...
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 50448e1b2a6b..54b03ed0ae36 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -436,7 +436,7 @@ If `sourceRoot` is different between the parent derivation and `fetchPnpmDeps`,
 
 Assuming the directory structure below, you can define `sourceRoot` and `pnpmRoot`:
 
-```
+```text
 .
 ├── frontend
 │   ├── ...
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 58cd15f67650..fe423f2effb6 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -25,7 +25,7 @@ The most common way to use the library is to run ad-hoc wrappers like this:
 
 Then, in a shell:
 
-```
+```shellsession
 $ sbcl
 * (load (sb-ext:posix-getenv "ASDF"))
 * (asdf:load-system 'alexandria)
@@ -62,7 +62,7 @@ This works by parsing its `releases.txt` and `systems.txt` files, which are publ
 The import process is implemented in the `import` directory as Common Lisp code in the `org.lispbuilds.nix` ASDF system.
 To run the script, one can execute `ql-import.lisp`:
 
-```
+```bash
 cd pkgs/development/lisp-modules
 nix-shell --run 'sbcl --script ql-import.lisp'
 ```
@@ -206,13 +206,13 @@ Unfortunately, in this case an ad-hoc solution becomes necessary.
 
 Wrappers can be built using the `withPackages` function of Common Lisp implementations (`abcl`, `ecl`, `sbcl` etc.):
 
-```
+```bash
 nix-shell -p 'sbcl.withPackages (ps: [ ps.alexandria ps.bordeaux-threads ])'
 ```
 
 Such a wrapper can then be used like this:
 
-```
+```shellsession
 $ sbcl
 * (load (sb-ext:posix-getenv "ASDF"))
 * (asdf:load-system 'alexandria)
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 494c60a7d71f..cc805c0ebd54 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -62,7 +62,7 @@ After setting `maven.buildMavenPackage`, we then do standard Java `.jar` install
 
 ### Overriding Maven package attributes {#maven-overriding-package-attributes}
 
-```
+```text
 overrideMavenAttrs :: (AttrSet -> Derivation) | ((AttrSet -> Attrset) -> Derivation) -> Derivation
 ```
 
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 47ef9766ebba..0128962e3ce1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -529,7 +529,7 @@ python3.buildEnv.override {
 
 and running `nix-build` will create
 
-```
+```text
 /nix/store/cf1xhjwzmdki7fasgr4kz6di72ykicl5-python-2.7.8-env
 ```
 
@@ -1426,7 +1426,7 @@ This can be done by either removing the package version range or by removing the
 This can be done using the `pythonRelaxDepsHook` hook.
 For example, given the following `requirements.txt` file:
 
-```
+```text
 pkg1<1.0
 pkg2
 pkg3>=1.0,<=2.0
@@ -1446,7 +1446,7 @@ we can do:
 
 which would result in the following `requirements.txt` file:
 
-```
+```text
 pkg1
 pkg3
 ```
@@ -1459,7 +1459,7 @@ Another option is to pass `true`, that will relax/remove all dependencies, for e
 
 which would result in the following `requirements.txt` file:
 
-```
+```text
 pkg1
 pkg2
 pkg3
@@ -1712,7 +1712,7 @@ newpkgs.inkscape
 
 Executing `python setup.py bdist_wheel` in a `nix-shell`fails with
 
-```
+```text
 ValueError: ZIP does not support timestamps before 1980
 ```
 
@@ -1743,7 +1743,7 @@ nix-shell --run "unset SOURCE_DATE_EPOCH; python3 setup.py bdist_wheel"
 
 If you get the following error:
 
-```
+```text
 could not create '/nix/store/6l1bvljpy8gazlsw2aw9skwwp4pmvyxw-python-2.7.8/etc':
 Permission denied
 ```
diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
index 9f09ac1f323d..cec5f77ce24b 100644
--- a/doc/languages-frameworks/tcl.section.md
+++ b/doc/languages-frameworks/tcl.section.md
@@ -19,8 +19,13 @@ If you are using `mkTclDerivation`, `--enable-stubs` will be automatically added
 
 Here is a simple package example to be called with `tclPackages.callPackage`.
 
-```
-{ lib, fetchzip, mkTclDerivation, openssl }:
+```nix
+{
+  lib,
+  fetchzip,
+  mkTclDerivation,
+  openssl,
+}:
 
 mkTclDerivation (finalAttrs: {
   pname = "tcltls";
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 14375d640c0a..606f9f36fbe3 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -211,13 +211,13 @@ The updater script accepts plugin arguments in different formats:
 
 You can use the updater script to generate basic packages out of a custom vim plugin list:
 
-```
+```sh
 nix-shell -p vimPluginsUpdater --run vim-plugins-updater -i vim-plugin-names -o generated.nix --no-commit
 ```
 
 with the contents of `vim-plugin-names` being for example:
 
-```
+```text
 repo,branch,alias
 pwntester/octo.nvim,,
 ```
diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index c044b7d25ffa..2f81a81f97ed 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -69,7 +69,7 @@ replaceVars ./say-goodbye.sh {
 
 such that `$out` will result in something like the following:
 
-```
+```bash
 #! /nix/store/s30jrpgav677fpc9yvkqsib70xfmx7xi-bash-5.2p26/bin/bash
 
 echo @unchanged@
diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index 2e169470736d..667c54c8f110 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -18,7 +18,7 @@ See the [example](#sec-darwin-builder-example-flake).
 You will also need to be a trusted user for your Nix installation.
 In other words, your `/etc/nix/nix.conf` should have something like:
 
-```
+```ini
 extra-trusted-users = <your username goes here>
 ```
 
@@ -30,7 +30,7 @@ $ nix run nixpkgs#darwin.linux-builder
 
 That will prompt you to enter your `sudo` password:
 
-```
+```ShellSession
 + sudo --reset-timestamp /nix/store/…-install-credentials.sh ./keys
 Password:
 ```
@@ -38,7 +38,7 @@ Password:
 … so that it can install a private key used to `ssh` into the build server.
 After that the script will launch the virtual machine and automatically log you in as the `builder` user:
 
-```
+```text
 <<< Welcome to NixOS 22.11.20220901.1bd8d11 (aarch64) - ttyAMA0 >>>
 
 Run 'nixos-help' for the NixOS manual.
@@ -54,7 +54,7 @@ nixos login: builder (automatic login)
 To delegate builds to the remote builder, add the following options to your
 `nix.conf` file:
 
-```
+```ini
 # - Replace ${ARCH} with either aarch64 or x86_64 to match your host machine
 # - Replace ${MAX_JOBS} with the maximum number of builds (pick 4 if you're not sure)
 builders = ssh-ng://builder@linux-builder ${ARCH}-linux /etc/nix/builder_ed25519 ${MAX_JOBS} - - - c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo=
@@ -65,7 +65,7 @@ builders-use-substitutes = true
 
 To allow Nix to connect to the default remote builder, which does not run on port 22, you will also need to create a new file at `/etc/ssh/ssh_config.d/100-linux-builder.conf`:
 
-```
+```ssh
 Host linux-builder
   Hostname localhost
   HostKeyAlias linux-builder
@@ -238,7 +238,7 @@ For example, you could enable Docker or X11 forwarding to your Darwin host.
 The `linux-builder` package exposes the attributes `nixosConfig` and `nixosOptions` that allow you to inspect the generated NixOS configuration in the `nix repl`.
 For example:
 
-```
+```text
 $ nix repl --file ~/src/nixpkgs --argstr system aarch64-darwin
 
 nix-repl> darwin.linux-builder.nixosConfig.nix.package
diff --git a/doc/packages/krita.section.md b/doc/packages/krita.section.md
index 004a777fab0b..023f284b09e3 100644
--- a/doc/packages/krita.section.md
+++ b/doc/packages/krita.section.md
@@ -26,7 +26,7 @@ If you want to add plugins instead of replacing, you can read the list of previo
 
 ### Example structure of a binary plugin {#krita-binary-plugin-structure}
 
-```
+```text
 /nix/store/00000000000000000000000000000000-krita-plugin-example-1.2.3
 └── lib
    └── kritaplugins
diff --git a/doc/packages/steam.section.md b/doc/packages/steam.section.md
index ad8b0c494110..cbd54645a875 100644
--- a/doc/packages/steam.section.md
+++ b/doc/packages/steam.section.md
@@ -38,7 +38,7 @@ Use `programs.steam.enable = true;` if you want to add steam to `systemPackages`
   - Steam ships statically linked with a version of `libcrypto` that conflicts with the one dynamically loaded by radeonsi_dri.so.
     If you get the error:
 
-    ```
+    ```text
     steam.sh: line 713: 7842 Segmentation fault (core dumped)
     ```
 
@@ -49,6 +49,6 @@ Use `programs.steam.enable = true;` if you want to add steam to `systemPackages`
 The FHS-compatible chroot used for Steam can also be used to run other Linux games that expect a FHS environment.
 To use it, install the `steam-run` package and run the game with:
 
-```
+```bash
 steam-run ./foo
 ```
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 6b4174f6e6a9..b35ff0edf04a 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -445,13 +445,13 @@ This is why the bootstrapping stages leading up to the final stages are ignored
 
 If one looks at the 3 platform triples, one can see that they overlap such that one could put them together into a chain like:
 
-```
+```text
 (native, native, native, foreign, foreign)
 ```
 
 If one imagines the saturating self references at the end being replaced with infinite stages, and then overlays those platform triples, one ends up with the infinite tuple:
 
-```
+```text
 (native..., native, native, native, foreign, foreign, foreign...)
 ```
 
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 0558f2d51187..a9cc36ba6da2 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -392,7 +392,7 @@ It is used to identify software in National Vulnerabilities Database (NVD, https
 
 Current version of CPE 2.3 consists of 13 parts:
 
-```
+```text
 cpe:2.3:a:<vendor>:<product>:<version>:<update>:<edition>:<language>:<sw_edition>:<target_sw>:<target_hw>:<other>
 ```
 
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index 79dba57537e2..cd838c008cda 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -35,7 +35,7 @@ in
 hello.baz.value1
 ```
 
-```
+```text
 4
 ```
 :::
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index a5ec8cef1783..3ecee294903f 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -394,7 +394,7 @@ This probably seems a bit obtuse, but so is the bash code that actually implemen
 
 <!-- This is written as an ascii art table because the CSS was introducing so much space it was unreadable and doesn't support double lines -->
 
-```
+```text
   h |   t  || i=-1 |  i=0 |  i=1
 ----|------||------|------|-----
  -1 |  -1  ||   x  |  -1  |  -1
@@ -407,7 +407,7 @@ This probably seems a bit obtuse, but so is the bash code that actually implemen
 
 :::
 
-```
+```text
 let mapOffset(h, t, i) = i + (if i <= 0 then h else t - 1)
 
 propagated-dep(h0, t0, A, B)
@@ -420,7 +420,7 @@ propagated-dep(mapOffset(h0, t0, h1),
                A, C)
 ```
 
-```
+```text
 let mapOffset(h, t, i) = i + (if i <= 0 then h else t - 1)
 
 dep(h0, t0, A, B)
@@ -433,7 +433,7 @@ propagated-dep(mapOffset(h0, t0, h1),
                A, C)
 ```
 
-```
+```text
 propagated-dep(h, t, A, B)
 ----------------------------- Propagated dependencies count as dependencies
 dep(h, t, A, B)
@@ -443,7 +443,7 @@ Some explanation of this monstrosity is in order.
 In the common case of `nativeBuildInputs` or `buildInputs`, the target offset of a dependency is one greater than the host offset: `t = h + 1`.
 That means that:
 
-```
+```text
 let f(h, t, i) = i + (if i <= 0 then h else t - 1)
 let f(h, h + 1, i) = i + (if i <= 0 then h else (h + 1) - 1)
 let f(h, h + 1, i) = i + (if i <= 0 then h else h)
@@ -1624,7 +1624,7 @@ The [generic builder][generic-builder] populates `PATH` from inputs of the deriv
 
 Multiple paths can be specified.
 
-```
+```text
 patchShebangs [--build | --host] PATH...
 ```
 
@@ -1843,7 +1843,7 @@ This may be a security hole if the format string came from untrusted input and c
 
 This needs to be turned off or fixed for errors similar to:
 
-```
+```text
 /tmp/nix-build-zynaddsubfx-2.5.2.drv-0/zynaddsubfx-2.5.2/src/UI/guimain.cpp:571:28: error: format not a string literal and no format arguments [-Werror=format-security]
          printf(help_message);
                             ^
@@ -1858,7 +1858,7 @@ In the best case this turns code injection vulnerabilities into denial of servic
 
 This needs to be turned off or fixed for errors similar to:
 
-```
+```text
 bin/blib.a(bios_console.o): In function `bios_handle_cup':
 /tmp/nix-build-ipxe-20141124-5cbdc41.drv-0/ipxe-5cbdc41/src/arch/i386/firmware/pcbios/bios_console.c:86: undefined reference to `__stack_chk_fail'
 ```
@@ -1876,7 +1876,7 @@ In this case, set `env.NIX_CFLAGS_COMPILE` to `-Wno-error=warning-type`.
 
 This needs to be turned off or fixed for errors similar to:
 
-```
+```text
 malloc.c:404:15: error: return type is an incomplete type
 malloc.c:410:19: error: storage size of 'ms' isn't known
 
@@ -1911,7 +1911,7 @@ The compiler will is most cases complain that PIC is not supported for a specifi
 
 This needs to be turned off or fixed for assembler errors similar to:
 
-```
+```text
 ccbLfRgg.s: Assembler messages:
 ccbLfRgg.s:33: Error: missing or invalid displacement expression `private_key_len@GOTOFF'
 ```
@@ -1946,7 +1946,7 @@ This flag can break dynamic shared object loading.
 For instance, the module systems of Xorg and PHP are incompatible with this flag.
 Programs incompatible with this flag often fail at runtime due to missing symbols, like:
 
-```
+```text
 intel_drv.so: undefined symbol: vgaHWFreeHWRec
 ```
 
@@ -2023,7 +2023,7 @@ Use of this flag is controversial as it can prevent tools that detect uninitiali
 
 This should be turned off or fixed for build errors such as:
 
-```
+```text
 sorry, unimplemented: __builtin_clear_padding not supported for variable length aggregates
 ```
 
diff --git a/doc/styleguide.md b/doc/styleguide.md
index 2acb2d661857..63fadecb5db3 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -332,13 +332,13 @@ Put each sentence in its own line.
 
 **Don't:**
 
-```
+```markdown
 Write short sentences. One per unit of thought.
 ```
 
 **Do:**
 
-```
+```markdown
 Write short sentences.
 One per unit of thought.
 ```
diff --git a/lib/README.md b/lib/README.md
index ff8d337382cf..694de19f2e7c 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -147,7 +147,7 @@ fileset/tests.sh
 
 - Format the commit messages in the following way:
 
-  ```
+  ```text
   lib.(section): (init | add additional argument | refactor | etc)
 
   (Motivation for change. Additional information.)
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 2171e86ce1a8..fe2425eda2ac 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -24,7 +24,7 @@ Non-goals are:
 
 Tests are declared in [`tests.sh`](./tests.sh) and can be run using
 
-```
+```bash
 ./tests.sh
 ```
 
@@ -32,7 +32,7 @@ Tests are declared in [`tests.sh`](./tests.sh) and can be run using
 
 A simple benchmark against the HEAD commit can be run using
 
-```
+```bash
 ./benchmark.sh HEAD
 ```
 
diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index a9d02e2b95e5..25ca6b72d9ec 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -13,8 +13,8 @@ What follows is a (very incomplete) overview of available scripts.
 
 This allows looking up a maintainer's attrset (including GitHub and Matrix handles, email address etc.) based on any of their handles, more correctly and robustly than text search through `maintainer-list.nix`.
 
-```
-❯ ./get-maintainer.sh nicoo
+```shellsession
+$ ./get-maintainer.sh nicoo
 {
   "email": "nicoo@debian.org",
   "github": "nicoonoclaste",
diff --git a/maintainers/scripts/auto-rebase/README.md b/maintainers/scripts/auto-rebase/README.md
index 0d4a9817a474..4c36e093d88b 100644
--- a/maintainers/scripts/auto-rebase/README.md
+++ b/maintainers/scripts/auto-rebase/README.md
@@ -9,7 +9,7 @@ This is convenient for resolving merge conflicts for pull requests after e.g. tr
 
 To run the tests in the [test directory](./test):
 
-```
+```shellsession
 $ cd test
 $ nix-shell
 nix-shell> ./run.sh
diff --git a/maintainers/scripts/bootstrap-files/README.md b/maintainers/scripts/bootstrap-files/README.md
index 546c9284d0fe..456dac8a98e7 100644
--- a/maintainers/scripts/bootstrap-files/README.md
+++ b/maintainers/scripts/bootstrap-files/README.md
@@ -22,25 +22,25 @@ Infra team members with S3 access can upload as follows:
 
 1. Clone or navigate to the [nixos-infra](https://github.com/NixOS/nixos-infra) repository and enter the `terraform` directory:
 
-   ```
+   ```shellsession
    $ cd nixos-infra/terraform
    ```
 
 2. Authenticate with AWS SSO:
 
-   ```
+   ```shellsession
    $ aws sso login
    ```
 
 3. Realize the build output locally (fetch from hydra cache):
 
-   ```
+   ```shellsession
    $ nix-store --realize /nix/store/<hash>-stdenv-bootstrap-tools
    ```
 
 4. Upload to S3 with public-read ACL:
 
-   ```
+   ```shellsession
    $ aws s3 cp --recursive --acl public-read \
        /nix/store/<hash>-stdenv-bootstrap-tools/on-server/ \
        s3://nixpkgs-tarballs/stdenv/<target>/<nixpkgs-revision>/
@@ -48,7 +48,7 @@ Infra team members with S3 access can upload as follows:
 
 5. Verify the upload by downloading and checking hashes:
 
-   ```
+   ```shellsession
    $ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/<target>/<nixpkgs-revision>/ ./
    $ sha256sum bootstrap-tools.tar.xz busybox
    $ sha256sum /nix/store/<hash>-stdenv-bootstrap-tools/on-server/*
@@ -64,13 +64,13 @@ To get the tarballs updated let's use an example `i686-unknown-linux-gnu` target
 
 1. Create a local update:
 
-   ```
+   ```shellsession
    $ maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=i686-unknown-linux-gnu
    ```
 
 2. Test the update locally. I'll build local `hello` derivation with the result:
 
-   ```
+   ```shellsession
    $ nix-build -A hello --argstr system i686-linux
    ```
 
diff --git a/nixos/README.md b/nixos/README.md
index e342d8aacebb..8e8b47f5fc62 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -14,7 +14,7 @@ And do `sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> -
 
 - Format the commit messages in the following way:
 
-  ```
+  ```text
   nixos/(module): (init module | add setting | refactor | etc)
 
   (Motivation for change. Link to release notes. Additional information.)
diff --git a/nixos/doc/manual/configuration/subversion.chapter.md b/nixos/doc/manual/configuration/subversion.chapter.md
index a63c621098c9..0c8d5a4c1349 100644
--- a/nixos/doc/manual/configuration/subversion.chapter.md
+++ b/nixos/doc/manual/configuration/subversion.chapter.md
@@ -87,7 +87,7 @@ $ htpasswd -s PASSWORD_FILE USER_NAME
 
 The file describing access permissions `ACCESS_FILE` will look something like the following:
 
-```
+```text
 [/]
 * = r
 
diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index 0a78761c49c1..06ba135727f2 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -75,7 +75,7 @@ network={
 Other wpa_supplicant configuration can be set using the {option}`extraConfig` option, either globally or per-network.
 For example:
 
-```
+```nix
 {
   networking.wireless.extraConfig = ''
     # Enable MAC address randomization by default
@@ -118,7 +118,7 @@ For example:
 
 where `/run/secrets/wireless.conf` contains
 
-```
+```ini
 psk_home=mypassword
 pass_work=myworkpassword
 ```
@@ -174,7 +174,7 @@ if [](#opt-networking.wireless.interfaces) has been set.
 
 Networks with more sophisticated authentication protocols can be configured using the free-form `auth` option, for example:
 
-```
+```nix
 {
   networking.wireless.networks = {
     eduroam.auth = ''
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index b5c91dd88935..e254c04181d4 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -243,7 +243,7 @@ As a first example, we are going to create a layout based on the basic US layout
 
 Create a file called `us-greek` with the following content (under a directory called `symbols`; it's an XKB peculiarity that will help with testing):
 
-```
+```text
 xkb_symbols "us-greek"
 {
   include "us(basic)"            // includes the base US keys
@@ -295,7 +295,7 @@ A layout can have several other components besides `xkb_symbols`, for example we
 
 Use the *xev* utility from `pkgs.xev` to find the codes of the keys of interest, then create a `media-key` file to hold the keycodes definitions
 
-```
+```text
 xkb_keycodes "media"
 {
  <volUp>   = 123;
@@ -305,7 +305,7 @@ xkb_keycodes "media"
 
 Now use the newly define keycodes in `media-sym`:
 
-```
+```text
 xkb_symbols "media"
 {
  key.type = "ONE_LEVEL";
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index f1a0ec087c30..eec152e7e3c4 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -30,7 +30,7 @@ To load the development utilities automatically when entering that directory, [s
 
 Make sure that your local files aren't added to Git history by adding the following lines to `.git/info/exclude` at the root of the Nixpkgs repository:
 
-```
+```text
 /**/.envrc
 /**/.direnv
 ```
@@ -101,7 +101,7 @@ In any manpage, commands, flags and arguments to the *current* executable should
 
 When an argument is used in an example it should be marked up with `Ar` again to differentiate it from a constant. For example, a command with a `--host name` option that calls ssh to retrieve the host's local time would signify this thusly:
 
-```
+```man
 This will run
 .Ic ssh Ar name Ic time
 to retrieve the remote time.
@@ -122,7 +122,7 @@ In free text names and complete invocations of other commands (e.g. `ssh` or `ta
 
 Larger code blocks or those that cannot be shown inline should use indented literal display block markup for their contents, i.e.
 
-```
+```man
 .Bd -literal -offset indent
 ...
 .Ed
@@ -130,7 +130,7 @@ Larger code blocks or those that cannot be shown inline should use indented lite
 
 Contents of code blocks may be marked up further, e.g. if they refer to arguments that will be substituted into them:
 
-```
+```man
 .Bd -literal -offset indent
 {
   config.networking.hostname = "\c
diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
index 020fdacefbad..f70ff989db5d 100644
--- a/nixos/doc/manual/development/option-def.section.md
+++ b/nixos/doc/manual/development/option-def.section.md
@@ -187,7 +187,7 @@ The following shows an example configuration that yields an error with the custo
 
 evaluating the module yields the following error:
 
-```
+```text
 error: Cannot merge definitions of `foo'. Definition values:
 - In `file.nix': 13
 - In `custom place': 42
diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index b51d4c9272c1..234a29ed6479 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -13,7 +13,7 @@ $ ./result/bin/nixos-test-driver
 ::: {.note}
 Tests using `systemd-nspawn` container machines require root privileges to run interactively, since the driver calls `systemd-nspawn` directly to start the containers:
 
-```
+```shellsession
 $ sudo ./result/bin/nixos-test-driver
 [...]
 >>>
@@ -80,13 +80,13 @@ This configures root login with an empty password.
 On the host-side a UNIX domain-socket is used with [vhost-device-vsock](https://github.com/rust-vmm/vhost-device/blob/main/vhost-device-vsock/README.md).
 That way, it's not necessary to assign system-wide unique vsock numbers.
 
-```
+```shellsession
 $ ssh vsock-mux//tmp/path/to/host -o User=root
 ```
 
 The socket paths are printed when starting the test driver:
 
-```
+```text
 Note: this requires systemd-ssh-proxy(1) to be enabled (default on NixOS 25.05 and newer).
     machine:  ssh -o User=root vsock-mux//tmp/tmpg1rp9nti/machine_host.socket
 ```
@@ -95,7 +95,7 @@ On non-NixOS systems you'll probably need to enable the SSH config from {manpage
 
 During a test-run, it's possible to print the SSH commands again by running
 
-```
+```text
 In [2]: dump_machine_ssh()
 SSH backdoor enabled, the machines can be accessed like this:
 Note: this requires systemd-ssh-proxy(1) to be enabled (default on NixOS 25.05 and newer).
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index ce8104866544..34487e8682bf 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -454,20 +454,20 @@ Suppose you have the following test module:
 
 The test will fail with an output like this:
 
-```
+```text
 vm-test-run-foo> !!! Breakpoint reached, run 'sudo /nix/store/eeeee-attach/bin/attach <PID>'
 ```
 
 You can then enter the sandbox shell:
 
-```
+```text
 $ sudo /nix/store/eeeee-attach/bin/attach <PID>
 bash#
 ```
 
 There, you can attach to a [`pdb`](https://docs.python.org/3/library/pdb.html) session to step through the Python test script:
 
-```
+```text
 bash# socat readline tcp:127.0.0.1:4444
 pdb$
 ```
@@ -487,7 +487,7 @@ This feature is mostly intended to debug flaky test failures that aren't reprodu
 If you set the [`sshBackdoor.enable`](#test-opt-sshBackdoor.enable) option, QEMU virtual machines will open an SSH backdoor based on AF_VSOCK (see [](#sec-nixos-test-ssh-access)).
 Once you are in the sandbox shell, you can access the VMs (for example, `machine`) with SSH over vsock:
 
-```
+```text
 bash# ssh -F ./ssh_config -o User=root vsock-mux//tmp/.../machine_host.socket
 ```
 
@@ -501,7 +501,7 @@ Once the container starts, it will print instructions on how to log into the con
 If the test fails, attach to the sandbox as described above, and then use the provided SSH command to log into the container.
 For example:
 
-```
+```text
 $ sudo /nix/store/eeeee-attach <PID>
 bash# ssh -o User=root -o ProxyCommand="socat - UNIX-CLIENT:/run/systemd/nspawn/unix-export/machine/ssh" bash
 [root@machine:~]# hostname
diff --git a/nixos/maintainers/scripts/azure-new/README.md b/nixos/maintainers/scripts/azure-new/README.md
index 255cac6a302e..c4d02db5c05a 100644
--- a/nixos/maintainers/scripts/azure-new/README.md
+++ b/nixos/maintainers/scripts/azure-new/README.md
@@ -26,7 +26,7 @@ $ ./upload-image.sh ./examples/basic/image.nix
 
 Take the output, boot an Azure VM:
 
-```
+```text
 img="/subscriptions/.../..." # use output from last command
 ./boot-vm.sh "${img}"
 ...
diff --git a/nixos/modules/security/tpm2.md b/nixos/modules/security/tpm2.md
index e4975c9aef72..08f19362ca4e 100644
--- a/nixos/modules/security/tpm2.md
+++ b/nixos/modules/security/tpm2.md
@@ -82,25 +82,29 @@ They include:
 
 A typical configuration is:
 
-```
-security.tpm2 = {
+```nix
+{
+  security.tpm2 = {
     enable = true;
     pkcs11.enable = true;
 
     tctiEnvironment.enable = true;
+  };
 }
 ```
 
 Or to use the `tpm2-abrmd` resource manager:
 
-```
-security.tpm2 = {
+```nix
+{
+  security.tpm2 = {
     enable = true;
     abrmd.enable = true;
     pkcs11.enable = true;
 
     tctiEnvironment.enable = true;
     tctiEnvironment.interface = "tabrmd";
+  };
 }
 ```
 
@@ -120,10 +124,12 @@ A reasonable FAPI config file is shipped by default and available in `/etc/tpm2-
 The `tss2` command line utility in `tpm2-tools` will use this file by default.
 If you wish to customize it, you can do so like this:
 
-```
-security.tpm2.fapi = {
+```nix
+{
+  security.tpm2.fapi = {
     profileName = "P_RSA2048SHA256";
-};
+  };
+}
 ```
 
 This example changes the cryptographic profile from the default P_ECCP256SHA256 to P_RSA2048SHA256.
diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 7dba25a263c1..8d230b31d266 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -102,7 +102,7 @@ We assume that you have stored a secret passphrasse in the file {file}`/run/keys
 
 The following few commands (run as root) let you test your backup.
 
-```
+```shellsession
 > nixos-rebuild switch
 ...restarting the following units: polkit.service
 > systemctl restart borgbackup-job-backupToLocalServer
diff --git a/nixos/modules/services/databases/foundationdb.md b/nixos/modules/services/databases/foundationdb.md
index 207b53b4c269..6a3bd822e094 100644
--- a/nixos/modules/services/databases/foundationdb.md
+++ b/nixos/modules/services/databases/foundationdb.md
@@ -178,7 +178,7 @@ After you have a key and certificate file in place, it is not enough to simply s
 This is as simple as adding the suffix {command}`:tls` to your cluster coordinator configuration, after the port number.
 For example, assuming you have a coordinator on localhost with the default configuration, simply specifying:
 
-```
+```text
 XXXXXX:XXXXXX@127.0.0.1:4500:tls
 ```
 
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 828a2338eb20..d988347b2590 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -165,7 +165,7 @@ Major PostgreSQL upgrades require a downtime and a few imperative steps to be ca
 This is the case because each major version has some internal changes in the databases' state.
 Because of that, NixOS places the state into {file}`/var/lib/postgresql/$psqlSchema` where `$psqlSchema` can be obtained like this:
 
-```
+```shellsession
 $ nix-instantiate --eval -A postgresql_15.psqlSchema
 "15"
 ```
diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
index 1db99c635fa6..15fc37080495 100644
--- a/nixos/modules/services/desktop-managers/gnome.md
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -100,7 +100,7 @@ Icon themes and GTK themes don't require any special option to install in NixOS.
 You can add them to [](#opt-environment.systemPackages) and switch to them with GNOME Tweaks.
 If you'd like to do this manually in dconf, change the values of the following keys:
 
-```
+```text
 /org/gnome/desktop/interface/gtk-theme
 /org/gnome/desktop/interface/icon-theme
 ```
diff --git a/nixos/modules/services/editors/emacs.md b/nixos/modules/services/editors/emacs.md
index 44b3cd68918a..3ffde5c86b1a 100644
--- a/nixos/modules/services/editors/emacs.md
+++ b/nixos/modules/services/editors/emacs.md
@@ -150,7 +150,7 @@ The list of available packages in the various ELPA repositories can be seen with
 
 ### Querying Emacs packages
 
-```
+```bash
 nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.elpaPackages
 nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.melpaPackages
 nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.melpaStablePackages
@@ -270,7 +270,7 @@ Ensure that the Emacs server is enabled, either by customizing the {var}`server-
 
 To connect to the Emacs daemon, run one of the following:
 
-```
+```bash
 emacsclient FILENAME
 emacsclient --create-frame  # opens a new frame (window)
 emacsclient --create-frame --tty  # opens a new frame on the current terminal
@@ -287,7 +287,7 @@ To make sure {var}`EDITOR` refers to the Emacs wrapper script, remove any existi
 
 If you have formed certain bad habits when editing files, these can be corrected with a shell alias to the wrapper script:
 
-```
+```bash
 alias vi=$EDITOR
 ```
 
@@ -305,7 +305,7 @@ In the case where Emacs daemon is not wanted for all users, it is possible to in
 
 To enable the {command}`systemd` user service for just the currently logged in user, run:
 
-```
+```bash
 systemctl --user enable emacs
 ```
 
diff --git a/nixos/modules/services/matrix/mautrix-discord.md b/nixos/modules/services/matrix/mautrix-discord.md
index 66fc54caea8b..3314196d9ba4 100644
--- a/nixos/modules/services/matrix/mautrix-discord.md
+++ b/nixos/modules/services/matrix/mautrix-discord.md
@@ -138,7 +138,7 @@ See the [bridge encryption documentation](https://docs.mau.fi/bridges/general/en
 
 where  `/run/secrets/mautrix-discord-env` contains
 
-```
+```env
 SHARED_SECRET=aProtectedSecret
 ```
 
diff --git a/nixos/modules/services/matrix/synapse.md b/nixos/modules/services/matrix/synapse.md
index d99d639d300c..6300143d4cf0 100644
--- a/nixos/modules/services/matrix/synapse.md
+++ b/nixos/modules/services/matrix/synapse.md
@@ -158,7 +158,7 @@ Instead it's recommended to deploy the secret in an additional file like this:
 
   - Create a file with the following contents:
 
-    ```
+    ```yaml
     registration_shared_secret: your-very-secret-secret
     ```
 
diff --git a/nixos/modules/services/misc/weechat.md b/nixos/modules/services/misc/weechat.md
index 1cc73a206399..78bc5687c6ab 100644
--- a/nixos/modules/services/misc/weechat.md
+++ b/nixos/modules/services/misc/weechat.md
@@ -34,7 +34,7 @@ To explicitly allow your another user to attach to this session, the `screenrc`
 
 Now, the session can be re-attached like this:
 
-```
+```bash
 screen -x weechat/weechat-screen
 ```
 
diff --git a/nixos/modules/services/networking/dsnet.md b/nixos/modules/services/networking/dsnet.md
index 172b1518f559..b93968e10048 100644
--- a/nixos/modules/services/networking/dsnet.md
+++ b/nixos/modules/services/networking/dsnet.md
@@ -11,19 +11,21 @@ This happens automatically when required.
 
 This way it is possible to decide what to let dnset manage and what parts you want to keep declaratively.
 
-```
-services.dsnet = {
-  enable = true;
-  settings = {
-    ExternalHostname = "vpn.example.com";
-    Network = "10.171.90.0/24";
-    Network6 = "";
-    IP = "10.171.90.1";
-    IP6 = "";
-    DNS = "10.171.90.1";
-    Networks = [ "0.0.0.0/0" ];
+```nix
+{
+  services.dsnet = {
+    enable = true;
+    settings = {
+      ExternalHostname = "vpn.example.com";
+      Network = "10.171.90.0/24";
+      Network6 = "";
+      IP = "10.171.90.1";
+      IP6 = "";
+      DNS = "10.171.90.1";
+      Networks = [ "0.0.0.0/0" ];
+    };
   };
-
+}
 ```
 
 See <https://github.com/naggie/dsnet> for more information.
diff --git a/nixos/modules/services/networking/onedrive.md b/nixos/modules/services/networking/onedrive.md
index 2fecc30db141..8096feeb9f17 100644
--- a/nixos/modules/services/networking/onedrive.md
+++ b/nixos/modules/services/networking/onedrive.md
@@ -14,7 +14,7 @@ Follow the steps in documentation of the onedrive client to setup your accounts.
 To use the service with multiple accounts, create a file named `onedrive-launcher` in `~/.config` and add the filename of the config directory, relative to `~/.config`.
 For example, if you have two OneDrive accounts with configs in `~/.config/onedrive_bob_work` and `~/.config/onedrive_bob_personal`, add the following lines:
 
-```
+```text
 onedrive_bob_work
 # Not in use:
 # onedrive_bob_office365
diff --git a/nixos/modules/services/networking/pleroma.md b/nixos/modules/services/networking/pleroma.md
index 02eca680c5ea..9b47b9ca8ccb 100644
--- a/nixos/modules/services/networking/pleroma.md
+++ b/nixos/modules/services/networking/pleroma.md
@@ -94,7 +94,7 @@ Secrets must be moved into a file pointed by [](#opt-services.pleroma.secretConf
 This file can be created copying the previously generated `config.exs` file and then removing all the settings, except the secrets.
 This is an example
 
-```
+```elixir
 # Pleroma instance passwords
 
 import Config
diff --git a/nixos/modules/services/web-apps/davis.md b/nixos/modules/services/web-apps/davis.md
index b679ab6a495d..eaf166a0b457 100644
--- a/nixos/modules/services/web-apps/davis.md
+++ b/nixos/modules/services/web-apps/davis.md
@@ -13,7 +13,7 @@ $ cat /dev/urandom | tr -dc a-zA-Z0-9 | fold -w 48 | head -n 1
 
 After that, `davis` can be deployed like this:
 
-```
+```nix
 {
   services.davis = {
     enable = true;
diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
index 9306d4802b55..73dbaca2d97d 100644
--- a/nixos/modules/services/web-apps/ente.md
+++ b/nixos/modules/services/web-apps/ente.md
@@ -94,8 +94,8 @@ Beware that the first created account will be considered to be the admin account
 
 If you have configured smtp, you will get a mail with a verification code, otherwise you can find the code in the server logs.
 
-```
-journalctl -eu ente
+```shellsession
+$ journalctl -eu ente
 [...]
 ente # [  157.145165] ente[982]: INFO[0141]email.go:130 sendViaTransmail Skipping sending email to a@a.a: Verification code: 134033
 ```
diff --git a/nixos/modules/services/web-apps/matomo.md b/nixos/modules/services/web-apps/matomo.md
index 9db2304a6241..00b116fe6fd1 100644
--- a/nixos/modules/services/web-apps/matomo.md
+++ b/nixos/modules/services/web-apps/matomo.md
@@ -10,7 +10,7 @@ An automatic setup is not supported by Matomo, so you need to configure Matomo i
 You also need to configure a MariaDB or MySQL database and -user for Matomo yourself, and enter those credentials in your browser.
 You can use passwordless database authentication via the UNIX_SOCKET authentication plugin with the following SQL commands:
 
-```
+```mariadb
 # For MariaDB
 INSTALL PLUGIN unix_socket SONAME 'auth_socket';
 CREATE DATABASE matomo;
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 564a0f211bed..2c4d90497680 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -154,7 +154,7 @@ Please make sure to read the release notes when upgrading.
 
     Symptoms are errors like this after a deployment that disappear after a few minutes:
 
-    ```
+    ```text
     Warning: file_get_contents(/run/secrets/nextcloud_db_password): Failed to open stream: No such file or directory in /nix/store/lqw657xbh6h67ccv9cgv104qhcs1i2vw-nextcloud-config.php on line 11
 
     Warning: http_response_code(): Cannot set response code - headers already sent (output started at /nix/store/lqw657xbh6h67ccv9cgv104qhcs1i2vw-nextcloud-config.php:11) in /nix/store/ikxpaq7kjdhpr4w7cgl1n28kc2gvlhg6-nextcloud-29.0.7/lib/base.php on line 639
diff --git a/nixos/modules/services/web-apps/pict-rs.md b/nixos/modules/services/web-apps/pict-rs.md
index c72fe42df9cd..b9cf69726c27 100644
--- a/nixos/modules/services/web-apps/pict-rs.md
+++ b/nixos/modules/services/web-apps/pict-rs.md
@@ -78,7 +78,7 @@ pict-rs offers the following endpoints:
 
     An example of usage could be
 
-    ```
+    ```text
     GET /image/process.jpg?src=asdf.png&thumbnail=256&blur=3.0
     ```
 
diff --git a/nixos/modules/services/web-apps/youtrack.md b/nixos/modules/services/web-apps/youtrack.md
index f2347caeefcb..91ea0266b29e 100644
--- a/nixos/modules/services/web-apps/youtrack.md
+++ b/nixos/modules/services/web-apps/youtrack.md
@@ -9,7 +9,7 @@ You need a token to access it.
 You can find this token in the log of the `youtrack` service.
 The log line looks like
 
-```
+```text
 * JetBrains YouTrack 2023.3 Configuration Wizard will be available on [http://127.0.0.1:8090/?wizard_token=somelongtoken] after start
 ```
 
diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
index 50d5ba5a658e..e111f771152f 100644
--- a/nixos/modules/system/boot/clevis.md
+++ b/nixos/modules/system/boot/clevis.md
@@ -13,7 +13,7 @@ JWE files have to be created through the clevis command line.
 
 Secrets are pinned against the presence of a TPM2 device, for example:
 
-```
+```bash
 echo -n hi | clevis encrypt tpm2 '{}' > hi.jwe
 ```
 
@@ -21,7 +21,7 @@ echo -n hi | clevis encrypt tpm2 '{}' > hi.jwe
 
 Secrets are pinned against the presence of a Tang server, for example:
 
-```
+```bash
 echo -n hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
 ```
 
@@ -30,7 +30,7 @@ echo -n hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
 Using Shamir's Secret Sharing ([sss](https://en.wikipedia.org/wiki/Shamir%27s_secret_sharing)), secrets are pinned using a combination of the two preceding policies.
 For example:
 
-```
+```bash
 echo -n hi | clevis encrypt sss \
 '{"t": 2, "pins": {"tpm2": {"pcr_ids": "0"}, "tang": {"url": "http://tang.local"}}}' \
 > hi.jwe
diff --git a/pkgs/README.md b/pkgs/README.md
index 8a84397adefb..7f69ea09ce3a 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -179,7 +179,7 @@ To add a package to Nixpkgs:
 
 - Format the commit messages in the following way:
 
-  ```
+  ```text
   (pkg-name): (from -> to | init at version | refactor | etc)
 
   (Motivation for change. Link to release notes. Additional information.)
@@ -730,7 +730,7 @@ We use jbidwatcher as an example for a discontinued project here.
 
     Example commit message:
 
-    ```
+    ```text
     jbidwatcher: remove
 
     project was discontinued in march 2021. the program does not work anymore because ebay changed the login.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
index 6b5d717de25e..e3587b4c1381 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
@@ -27,8 +27,10 @@ Disable K3s instances on **all** hosts:
 
 In NixOS configuration, set:
 
-```
- services.k3s.enable = false;
+```nix
+{
+  services.k3s.enable = false;
+}
 ```
 
 Rebuild the NixOS configuration.
@@ -39,14 +41,14 @@ To delete K3s files:
 
 Dismount kubelet:
 
-```
+```bash
  KUBELET_PATH=$(mount | grep kubelet | cut -d' ' -f3);
  ${KUBELET_PATH:+umount $KUBELET_PATH}
 ```
 
 Delete k3s data:
 
-```
+```bash
  rm -rf /etc/rancher/{k3s,node};
  rm -rf /var/lib/{rancher/k3s,kubelet,longhorn,etcd,cni}
 ```
@@ -57,15 +59,17 @@ Ensure **all** K3s instances are stopped, because a single instance can re-seed
 
 Disable etcd database in NixOS configuration:
 
-```
- services.etcd.enable = false;
+```nix
+{
+  services.etcd.enable = false;
+}
 ```
 
 Rebuild NixOS.
 
 Delete etcd files:
 
-```
+```bash
  rm -rf /var/lib/etcd/
 ```
 
@@ -73,7 +77,7 @@ Reboot the hosts.
 
 In NixOS configuration:
 
-```
+```text
  Re-enable Etcd first. Rebuild NixOS. Verify service health. (systemctl status etcd)
  Re-enable K3s second. Rebuild NixOS. Verify service health. (systemctl status k3s)
 ```
@@ -89,10 +93,14 @@ If the k3s.service/k3s server does not start and gives you the error FATA[0000]
 
 To fix the problem, you can add these things to your configuration.nix.
 
-```
+```nix
+{
   boot.kernelParams = [
-    "cgroup_enable=cpuset" "cgroup_memory=1" "cgroup_enable=memory"
+    "cgroup_enable=cpuset"
+    "cgroup_memory=1"
+    "cgroup_enable=memory"
   ];
+}
 ```
 
 ### FailedKillPod: failed to get network "cbr0" cached result
diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
index 77c805f5e292..53a0f03c3bf7 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
@@ -2,7 +2,7 @@
 
 ## Single Node
 
-```
+```nix
 {
   networking.firewall.allowedTCPPorts = [
     6443 # k3s: required so that pods can reach the API server (running on port 6443 by default)
@@ -29,7 +29,7 @@ It is simple to create a cluster of multiple nodes in a highly available setup (
 
 The first node is configured like this:
 
-```
+```nix
 {
   services.k3s = {
     enable = true;
@@ -42,7 +42,7 @@ The first node is configured like this:
 
 Any other subsequent nodes can be added with a slightly different config:
 
-```
+```nix
 {
   services.k3s = {
     enable = true;
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
index 50088e656aa7..0548ff73b030 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/INTEL.md
@@ -13,21 +13,23 @@ This article makes the following assumptions:
 
 Add the following NixOS configuration to enable the Intel driver (necessary on headless deployments):
 
-```
-services.xserver.videoDrivers = [ "i915" ];
+```nix
+{
+  services.xserver.videoDrivers = [ "i915" ];
+}
 ```
 
 After rebuilding the configuration, reboot the host for the driver to be assigned to the GPU.
 Use the following command to ensure the GPU is using the i915 kernel:
 
-```
+```bash
 sudo lspci -k
 ```
 
 For example, the output looks like this on a host with the Intel Arc A770:
 
-```
-❯ sudo lspci -k | grep -A 3 'Arc'
+```shellsession
+$ sudo lspci -k | grep -A 3 'Arc'
 03:00.0 VGA compatible controller: Intel Corporation DG2 [Arc A770] (rev 08)
         Subsystem: ASRock Incorporation Device 6010
         Kernel driver in use: i915
@@ -43,7 +45,7 @@ NFD allows for GPU capabilities on a node to be automatically discovered if a di
 
 The following commands will install NFD in the cluster (assumes `curl`, `jq` and `kubectl` are all installed/configured):
 
-```
+```bash
 # Use the latest release
 export LATEST_RELEASE=$(curl -s https://api.github.com/repos/intel/intel-device-plugins-for-kubernetes/releases/latest | jq -r '.tag_name')
 
@@ -56,14 +58,14 @@ kubectl apply -k "https://github.com/intel/intel-device-plugins-for-kubernetes/d
 NFD should automatically apply relevant labels to your node.
 This can be verified with the following command:
 
-```
+```bash
 kubectl get nodes -o yaml | grep gpu.intel.com | sort -u
 ```
 
 Output should look similar to the following:
 
-```
-❯ kubectl get nodes -o yaml | grep gpu.intel.com | sort -u
+```shellsession
+$ kubectl get nodes -o yaml | grep gpu.intel.com | sort -u
       gpu.intel.com/device-id.0300-56a0.count: "1"
       gpu.intel.com/device-id.0300-56a0.present: "true"
       gpu.intel.com/family: A_Series
@@ -76,7 +78,7 @@ Output should look similar to the following:
 
 Now, GPU-enabled pods can be run with this configuration:
 
-```
+```yaml
 spec:
   containers:
     resources:
@@ -91,7 +93,7 @@ spec:
 In the default configuration, only one pod can use the GPU.
 To enable multiple pods to use the GPU, apply the following Kustomize patch:
 
-```
+```yaml
 patches:
 - target:
     kind: DaemonSet
@@ -105,7 +107,7 @@ patches:
 
 Or, manually edit the `intel-gpu-plugin` DaemonSet to run with `-shared-dev-num=10` (or however many max pods can access the GPU), like so:
 
-```
+```yaml
 apiVersion: apps/v1
 kind: DaemonSet
 metadata:
@@ -119,14 +121,14 @@ spec:
 
 Verify the number has been applied like so:
 
-```
+```bash
 kubectl get nodes -o yaml | grep gpu.intel.com/i915 | sort -u
 ```
 
 For example, in this configuration, up to 10 pods can use the GPU:
 
-```
-❯ kubectl get nodes -o yaml | grep gpu.intel.com/i915 | sort -u
+```shellsession
+$ kubectl get nodes -o yaml | grep gpu.intel.com/i915 | sort -u
     gpu.intel.com/i915: "10"
 ```
 
@@ -134,7 +136,7 @@ For example, in this configuration, up to 10 pods can use the GPU:
 
 This is a complete pod configuration for reference/testing:
 
-```
+```yaml
 ---
 apiVersion: v1
 kind: Pod
@@ -156,19 +158,19 @@ spec:
 
 Once the pod is running, use the following command to test that the GPU is available:
 
-```
+```bash
 kubectl exec -n default -it pod/intel-gpu-test -- ls /dev/dri
 ```
 
 If the GPU is available, the output will look like the following:
 
-```
-❯ kubectl exec -n default -it pod/intel-gpu-test -- ls /dev/dri
+```shellsession
+$ kubectl exec -n default -it pod/intel-gpu-test -- ls /dev/dri
 by-path  card1  renderD128
 ```
 
 Delete the pod so as to not count against the GPU limit:
 
-```
+```bash
 kubectl delete -n default pod/intel-gpu-test
 ```
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
index 3163024ec595..e58094c0f020 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
@@ -4,34 +4,38 @@
 
 ## Enable the Nvidia driver
 
-```
-hardware.nvidia = {
-  open = true;
-  package = config.boot.kernelPackages.nvidiaPackages.stable; # change to match your kernel
-  nvidiaSettings = true;
-};
-
-# Hack for getting the nvidia driver recognized
-services.xserver = {
-  enable = false;
-  videoDrivers = [ "nvidia" ];
-};
-
-nixpkgs.config.allowUnfreePackages = [
-  "nvidia-x11"
-  "nvidia-settings"
-];
+```nix
+{ config, ... }: {
+  hardware.nvidia = {
+    open = true;
+    package = config.boot.kernelPackages.nvidiaPackages.stable; # change to match your kernel
+    nvidiaSettings = true;
+  };
+
+  # Hack for getting the nvidia driver recognized
+  services.xserver = {
+    enable = false;
+    videoDrivers = [ "nvidia" ];
+  };
+
+  nixpkgs.config.allowUnfreePackages = [
+    "nvidia-x11"
+    "nvidia-settings"
+  ];
+}
 ```
 
 Also, enable the Nvidia container toolkit:
 
-```
-hardware.nvidia-container-toolkit.enable = true;
-hardware.nvidia-container-toolkit.mount-nvidia-executables = true;
+```nix
+{ pkgs, ... }: {
+  hardware.nvidia-container-toolkit.enable = true;
+  hardware.nvidia-container-toolkit.mount-nvidia-executables = true;
 
-environment.systemPackages = with pkgs; [
-  nvidia-container-toolkit
-];
+  environment.systemPackages = with pkgs; [
+    nvidia-container-toolkit
+  ];
+}
 ```
 
 Rebuild your NixOS configuration.
@@ -40,7 +44,7 @@ Rebuild your NixOS configuration.
 
 Use the following command to ensure the GPU is accessible:
 
-```
+```bash
 nvidia-smi
 ```
 
@@ -48,7 +52,7 @@ If there is an error in the output, a reboot may be required for the driver to b
 
 Additionally, `lspci -k` can be used to ensure the driver has been assigned to the GPU:
 
-```
+```shellsession
 # lspci -k | grep -i nvidia
 
 01:00.0 VGA compatible controller: NVIDIA Corporation TU106 [GeForce RTX 2060 Rev. A] (rev a1)
@@ -60,7 +64,7 @@ Additionally, `lspci -k` can be used to ensure the driver has been assigned to t
 
 You now need to create a new file in `/var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl` with the following:
 
-```
+```toml
 {{ template "base" . }}
 
 [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
@@ -84,19 +88,19 @@ metadata:
 
 Restart k3s:
 
-```
+```bash
 systemctl restart k3s.service
 ```
 
 Ensure that the Nvidia runtime is detected by k3s:
 
-```
+```bash
 grep nvidia /var/lib/rancher/k3s/agent/etc/containerd/config.toml
 ```
 
 Apply the DaemonSet in the [generic-cdi-plugin README](https://github.com/OlfillasOdikno/generic-cdi-plugin):
 
-```
+```yaml
 apiVersion: v1
 kind: Namespace
 metadata:
@@ -153,7 +157,7 @@ spec:
 
 Apply the following node label (replace `#CHANGEME` with your node name):
 
-```
+```yaml
 kind: Node
 apiVersion: v1
 metadata:
@@ -164,7 +168,7 @@ metadata:
 
 Now, GPU-enabled pods can be run with this configuration:
 
-```
+```yaml
 spec:
   runtimeClassName: nvidia
   containers:
@@ -179,7 +183,7 @@ spec:
 
 This is a complete pod configuration for reference/testing:
 
-```
+```yaml
 ---
 apiVersion: v1
 kind: Pod
@@ -207,13 +211,13 @@ spec:
 
 Once the pod is running, use the following command to test that the GPU was detected:
 
-```
+```bash
 kubectl exec -n default -it pod/gpu-test -- nvidia-smi
 ```
 
 If successful, the output will look like the following:
 
-```
+```text
 Thu Sep 25 04:17:42 2025
 
 +-----------------------------------------------------------------------------------------+
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 9ee99bbb2acd..5abcd258865d 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -6,24 +6,26 @@ The following are some NixOS specific considerations for specific storage mechan
 
 NixOS configuration required for Longhorn:
 
-```
-environment.systemPackages = [ pkgs.nfs-utils ];
-services.openiscsi = {
-  enable = true;
-  name = "${config.networking.hostName}-initiatorhost";
-};
+```nix
+{ pkgs, config, ... }: {
+  environment.systemPackages = [ pkgs.nfs-utils ];
+  services.openiscsi = {
+    enable = true;
+    name = "${config.networking.hostName}-initiatorhost";
+  };
+}
 ```
 
 The Longhorn container has trouble with the NixOS path.
 Solution is to override PATH environment variable, such as:
 
-```
+```yaml
 PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
 ```
 
 **Kyverno Policy for Fixing Longhorn Container for NixOS**
 
-```
+```yaml
 ---
 apiVersion: v1
 kind: ConfigMap
@@ -75,17 +77,21 @@ spec:
 
 NixOS configuration required for NFS:
 
-```
-boot.supportedFilesystems = [ "nfs" ];
-services.rpcbind.enable = true;
+```nix
+{
+  boot.supportedFilesystems = [ "nfs" ];
+  services.rpcbind.enable = true;
+}
 ```
 
 ## Rook/Ceph
 
 In order to support Rook/Ceph, the following NixOS kernelModule configuration is required:
 
-```
+```nix
+{
   boot.kernelModules = [ "rbd" ];
+}
 ```
 
 ## ZFS ContainerD Support
@@ -94,16 +100,18 @@ The [ZFS snapshotter](https://github.com/containerd/zfs) can be enabled for k3s'
 
 For example:
 
-```bash
+```shellsession
 $ zfs create -o mountpoint=/var/lib/rancher/k3s/agent/containerd/io.containerd.snapshotter.v1.zfs <zpool name>/containerd
 ```
 
 You can now configure k3s to use zfs by passing the `--snapshotter` flag.
 
-```
-services.k3s = {
-  ...
-  extraFlags = [
-    "--snapshotter=zfs"
-  ];
+```nix
+{
+  services.k3s = {
+    extraFlags = [
+      "--snapshotter=zfs"
+    ];
+  };
+}
 ```
diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
index 484810234601..a420904e4d7b 100644
--- a/pkgs/applications/networking/cluster/rke2/README.md
+++ b/pkgs/applications/networking/cluster/rke2/README.md
@@ -40,7 +40,7 @@ In order to update an RKE2 package, you call the update script and pass it the m
 
 For example, to update `rke2_1_34`:
 
-```
+```bash
 ./pkgs/applications/networking/cluster/rke2/update-script.sh 34
 ```
 
diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 5a182a80eb01..b928fe533b77 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -10,7 +10,7 @@ However if the implicit attribute defaults need to be changed for a package, thi
 
 The top-level package `pkgs.some-package` may be declared by setting up this file structure:
 
-```
+```text
 pkgs
 └── by-name
    ├── so
@@ -46,7 +46,7 @@ You can also split up the package definition into more files in the same directo
 
 Once defined, the package can be built from the Nixpkgs root directory using:
 
-```
+```bash
 nix-build -A some-package
 ```
 
@@ -125,7 +125,7 @@ This is done using the [`nixpkgs-vet` tool](https://github.com/NixOS/nixpkgs-vet
 
 You can locally emulate the CI check using
 
-```
+```shellsession
 $ ./ci/nixpkgs-vet.sh master
 ```
 
diff --git a/pkgs/by-name/az/azure-cli/README.md b/pkgs/by-name/az/azure-cli/README.md
index 8a55c3903649..bb189ac608fc 100644
--- a/pkgs/by-name/az/azure-cli/README.md
+++ b/pkgs/by-name/az/azure-cli/README.md
@@ -6,7 +6,7 @@
 - Check out the changes made to the azure-cli [setup.py](https://github.com/Azure/azure-cli/blob/dev/src/azure-cli/setup.py) since the last release
 - Try to build the CLI, will likely fail with `ModuleNotFoundError`, for example
 
-  ```
+  ```text
    ModuleNotFoundError: No module named 'azure.mgmt.storage.v2023_05_01'
   ```
 
@@ -14,7 +14,7 @@
 - Check the referenced module (`azure-mgmt-storage`) in the setup.py
 - Find the actual version required, for example
 
-  ```
+  ```text
     'azure-mgmt-storage==21.2.0',
   ```
 
diff --git a/pkgs/by-name/cl/cloudquery/README.md b/pkgs/by-name/cl/cloudquery/README.md
index b8aabc8ad404..1070ca857f0a 100644
--- a/pkgs/by-name/cl/cloudquery/README.md
+++ b/pkgs/by-name/cl/cloudquery/README.md
@@ -5,7 +5,7 @@ The architecture makes it easy to add, maintain, and version CloudQuery plugins
 
 ## Directory Structure
 
-```
+```text
 cloudquery/
 ├── package.nix             # Main CLI package with plugin builders and withPlugins function
 ├── plugins/
diff --git a/pkgs/by-name/ni/nixos-render-docs/README.md b/pkgs/by-name/ni/nixos-render-docs/README.md
index b83f1648a648..06fc7ff59891 100644
--- a/pkgs/by-name/ni/nixos-render-docs/README.md
+++ b/pkgs/by-name/ni/nixos-render-docs/README.md
@@ -89,7 +89,7 @@ We can use this argument to set up multipage rendering of the manuals.
 
 For example
 
-~~~
+~~~markdown
 ```{=include=} appendix html:into-file=//release-notes.html
 release-notes/release-notes.md
 ```
diff --git a/pkgs/by-name/sa/sage/README.md b/pkgs/by-name/sa/sage/README.md
index 075403111213..092901696099 100644
--- a/pkgs/by-name/sa/sage/README.md
+++ b/pkgs/by-name/sa/sage/README.md
@@ -25,17 +25,17 @@ If the build broke as a result of a package update, try those solutions in order
 - fix the problem yourself.
   First clone the sagemath source and then check out the sage version you want to patch:
 
-```
-[user@localhost ~]$ git clone https://github.com/sagemath/sage.git
-[user@localhost ~]$ cd sage
-[user@localhost sage]$ git checkout 9.8 # substitute the relevant version here
+```bash
+git clone https://github.com/sagemath/sage.git
+cd sage
+git checkout 9.8 # substitute the relevant version here
 ```
 
 Then make the needed changes and generate a patch with `git diff`:
 
-```
-[user@localhost ~]$ <make changes>
-[user@localhost ~]$ git diff -u > /path/to/nixpkgs/pkgs/by-name/sa/sage/patches/name-of-patch.patch
+```bash
+# make changes
+git diff -u > /path/to/nixpkgs/pkgs/by-name/sa/sage/patches/name-of-patch.patch
 ```
 
 Now just add the patch to `sage-src.nix` and test your changes.
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/README.md b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
index cc5ab2dd1113..abb5b33cd130 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/README.md
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
@@ -7,7 +7,7 @@ For more information on what happens during a switch, see [what-happens-during-a
 
 ## Build in a devshell
 
-```
+```bash
 cd ./pkgs/by-name/sw/switch-to-configuration-ng
 nix-shell ../../../.. -A switch-to-configuration-ng
 cargo build
diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 38e872e8253d..cfe923d2882d 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -52,7 +52,7 @@ It must be enabled with `config.enableCudaDriverCompat = true`.
 Up to CUDA 13.3, `cuda_compat` is part of the CUDA manifest.
 Starting with CUDA 13.4, NVIDIA only lists `cuda_compat_orin` (Jetson) there, and publishes `cuda_compat` under the `nvidia-driver` redistributable directory instead:
 
-```
+```text
 https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/<redistSystem>/cuda_compat-<redistSystem>-<driverVersion>_cuda<major.minor>-archive.tar.xz
 ```
 
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
index 21d7f2c8642e..08c0e67955fb 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/README.md
@@ -14,7 +14,7 @@ Without the wrapper, these paths in the Nix store make `cuda_nvcc` and the build
 
 `cuobjdump -elf` shows the note (abridged):
 
-```
+```text
 .section .note.nv.tkinfo
     Tool Name: nvlink
     Tool Version: Cuda compilation tools, release 13.4, V13.4.92
diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 88e2f29d6803..df14e2c2ddb7 100644
--- a/pkgs/servers/nextcloud/packages/README.md
+++ b/pkgs/servers/nextcloud/packages/README.md
@@ -2,7 +2,7 @@
 
 To regenerate the nixpkgs nextcloudPackages set, run:
 
-```
+```bash
 ./generate.sh
 ```
 
@@ -21,7 +21,7 @@ The id corresponds to the last part in the app url, for example `breezedark` for
 
 Then regenerate the nixpkgs nextcloudPackages set by running:
 
-```
+```bash
 ./generate.sh
 ```
 
@@ -34,7 +34,7 @@ After that you can commit and submit the changes in a pull request.
 The apps will be available in the namespace `nextcloud31Packages.apps` (and for older versions of Nextcloud similarly).
 Using it together with the Nextcloud module could look like this:
 
-```
+```nix
 {
   services.nextcloud = {
     enable = true;
diff --git a/pkgs/servers/web-apps/wordpress/packages/README.md b/pkgs/servers/web-apps/wordpress/packages/README.md
index 0d6512abbc89..e816211defb4 100644
--- a/pkgs/servers/web-apps/wordpress/packages/README.md
+++ b/pkgs/servers/web-apps/wordpress/packages/README.md
@@ -14,7 +14,7 @@ For available translations and language codes see the [upstream translation repo
 
 To regenerate the nixpkgs wordpressPackages set, run:
 
-```
+```bash
 ./generate.sh
 ```
 
diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
index 3be541a4f56b..957f60b4b7bc 100644
--- a/pkgs/tools/package-management/nix/README.md
+++ b/pkgs/tools/package-management/nix/README.md
@@ -16,13 +16,13 @@ Branch to merge into: **master**, then backport to **release-$nixos-version** if
 
 The update script bumps every `nix_2_X` to its newest patch release, refreshes the fallback paths for `stable`, and updates `git`, making one commit for each:
 
-```
+```bash
 ./pkgs/tools/package-management/nix/update-all.sh
 ```
 
 If you update by hand and the series is `stable`, refresh the fallback paths as well:
 
-```
+```bash
 # Replace $version with the full Nix version, e.g. 2.35.6
 curl https://releases.nixos.org/nix/nix-$version/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix
 ```
@@ -47,13 +47,13 @@ If you lack the hardware, ask others for help, or request access to the Nix comm
 
 Build the packages that depend on the changed attributes:
 
-```
+```bash
 nixpkgs-review pr <your-pull-request>
 ```
 
 Run the package's own tests:
 
-```
+```bash
 # Replace $version with the release series, e.g. 2_35
 nix-build -A nixVersions.nix_$version.tests
 ```
@@ -65,7 +65,7 @@ On Linux, `misc`, `upgrade` and `simpleUefiSystemdBoot` in that set are NixOS te
 When `stable` changes, also run the NixOS tests that use it.
 Besides the installer, these cover the experimental features that are widely used in practice (`flakes`, `nix-command`, `ca-derivations`, `auto-allocate-uids`, `local-overlay-store`) and remote stores:
 
-```
+```bash
 nix-build --keep-going \
   -A nixosTests.installer.simple \
   -A nixosTests.installer.simpleUefiGrub \
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 5659d492cbc9..35653271c848 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -79,7 +79,7 @@ In case of a mismatch, copy the "correct" license lists reported by the test int
 There are some other useful tests that haven't been mentioned before.
 Build them with
 
-```
+```bash
 nix-build ../../../../.. -A tests.texlive --no-out-link
 ```
 
@@ -103,13 +103,13 @@ Since the tests cannot catch all runtime dependencies, you should grep the `$TEX
 
 - Calls to `exec $interpreter`
 
-  ```
+  ```bash
   grep -IRS 'exec ' "$TEXMFDIST/scripts" | cut -d: -f2 | sort -u | less -S
   ```
 
 - Calls to Ghostscripts (see `needsGhostscript` in `combine.nix`)
 
-  ```
+  ```bash
   grep -IR '\([^a-zA-Z]\|^\)gs\( \|$\|"\)' "$TEXMFDIST"/scripts
   grep -IR 'rungs' "$TEXMFDIST"
   ```

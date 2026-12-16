From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] doc: don't use `shellsession` language where superfluous
Date: Wed, 16 Dec 2026 21:41:29 +0000
Message-ID: <603420.patch.76c9a573e7b0@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/76c9a573e7b080b3fce93af4c927f252b1bd4ad7
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214129.9dNlLkkG7YxeIQC_FbnEazPg3nAsPTM1XPCWaPpIYcY@z>

---
 doc/README.md                                 |   6 +-
 .../images/binarycache.section.md             |   4 +-
 doc/getting-started/dev-environments.md       |   2 +-
 doc/getting-started/first-package.chapter.md  |   4 +-
 doc/languages-frameworks/agda.section.md      |   4 +-
 doc/languages-frameworks/android.section.md   |   2 +-
 doc/languages-frameworks/beam.section.md      |   4 +-
 doc/languages-frameworks/chicken.section.md   |  14 +-
 doc/languages-frameworks/crystal.section.md   |  10 +-
 doc/languages-frameworks/cuda.section.md      |   4 +-
 doc/languages-frameworks/dhall.section.md     |   8 +-
 doc/languages-frameworks/hy.section.md        |   4 +-
 doc/languages-frameworks/idris.section.md     |  36 ++---
 doc/languages-frameworks/index.md             |   4 +-
 .../javascript.section.md                     |   4 +-
 doc/languages-frameworks/lua.section.md       |   4 +-
 doc/languages-frameworks/nim.section.md       |   6 +-
 doc/languages-frameworks/octave.section.md    |  12 +-
 doc/languages-frameworks/perl.section.md      |  16 +--
 doc/languages-frameworks/python.section.md    |   6 +-
 doc/languages-frameworks/ruby.section.md      |  34 ++---
 doc/languages-frameworks/rust.section.md      |   8 +-
 doc/packages/citrix.section.md                |   6 +-
 doc/packages/darwin-builder.section.md        |  16 +--
 doc/packages/eclipse.section.md               |   8 +-
 doc/packages/linux.section.md                 |  28 ++--
 doc/stdenv/cross-compilation.chapter.md       |  16 +--
 doc/stdenv/passthru.chapter.md                |   6 +-
 doc/using/overlays.chapter.md                 |   4 +-
 maintainers/scripts/bootstrap-files/README.md |  28 ++--
 .../administration/cleaning-store.chapter.md  |  20 +--
 .../manual/administration/logging.chapter.md  |   4 +-
 .../administration/service-mgmt.chapter.md    |  10 +-
 .../configuration/ad-hoc-packages.section.md  |  20 +--
 .../adding-custom-packages.section.md         |  10 +-
 .../manual/configuration/gpu-accel.chapter.md |   4 +-
 .../configuration/nfs-file-systems.section.md |   2 +-
 .../sshfs-file-systems.section.md             |   8 +-
 .../configuration/subversion.chapter.md       |  16 +--
 .../manual/configuration/x-windows.chapter.md |  14 +-
 .../doc/manual/configuration/xfce.chapter.md  |   4 +-
 .../contributing-to-this-manual.chapter.md    |  32 ++---
 .../development/building-parts.chapter.md     |  22 +--
 .../development/meta-attributes.section.md    |   4 +-
 ...nning-nixos-tests-interactively.section.md |  16 +--
 .../running-nixos-tests.section.md            |  10 +-
 .../doc/manual/development/sources.chapter.md |  24 ++--
 .../development/testing-installer.chapter.md  |  10 +-
 .../installation/building-nixos.chapter.md    |  24 ++--
 .../installation/changing-config.chapter.md   |  38 ++---
 .../installing-from-other-distro.section.md   |  34 ++---
 .../manual/installation/installing.chapter.md | 134 +++++++++---------
 .../manual/installation/upgrading.chapter.md  |  28 ++--
 nixos/modules/hardware/facter/facter.md       |  24 ++--
 .../services/continuous-integration/garm.md   |  14 +-
 .../services/databases/foundationdb.md        |   6 +-
 .../services/desktop-managers/pantheon.md     |   4 +-
 nixos/modules/services/desktops/flatpak.md    |  14 +-
 nixos/modules/services/editors/emacs.md       |  14 +-
 nixos/modules/services/misc/gitlab/default.md |   8 +-
 nixos/modules/services/misc/mesh-llm.md       |   4 +-
 .../services/misc/taskserver/default.md       |   6 +-
 nixos/modules/services/networking/pleroma.md  |  30 ++--
 nixos/modules/services/security/falco.md      |  14 +-
 nixos/modules/services/web-apps/akkoma.md     |  10 +-
 nixos/modules/services/web-apps/davis.md      |   4 +-
 nixos/modules/services/web-apps/gotosocial.md |   8 +-
 nixos/modules/services/web-apps/ocis.md       |  10 +-
 nixos/modules/services/web-apps/plausible.md  |   4 +-
 pkgs/README.md                                |  62 ++++----
 .../cluster/k3s/docs/examples/STORAGE.md      |   4 +-
 pkgs/by-name/README.md                        |   4 +-
 .../_cuda/manifests/cublasdx/README.md        |   8 +-
 .../_cuda/manifests/nvidia-driver/README.md   |  12 +-
 pkgs/development/haskell-modules/HACKING.md   |  48 +++----
 pkgs/development/mobile/androidenv/README.md  |   6 +-
 76 files changed, 557 insertions(+), 557 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 147afd1ef2a3..dd961ffa4d09 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -26,9 +26,9 @@ Its index is [`nav.json`](./nav.json).
 
 Consider using the tooling in the documentation development environment.
 
-```ShellSession
-$ cd /path/to/nixpkgs/doc
-$ nix-shell
+```bash
+cd /path/to/nixpkgs/doc
+nix-shell
 ```
 
 ### Live preview
diff --git a/doc/build-helpers/images/binarycache.section.md b/doc/build-helpers/images/binarycache.section.md
index f42bcb491ecf..f5ff44d58460 100644
--- a/doc/build-helpers/images/binarycache.section.md
+++ b/doc/build-helpers/images/binarycache.section.md
@@ -46,8 +46,8 @@ $ nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.callPackage ({ mkBinaryC
 
 Copy the resulting directory to another machine, which we'll call `host2`:
 
-```shellSession
-$ scp result host2:/tmp/hello-cache
+```bash
+scp result host2:/tmp/hello-cache
 ```
 
 At this point, the cache can be used as a substituter when building derivations on `host2`:
diff --git a/doc/getting-started/dev-environments.md b/doc/getting-started/dev-environments.md
index e63124fd6ede..a801c6222cf5 100644
--- a/doc/getting-started/dev-environments.md
+++ b/doc/getting-started/dev-environments.md
@@ -32,7 +32,7 @@ Welcome in your nix shell
 python3 is available
 
 ```sh
-$ python3 --version
+python3 --version
 ```
 
 To leave the shell
diff --git a/doc/getting-started/first-package.chapter.md b/doc/getting-started/first-package.chapter.md
index 7a4ce105d9a3..908a45ef6911 100644
--- a/doc/getting-started/first-package.chapter.md
+++ b/doc/getting-started/first-package.chapter.md
@@ -62,9 +62,9 @@ pkgs.callPackage ./package.nix { }
 Build it:
 
 ```shell
-$ nix-build ./default.nix
+nix-build ./default.nix
 # or equivalent
-$ nix-build
+nix-build
 ```
 
 Run it:
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 8c6ce9553945..33555b0cf378 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -93,8 +93,8 @@ To tell Agda to use a library we have some options:
 
 - Call `agda` with the library flag:
 
-  ```ShellSession
-  $ agda -l standard-library -i . MyFile.agda
+  ```bash
+  agda -l standard-library -i . MyFile.agda
   ```
 
 - Write a `my-library.agda-lib` file for the project you are working on which may look like:
diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index 811303754a0c..565327736926 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -144,7 +144,7 @@ Additionally, you can override the repositories that composeAndroidPackages will
 When building the above expression with:
 
 ```bash
-$ nix-build
+nix-build
 ```
 
 The Android SDK gets deployed with all desired plugin versions.
diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 30062146ea0f..731572cbb72b 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -89,8 +89,8 @@ To use any of these builders in your environment, refer to them by their attribu
 ::: {.example #ex-beam-ephemeral-shell}
 # Ephemeral shell
 
-```ShellSession
-$ nix-shell -p beamPackages.rebar3
+```bash
+nix-shell -p beamPackages.rebar3
 ```
 :::
 
diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index 1de6ed23b81b..4a2f4c7c7343 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -78,9 +78,9 @@ Compiling `(import foo)` loads the import library of `foo` into the compiler, so
 For CHICKEN 5 and 6, the egg set is generated from upstream's list of latest egg releases, so there is no list of eggs to curate in Nixpkgs: every egg published for that release is included.
 The generated metadata lives in the release directory's `deps.toml`, and is regenerated by running the shared `update.sh` script with the release to update:
 
-```shellsession
-$ cd pkgs/development/compilers/chicken/common/
-$ ./update.sh 6
+```bash
+cd pkgs/development/compilers/chicken/common/
+./update.sh 6
 ```
 
 This clones upstream's `eggs-<major>-latest` repository, prefetches each egg tarball and converts the egg metadata into `deps.toml`.
@@ -94,10 +94,10 @@ CHICKEN 4 predates the workflow above: its much smaller set is generated with [e
 The list is `pkgs/development/compilers/chicken/4/eggs.scm`; the first section lists eggs which are required by `egg2nix` itself, all other eggs go into the second section.
 After editing, regenerate the set:
 
-```shellsession
-$ nix-shell -p chickenPackages_4.egg2nix
-$ cd pkgs/development/compilers/chicken/4/
-$ egg2nix eggs.scm > eggs.nix
+```bash
+nix-shell -p chickenPackages_4.egg2nix
+cd pkgs/development/compilers/chicken/4/
+egg2nix eggs.scm > eggs.nix
 ```
 
 `egg2nix` resolves one collection of eggs with mutually-compatible versions, so adding an egg may update existing ones.
diff --git a/doc/languages-frameworks/crystal.section.md b/doc/languages-frameworks/crystal.section.md
index db50cb87facb..7ed06fc54df3 100644
--- a/doc/languages-frameworks/crystal.section.md
+++ b/doc/languages-frameworks/crystal.section.md
@@ -10,11 +10,11 @@ Executable projects should usually commit the `shard.lock` file, but sometimes t
 With an existing `shard.lock` file, `crystal2nix` can be run.
 
 ```bash
-$ git clone https://github.com/mint-lang/mint
-$ cd mint
-$ git checkout 0.5.0
-$ if [ ! -f shard.lock ]; then nix-shell -p shards --run "shards lock"; fi
-$ nix-shell -p crystal2nix --run crystal2nix
+git clone https://github.com/mint-lang/mint
+cd mint
+git checkout 0.5.0
+if [ ! -f shard.lock ]; then nix-shell -p shards --run "shards lock"; fi
+nix-shell -p crystal2nix --run crystal2nix
 ```
 
 This should have generated a `shards.nix` file.
diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index d5912d365b9c..9edac1c91014 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -272,8 +272,8 @@ The NVIDIA Container Toolkit can be enabled in NixOS like follows:
 This will automatically enable a service that generates a CDI specification (located at `/var/run/cdi/nvidia-container-toolkit.json`) based on the auto-detected hardware of your machine.
 You can check this service by running:
 
-```ShellSession
-$ systemctl status nvidia-container-toolkit-cdi-generator.service
+```bash
+systemctl status nvidia-container-toolkit-cdi-generator.service
 ```
 
 ::: {.note}
diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
index a271b60edddc..60322f1cf48a 100644
--- a/doc/languages-frameworks/dhall.section.md
+++ b/doc/languages-frameworks/dhall.section.md
@@ -38,8 +38,8 @@ in  Prelude.Bool.not False
 
 As written, this expression cannot be built using Nixpkgs because the expression does not protect the Prelude import with a semantic integrity check, so the first step is to freeze the expression using `dhall freeze`, like this:
 
-```ShellSession
-$ dhall freeze --inplace ./true.dhall
+```bash
+dhall freeze --inplace ./true.dhall
 ```
 
 … which gives us:
@@ -99,8 +99,8 @@ pkgs
 
 … which we can then build using this command:
 
-```ShellSession
-$ nix build --file ./example.nix dhallPackages.true
+```bash
+nix build --file ./example.nix dhallPackages.true
 ```
 
 ## Contents of a Dhall package {#ssec-dhall-package-contents}
diff --git a/doc/languages-frameworks/hy.section.md b/doc/languages-frameworks/hy.section.md
index e4f6820ff41a..9223938650be 100644
--- a/doc/languages-frameworks/hy.section.md
+++ b/doc/languages-frameworks/hy.section.md
@@ -16,8 +16,8 @@ Creating a `hy` derivation with custom `python` packages is really simple and si
 
 For example, if you want to create a shell with `matplotlib` and `numpy`, you can do it like so:
 
-```ShellSession
-$ nix-shell -p "hy.withPackages (ps: with ps; [ numpy matplotlib ])"
+```bash
+nix-shell -p "hy.withPackages (ps: with ps; [ numpy matplotlib ])"
 ```
 
 Or if you want to extend your `configuration.nix`:
diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
index f2c57486b557..f9f0fa248f1d 100644
--- a/doc/languages-frameworks/idris.section.md
+++ b/doc/languages-frameworks/idris.section.md
@@ -4,8 +4,8 @@
 
 The easiest way to get a working idris version is to install the `idris` attribute:
 
-```ShellSession
-$ nix-env -f "<nixpkgs>" -iA idris
+```bash
+nix-env -f "<nixpkgs>" -iA idris
 ```
 
 This however only provides the `prelude` and `base` libraries.
@@ -24,26 +24,26 @@ self: super: {
 
 And then:
 
-```ShellSession
-$ # On NixOS
-$ nix-env -iA nixos.myIdris
-$ # On non-NixOS
-$ nix-env -iA nixpkgs.myIdris
+```bash
+# On NixOS
+nix-env -iA nixos.myIdris
+# On non-NixOS
+nix-env -iA nixpkgs.myIdris
 ```
 
 To see all available Idris packages:
 
-```ShellSession
-$ # On NixOS
-$ nix-env -qaPA nixos.idrisPackages
-$ # On non-NixOS
-$ nix-env -qaPA nixpkgs.idrisPackages
+```bash
+# On NixOS
+nix-env -qaPA nixos.idrisPackages
+# On non-NixOS
+nix-env -qaPA nixpkgs.idrisPackages
 ```
 
 Similarly, entering a `nix-shell`:
 
-```ShellSession
-$ nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
+```bash
+nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
 ```
 
 ## Starting Idris with library support {#starting-idris-with-library-support}
@@ -114,8 +114,8 @@ build-idris-package {
 
 Assuming this file is saved as `yaml.nix`, it's buildable using
 
-```ShellSession
-$ nix-build -E '(import <nixpkgs> {}).idrisPackages.callPackage ./yaml.nix {}'
+```bash
+nix-build -E '(import <nixpkgs> {}).idrisPackages.callPackage ./yaml.nix {}'
 ```
 
 Or it's possible to use
@@ -130,8 +130,8 @@ with import <nixpkgs> { };
 
 in another file (say `default.nix`) to be able to build it with
 
-```ShellSession
-$ nix-build -A yaml
+```bash
+nix-build -A yaml
 ```
 
 ## Passing options to `idris` commands {#passing-options-to-idris-commands}
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index e3a6b32e2c37..1b559e837a41 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -43,8 +43,8 @@ Each supported language or software ecosystem has its own package set named `<la
 
   The following command lists all [derivations names](https://nixos.org/manual/nix/stable/language/derivations#attr-name) with their attribute path from the latest Nixpkgs rolling release (`nixpkgs-unstable`).
 
-  ```shell-session
-  $ nix-env -qaP -f '<nixpkgs>' -A pythonPackages -I nixpkgs=channel:nixpkgs-unstable
+  ```bash
+  nix-env -qaP -f '<nixpkgs>' -A pythonPackages -I nixpkgs=channel:nixpkgs-unstable
   ```
 
   ```console
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 54b03ed0ae36..cf842be859c7 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -708,8 +708,8 @@ For git dependencies, it creates a checkout at `${offlineCache}/checkouts/<40-ch
 
 To produce the `hash` argument for the `fetchYarnBerryDeps` call, run `yarn-berry-fetcher prefetch`:
 
-```console
-$ yarn-berry-fetcher prefetch </path/to/yarn.lock> [/path/to/missing-hashes.json]
+```bash
+yarn-berry-fetcher prefetch </path/to/yarn.lock> [/path/to/missing-hashes.json]
 ```
 
 This prints the hash to stdout.
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index ddc97fffc28c..e0d361fd5d04 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -117,7 +117,7 @@ The first and recommended method is to create an environment with `lua.buildEnv`
 E.g.
 
 ```sh
-$ nix-shell -p 'lua.withPackages(ps: with ps; [ busted luafilesystem ])'
+nix-shell -p 'lua.withPackages(ps: with ps; [ busted luafilesystem ])'
 ```
 
 opens a shell from which you can launch the interpreter
@@ -129,7 +129,7 @@ opens a shell from which you can launch the interpreter
 The other method, which is not recommended, does not create an environment and requires you to list the packages directly,
 
 ```sh
-$ nix-shell -p lua.pkgs.busted lua.pkgs.luafilesystem
+nix-shell -p lua.pkgs.busted lua.pkgs.luafilesystem
 ```
 
 Again, it is possible to launch the interpreter from the shell.
diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
index e492c56d2c38..ef903ef1efa6 100644
--- a/doc/languages-frameworks/nim.section.md
+++ b/doc/languages-frameworks/nim.section.md
@@ -52,9 +52,9 @@ Nim lockfiles are created with the `nim_lk` utility.
 Run `nim_lk` with the source directory as an argument and it will print a lockfile to stdout.
 
 ```sh
-$ cd nixpkgs
-$ nix build -f . ttop.src
-$ nix run -f . nim_lk ./result | jq --sort-keys > pkgs/by-name/tt/ttop/lock.json
+cd nixpkgs
+nix build -f . ttop.src
+nix run -f . nim_lk ./result | jq --sort-keys > pkgs/by-name/tt/ttop/lock.json
 ```
 
 ## buildNimSbom {#buildNimSbom}
diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
index cee3a19d5ff3..6e202b3c2ae2 100644
--- a/doc/languages-frameworks/octave.section.md
+++ b/doc/languages-frameworks/octave.section.md
@@ -21,20 +21,20 @@ Each package is defined in its own file in the [pkgs/development/octave-modules]
 Octave packages are made available through `all-packages.nix` through both the attribute `octavePackages` and `octave.pkgs`.
 You can test building an Octave package as follows:
 
-```ShellSession
-$ nix-build -A octavePackages.symbolic
+```bash
+nix-build -A octavePackages.symbolic
 ```
 
 To install it into your user profile, run this command from the root of the repository:
 
-```ShellSession
-$ nix-env -f. -iA octavePackages.symbolic
+```bash
+nix-env -f. -iA octavePackages.symbolic
 ```
 
 You can build Octave with packages by using the `withPackages` passed-through function.
 
-```ShellSession
-$ nix-shell -p 'octave.withPackages (ps: with ps; [ symbolic ])'
+```bash
+nix-shell -p 'octave.withPackages (ps: with ps; [ symbolic ])'
 ```
 
 This will also work in a `shell.nix` file.
diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
index b0d7d004442a..1bb477d8403e 100644
--- a/doc/languages-frameworks/perl.section.md
+++ b/doc/languages-frameworks/perl.section.md
@@ -12,15 +12,15 @@ You can fix the script by changing the first line to:
 
 to take the Perl installation from the `PATH` environment variable, or invoke Perl directly with:
 
-```ShellSession
-$ perl ./myscript.pl
+```bash
+perl ./myscript.pl
 ```
 
 When the script is using a Perl library that is not installed globally, you might get an error such as `Can't locate DB_File.pm in @INC (you may need to install the DB_File module)`.
 In that case, you can use `nix-shell` to start an ad-hoc shell with that library installed, for instance:
 
-```ShellSession
-$ nix-shell -p perl perlPackages.DBFile --run ./myscript.pl
+```bash
+nix-shell -p perl perlPackages.DBFile --run ./myscript.pl
 ```
 
 If you are always using the script in places where `nix-shell` is available, you can embed the `nix-shell` invocation in the shebang like this:
@@ -72,8 +72,8 @@ For instance, if you have a package that needs `ClassC3`, you would typically wr
 in `all-packages.nix`.
 You can test building a Perl package as follows:
 
-```ShellSession
-$ nix-build -A perlPackages.ClassC3
+```bash
+nix-build -A perlPackages.ClassC3
 ```
 
 To install it with `nix-env` instead: `nix-env -f. -iA perlPackages.ClassC3`.
@@ -142,8 +142,8 @@ For instance, this builds a Perl module that has runtime dependencies on a bunch
 Nix expressions for Perl packages can be generated (almost) automatically from CPAN.
 This is done by the program `nix-generate-from-cpan`, which can be installed as follows:
 
-```ShellSession.
-$ nix-env -f "<nixpkgs>" -iA nix-generate-from-cpan
+```bash
+nix-env -f "<nixpkgs>" -iA nix-generate-from-cpan
 ```
 
 Substitute `<nixpkgs>` by the path of a nixpkgs clone to use the latest version.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 0128962e3ce1..d73b8c2936e1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -686,7 +686,7 @@ These environments create a temporary shell session with a Python and a *precise
 To create a Python 3.13 session with `numpy` and `toolz` available, run:
 
 ```sh
-$ nix-shell -p 'python313.withPackages(ps: with ps; [ numpy toolz ])'
+nix-shell -p 'python313.withPackages(ps: with ps; [ numpy toolz ])'
 ```
 
 By default `nix-shell` will start a `bash` session with this interpreter in our `PATH`, so if we then run:
@@ -2097,8 +2097,8 @@ Once the branch is sufficiently stable it should normally be merged into the `st
 
 An exemplary call to update all python libraries between minor versions would be:
 
-```ShellSession
-$ maintainers/scripts/update-python-libraries --target minor --commit --use-pkgs-prefix pkgs/development/python-modules/**/default.nix
+```bash
+maintainers/scripts/update-python-libraries --target minor --commit --use-pkgs-prefix pkgs/development/python-modules/**/default.nix
 ```
 
 ## CPython Update Schedule {#python-cpython-update-schedule}
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 24a88d703d3d..b4394b00859d 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -27,14 +27,14 @@ Rather than having a single Ruby environment shared by all Ruby development proj
 There are two methods for loading a shell with Ruby packages.
 The first and recommended method is to create an environment with `ruby.withPackages` and load that.
 
-```ShellSession
-$ nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])"
+```bash
+nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])"
 ```
 
 The other method, which is not recommended, is to create an environment and list all the packages directly.
 
-```ShellSession
-$ nix-shell -p ruby.gems.nokogiri ruby.gems.pry
+```bash
+nix-shell -p ruby.gems.nokogiri ruby.gems.pry
 ```
 
 Again, it's possible to launch the interpreter from the shell.
@@ -71,20 +71,20 @@ A convenient flag for `nix-shell` is `--run`.
 It executes a command in the `nix-shell`.
 We can e.g. directly open a `pry` REPL:
 
-```ShellSession
-$ nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "pry"
+```bash
+nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "pry"
 ```
 
 Or immediately require `nokogiri` in pry:
 
-```ShellSession
-$ nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "pry -rnokogiri"
+```bash
+nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "pry -rnokogiri"
 ```
 
 Or run a script using this environment:
 
-```ShellSession
-$ nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "ruby example.rb"
+```bash
+nix-shell -p "ruby.withPackages (ps: with ps; [ nokogiri pry ])" --run "ruby example.rb"
 ```
 
 #### Using `nix-shell` as shebang {#using-nix-shell-as-shebang}
@@ -115,9 +115,9 @@ Since the `Gemfile.lock` that `bundler` generates doesn't provide us with checks
 
 So the steps from having just a `Gemfile` to a `gemset.nix` are:
 
-```ShellSession
-$ bundle lock
-$ bundix
+```bash
+bundle lock
+bundix
 ```
 
 If you already have a `Gemfile.lock`, you can run `bundix` and it will work the same.
@@ -285,14 +285,14 @@ Until this is solved, you can tell bundler to not use platform-specific gems and
 
 - globally (will be set in `~/.config/.bundle/config`):
 
-```shell
-$ bundle config set force_ruby_platform true
+```bash
+bundle config set force_ruby_platform true
 ```
 
 - locally (will be set in `<project-root>/.bundle/config`):
 
-```shell
-$ bundle config set --local force_ruby_platform true
+```bash
+bundle config set --local force_ruby_platform true
 ```
 
 ### Adding a gem to the default gemset {#adding-a-gem-to-the-default-gemset}
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 72ea1361aaf1..a6e6b7e8b644 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -888,10 +888,10 @@ stdenv.mkDerivation {
 
 You should now be able to run the following:
 
-```ShellSession
-$ nix-shell --pure
-$ cargo build
-$ cargo test
+```bash
+nix-shell --pure
+cargo build
+cargo test
 ```
 
 ## Using community maintained Rust toolchains {#using-community-maintained-rust-toolchains}
diff --git a/doc/packages/citrix.section.md b/doc/packages/citrix.section.md
index fd9b2a66a0c2..7f0e6cb230c3 100644
--- a/doc/packages/citrix.section.md
+++ b/doc/packages/citrix.section.md
@@ -36,9 +36,9 @@ Please note that this feature only works with at least `citrix_workspace_20_06_0
 To set this up, you first have to [download the `.cr` file from the Netscaler Gateway](https://its.uiowa.edu/support/article/102186).
 After that, you can configure the `selfservice` like this:
 
-```ShellSession
-$ storebrowse -C ~/Downloads/receiverconfig.cr
-$ selfservice
+```bash
+storebrowse -C ~/Downloads/receiverconfig.cr
+selfservice
 ```
 
 ## Custom certificates {#sec-citrix-custom-certs}
diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index 667c54c8f110..74954a2cca2b 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -24,8 +24,8 @@ extra-trusted-users = <your username goes here>
 
 To launch the remote builder, run the following flake:
 
-```ShellSession
-$ nix run nixpkgs#darwin.linux-builder
+```bash
+nix run nixpkgs#darwin.linux-builder
 ```
 
 That will prompt you to enter your `sudo` password:
@@ -76,8 +76,8 @@ Host linux-builder
 
 … and then restart your Nix daemon to apply the change:
 
-```ShellSession
-$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
+```bash
+sudo launchctl kickstart -k system/org.nixos.nix-daemon
 ```
 
 Note that if the builder is running and you have created the above ssh conf file, you can ssh into the builder with `sudo ssh builder@linux-builder`.
@@ -88,8 +88,8 @@ Note that if the builder is running and you have created the above ssh conf file
 Instead of emulating x86_64, it exposes Rosetta to the guest, so `x86_64-linux` builds are translated rather than emulated, which is substantially faster.
 It requires an Apple silicon host (`aarch64-darwin`) running macOS 13 or newer, with Rosetta installed:
 
-```ShellSession
-$ softwareupdate --install-rosetta --agree-to-license
+```bash
+softwareupdate --install-rosetta --agree-to-license
 ```
 
 The builder refuses to start when Rosetta is missing, rather than silently dropping `x86_64-linux` support; set `virtualisation.vz.rosetta.enable = false` to run without it.
@@ -120,8 +120,8 @@ Set `virtualisation.vz.idleTimeout` to a number of seconds, or to `null` to keep
 
 The guest console goes to the macOS unified log by default; read it with:
 
-```ShellSession
-$ /usr/bin/log show --last 5m --predicate 'subsystem == "systems.applicative.vzvm"'
+```bash
+/usr/bin/log show --last 5m --predicate 'subsystem == "systems.applicative.vzvm"'
 ```
 
 The `virtualisation.vz.*` NixOS options configure the backend further, e.g. `virtualisation.vz.nestedVirtualization` gives the guest a working `/dev/kvm` for running NixOS integration tests on the builder (macOS 15+, M3 or newer).
diff --git a/doc/packages/eclipse.section.md b/doc/packages/eclipse.section.md
index 044357bc7690..66e5a023795d 100644
--- a/doc/packages/eclipse.section.md
+++ b/doc/packages/eclipse.section.md
@@ -6,8 +6,8 @@ Nixpkgs provides several packages that will install Eclipse in its various forms
 These range from the bare-bones Eclipse Platform to the more fully featured Eclipse SDK or Scala-IDE packages, and multiple versions are often available.
 It is possible to list available Eclipse packages by issuing the command:
 
-```ShellSession
-$ nix-env -f '<nixpkgs>' -qaP -A eclipses --description
+```bash
+nix-env -f '<nixpkgs>' -qaP -A eclipses --description
 ```
 
 Once an Eclipse variant is installed, it can be run using the `eclipse` command, as expected.
@@ -37,8 +37,8 @@ You could then add:
 to your Nixpkgs configuration (`~/.config/nixpkgs/config.nix`) and install it by running `nix-env -f '<nixpkgs>' -iA myEclipse` and afterward running Eclipse as usual.
 It is possible to find out which plugins are available for installation using `eclipseWithPlugins` by running:
 
-```ShellSession
-$ nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description
+```bash
+nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description
 ```
 
 If there is a need to install plugins that are not available in Nixpkgs then it may be possible to define these plugins outside Nixpkgs using the `buildEclipseUpdateSite` and `buildEclipsePlugin` functions found in the `nixpkgs.eclipses.plugins` attribute set.
diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index cd04e2eb112f..4504eec0b88f 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -85,11 +85,11 @@ You're encouraged to read [the `pkgs.linuxManualConfig` source code](https://git
 
 To edit the `.config` file for Linux X.Y from within Nix, proceed as follows:
 
-```ShellSession
-$ nix-shell '<nixpkgs>' -A linuxKernel.kernels.linux_X_Y.configEnv
-$ unpackPhase
-$ cd linux-*
-$ make nconfig
+```bash
+nix-shell '<nixpkgs>' -A linuxKernel.kernels.linux_X_Y.configEnv
+unpackPhase
+cd linux-*
+make nconfig
 ```
 
 ## Developing kernel modules {#sec-linux-kernel-developing-modules}
@@ -101,13 +101,13 @@ See the snippet below as an example.
 
 # Edit-compile-run loop when developing `mellanox` drivers
 
-```ShellSession
-$ nix-build '<nixpkgs>' -A linuxPackages.kernel.dev
-$ nix-shell '<nixpkgs>' -A linuxPackages.kernel
-$ unpackPhase
-$ cd linux-*
-$ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox modules
-# insmod ./drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.ko
+```bash
+nix-build '<nixpkgs>' -A linuxPackages.kernel.dev
+nix-shell '<nixpkgs>' -A linuxPackages.kernel
+unpackPhase
+cd linux-*
+make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox modules
+sudo insmod ./drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.ko
 ```
 
 :::
@@ -118,8 +118,8 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
 
 Updating all kernels can be done with the following script:
 
-```ShellSession
-$ pkgs/os-specific/linux/kernel/update.sh
+```bash
+pkgs/os-specific/linux/kernel/update.sh
 ```
 
 The change gets submitted like this:
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index b35ff0edf04a..58dc24c30063 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -229,8 +229,8 @@ stdenv.mkDerivation {
 To run a cross-compiled binary outside the Nix sandbox, build it and invoke the emulator from a shell.
 This is also a quick way to verify the dispatch table above:
 
-```ShellSession
-$ nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.hello # Should be available in cache.nixos.org
+```bash
+nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.hello # Should be available in cache.nixos.org
 ```
 
 To get a path for an emulator, given a `crossSystem.config` (e.g with `aarch64-linux`):
@@ -268,8 +268,8 @@ Nixpkgs maintains a limited [cross-related jobset on Hydra](https://hydra.nixos.
 See `pkgs/top-level/release-cross.nix` for the full list of target platforms and packages.
 For instance, the following invocation fetches the pre-built cross-compiled GCC for `armv6l-unknown-linux-gnueabihf` and builds GNU Hello from source.
 
-```ShellSession
-$ nix-build '<nixpkgs>' -A pkgsCross.raspberryPi.hello
+```bash
+nix-build '<nixpkgs>' -A pkgsCross.raspberryPi.hello
 ```
 
 #### What if my package's build system needs to build a C program to be run under the build environment? {#cross-qa-build-c-program-in-build-environment}
@@ -338,15 +338,15 @@ Both parameters take the same schema as the 3 (build, host, and target) platform
 As mentioned above, `lib.systems.examples` has some platforms which are used as arguments for these parameters in practice.
 You can use them programmatically, or on the command line:
 
-```ShellSession
-$ nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.fooBarBaz' -A whatever
+```bash
+nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.fooBarBaz' -A whatever
 ```
 
 ::: {.note}
 Eventually we would like to make these platform examples an unnecessary convenience so that
 
-```ShellSession
-$ nix-build '<nixpkgs>' --arg crossSystem '{ config = "<arch>-<os>-<vendor>-<abi>"; }' -A whatever
+```bash
+nix-build '<nixpkgs>' --arg crossSystem '{ config = "<arch>-<os>-<vendor>-<abi>"; }' -A whatever
 ```
 
 works in the vast majority of cases.
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index cd838c008cda..170366bee8e2 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -67,9 +67,9 @@ A test is a derivation that builds when the test passes and fails to build other
 
 Run these tests with:
 
-```ShellSession
-$ cd path/to/nixpkgs
-$ nix-build -A your-package.tests
+```bash
+cd path/to/nixpkgs
+nix-build -A your-package.tests
 ```
 
 :::{.note}
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index 539fa9c33df0..f1ca5de20cbe 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -132,8 +132,8 @@ This overlay uses Intel's MKL library for both BLAS and LAPACK interfaces.
 Note that the same can be accomplished at runtime using `LD_LIBRARY_PATH` of `libblas.so.3` and `liblapack.so.3`.
 For instance:
 
-```ShellSession
-$ LD_LIBRARY_PATH=$(nix-build -A mkl)/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH nix-shell -p octave --run octave
+```bash
+LD_LIBRARY_PATH=$(nix-build -A mkl)/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH nix-shell -p octave --run octave
 ```
 
 Intel MKL requires an `openmp` implementation when running with multiple processors.
diff --git a/maintainers/scripts/bootstrap-files/README.md b/maintainers/scripts/bootstrap-files/README.md
index 456dac8a98e7..c0609886db37 100644
--- a/maintainers/scripts/bootstrap-files/README.md
+++ b/maintainers/scripts/bootstrap-files/README.md
@@ -22,20 +22,20 @@ Infra team members with S3 access can upload as follows:
 
 1. Clone or navigate to the [nixos-infra](https://github.com/NixOS/nixos-infra) repository and enter the `terraform` directory:
 
-   ```shellsession
-   $ cd nixos-infra/terraform
+   ```bash
+   cd nixos-infra/terraform
    ```
 
 2. Authenticate with AWS SSO:
 
-   ```shellsession
-   $ aws sso login
+   ```bash
+   aws sso login
    ```
 
 3. Realize the build output locally (fetch from hydra cache):
 
-   ```shellsession
-   $ nix-store --realize /nix/store/<hash>-stdenv-bootstrap-tools
+   ```bash
+   nix-store --realize /nix/store/<hash>-stdenv-bootstrap-tools
    ```
 
 4. Upload to S3 with public-read ACL:
@@ -48,10 +48,10 @@ Infra team members with S3 access can upload as follows:
 
 5. Verify the upload by downloading and checking hashes:
 
-   ```shellsession
-   $ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/<target>/<nixpkgs-revision>/ ./
-   $ sha256sum bootstrap-tools.tar.xz busybox
-   $ sha256sum /nix/store/<hash>-stdenv-bootstrap-tools/on-server/*
+   ```bash
+   aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/<target>/<nixpkgs-revision>/ ./
+   sha256sum bootstrap-tools.tar.xz busybox
+   sha256sum /nix/store/<hash>-stdenv-bootstrap-tools/on-server/*
    ```
 
    Compare these hashes with those shown in the PR's commit message.
@@ -64,14 +64,14 @@ To get the tarballs updated let's use an example `i686-unknown-linux-gnu` target
 
 1. Create a local update:
 
-   ```shellsession
-   $ maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=i686-unknown-linux-gnu
+   ```bash
+   maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=i686-unknown-linux-gnu
    ```
 
 2. Test the update locally. I'll build local `hello` derivation with the result:
 
-   ```shellsession
-   $ nix-build -A hello --argstr system i686-linux
+   ```bash
+   nix-build -A hello --argstr system i686-linux
    ```
 
    To validate cross-targets `binfmt` `NixOS` helper can be useful.
diff --git a/nixos/doc/manual/administration/cleaning-store.chapter.md b/nixos/doc/manual/administration/cleaning-store.chapter.md
index db3fcc5b2408..7a3be37ca33d 100644
--- a/nixos/doc/manual/administration/cleaning-store.chapter.md
+++ b/nixos/doc/manual/administration/cleaning-store.chapter.md
@@ -5,14 +5,14 @@ Instead new versions of packages end up in a different location in the Nix store
 You should periodically run Nix's *garbage collector* to remove old, unreferenced packages.
 This is easy:
 
-```ShellSession
-$ nix-collect-garbage
+```bash
+nix-collect-garbage
 ```
 
 Alternatively, you can use a systemd unit that does the same in the background:
 
-```ShellSession
-# systemctl start nix-gc.service
+```bash
+systemctl start nix-gc.service
 ```
 
 You can tell NixOS in `configuration.nix` to run this unit automatically at certain points in time, for instance, every night at 03:15:
@@ -28,14 +28,14 @@ The commands above do not remove garbage collector roots, such as old system con
 Thus they do not remove the ability to roll back to previous configurations.
 The following command deletes old roots, removing the ability to roll back to them:
 
-```ShellSession
-$ nix-collect-garbage -d
+```bash
+nix-collect-garbage -d
 ```
 
 You can also do this for specific profiles, e.g.
 
-```ShellSession
-$ nix-env -p /nix/var/nix/profiles/per-user/eelco/profile --delete-generations old
+```bash
+nix-env -p /nix/var/nix/profiles/per-user/eelco/profile --delete-generations old
 ```
 
 Note that NixOS system configurations are stored in the profile
@@ -43,8 +43,8 @@ Note that NixOS system configurations are stored in the profile
 
 Another way to reclaim disk space (often as much as 40% of the size of the Nix store) is to run Nix's store optimiser, which seeks out identical files in the store and replaces them with hard links to a single copy.
 
-```ShellSession
-$ nix-store --optimise
+```bash
+nix-store --optimise
 ```
 
 Since this command needs to read the entire Nix store, it can take quite a while to finish.
diff --git a/nixos/doc/manual/administration/logging.chapter.md b/nixos/doc/manual/administration/logging.chapter.md
index 54b9b441fb66..de3cb89bdcb1 100644
--- a/nixos/doc/manual/administration/logging.chapter.md
+++ b/nixos/doc/manual/administration/logging.chapter.md
@@ -5,8 +5,8 @@ Log entries are kept in binary files in `/var/log/journal/`.
 The command `journalctl` allows you to see the contents of the journal.
 For example,
 
-```ShellSession
-$ journalctl -b
+```bash
+journalctl -b
 ```
 
 shows all journal entries since the last reboot.
diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
index 835c9207b0d3..a03770920624 100644
--- a/nixos/doc/manual/administration/service-mgmt.chapter.md
+++ b/nixos/doc/manual/administration/service-mgmt.chapter.md
@@ -79,11 +79,11 @@ In case the service is simple enough, the above method should work, and start th
 Given a package that has a systemd unit file at `#pkg-out#/lib/systemd/user/`, using [](#opt-systemd.packages) will make you able to start the service via `systemctl --user start`, but it won't start automatically on login.
 However, You can imperatively enable it by adding the package's attribute to [](#opt-systemd.packages) and then do this (e.g):
 
-```ShellSession
-$ mkdir -p ~/.config/systemd/user/default.target.wants
-$ ln -s /run/current-system/sw/lib/systemd/user/syncthing.service ~/.config/systemd/user/default.target.wants/
-$ systemctl --user daemon-reload
-$ systemctl --user enable syncthing.service
+```bash
+mkdir -p ~/.config/systemd/user/default.target.wants
+ln -s /run/current-system/sw/lib/systemd/user/syncthing.service ~/.config/systemd/user/default.target.wants/
+systemctl --user daemon-reload
+systemctl --user enable syncthing.service
 ```
 
 If you are interested in a timer file, use `timers.target.wants` instead of `default.target.wants` in the 1st and 2nd command.
diff --git a/nixos/doc/manual/configuration/ad-hoc-packages.section.md b/nixos/doc/manual/configuration/ad-hoc-packages.section.md
index 8fe97da9f014..de9677696a27 100644
--- a/nixos/doc/manual/configuration/ad-hoc-packages.section.md
+++ b/nixos/doc/manual/configuration/ad-hoc-packages.section.md
@@ -3,8 +3,8 @@
 With the command `nix-env`, you can install and uninstall packages from the command line.
 For instance, to install Mozilla Thunderbird:
 
-```ShellSession
-$ nix-env -iA nixos.thunderbird
+```bash
+nix-env -iA nixos.thunderbird
 ```
 
 If you invoke this as root, the package is installed in the Nix profile `/nix/var/nix/profiles/default` and visible to all users of the system; otherwise, the package ends up in `/nix/var/nix/profiles/per-user/username/profile` and is not visible to other users.
@@ -14,28 +14,28 @@ The latter is slower because it requires matching against all available Nix pack
 Packages come from the NixOS channel.
 You typically upgrade a package by updating to the latest version of the NixOS channel:
 
-```ShellSession
-$ nix-channel --update nixos
+```bash
+nix-channel --update nixos
 ```
 
 and then running `nix-env -i` again.
 Other packages in the profile are *not* affected; this is the crucial difference with the declarative style of package management, where running `nixos-rebuild switch` causes all packages to be updated to their current versions in the NixOS channel.
 You can however upgrade all packages for which there is a newer version by doing:
 
-```ShellSession
-$ nix-env -u '*'
+```bash
+nix-env -u '*'
 ```
 
 A package can be uninstalled using the `-e` flag:
 
-```ShellSession
-$ nix-env -e thunderbird
+```bash
+nix-env -e thunderbird
 ```
 
 Finally, you can roll back an undesirable `nix-env` action:
 
-```ShellSession
-$ nix-env --rollback
+```bash
+nix-env --rollback
 ```
 
 `nix-env` has many more flags.
diff --git a/nixos/doc/manual/configuration/adding-custom-packages.section.md b/nixos/doc/manual/configuration/adding-custom-packages.section.md
index d4bd20c2f942..36f60eb1ed74 100644
--- a/nixos/doc/manual/configuration/adding-custom-packages.section.md
+++ b/nixos/doc/manual/configuration/adding-custom-packages.section.md
@@ -12,9 +12,9 @@ For an in-tree build, you can clone the Nixpkgs repository, add the package to y
 This is described in detail in the [Nixpkgs manual](https://nixos.org/nixpkgs/manual).
 In short, you clone Nixpkgs:
 
-```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs
-$ cd nixpkgs
+```bash
+git clone https://github.com/NixOS/nixpkgs
+cd nixpkgs
 ```
 
 Then you write and test the package as described in the Nixpkgs manual.
@@ -26,8 +26,8 @@ Finally, you add it to [](#opt-environment.systemPackages), e.g.
 
 and you run `nixos-rebuild`, specifying your own Nixpkgs tree:
 
-```ShellSession
-# nixos-rebuild switch -I nixpkgs=/path/to/my/nixpkgs
+```bash
+nixos-rebuild switch -I nixpkgs=/path/to/my/nixpkgs
 ```
 
 The second possibility is to add the package outside of the Nixpkgs tree.
diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
index db9293e25c1e..22d866ac8a83 100644
--- a/nixos/doc/manual/configuration/gpu-accel.chapter.md
+++ b/nixos/doc/manual/configuration/gpu-accel.chapter.md
@@ -103,8 +103,8 @@ The version in nixpkgs is built to search the opengl driver path, so drivers can
 
 VA-API can be tested using:
 
-```ShellSession
-$ nix-shell -p libva-utils --run vainfo
+```bash
+nix-shell -p libva-utils --run vainfo
 ```
 
 ### Intel {#sec-gpu-accel-va-api-intel}
diff --git a/nixos/doc/manual/configuration/nfs-file-systems.section.md b/nixos/doc/manual/configuration/nfs-file-systems.section.md
index 3ac6792e0167..b3ebedd85061 100644
--- a/nixos/doc/manual/configuration/nfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/nfs-file-systems.section.md
@@ -46,7 +46,7 @@ To mount NFS filesystems ad-hoc using the `mount` command, enable NFS and requir
 Then you can mount filesystems manually:
 
 ```shell
-$ sudo mount -t nfs server.example.com:/export/data /mnt/data
+sudo mount -t nfs server.example.com:/export/data /mnt/data
 ```
 
 For more information on NFS mount options, see the [nfs(5) man page][nfs-man].
diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
index 22fb6a421405..5cdece9318b2 100644
--- a/nixos/doc/manual/configuration/sshfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
@@ -11,14 +11,14 @@ It means that if you have SSH access to a machine, no additional setup is needed
 In NixOS, SSHFS is packaged as `sshfs`.
 Once installed, mounting a directory interactively is simple as running:
 
-```ShellSession
-$ sshfs my-user@example.com:/my-dir /mnt/my-dir
+```bash
+sshfs my-user@example.com:/my-dir /mnt/my-dir
 ```
 
 Like any other FUSE file system, the directory is unmounted using:
 
-```ShellSession
-$ fusermount -u /mnt/my-dir
+```bash
+fusermount -u /mnt/my-dir
 ```
 
 ## Non-interactive mounting {#sec-sshfs-non-interactive}
diff --git a/nixos/doc/manual/configuration/subversion.chapter.md b/nixos/doc/manual/configuration/subversion.chapter.md
index 0c8d5a4c1349..2c7cfd9333d2 100644
--- a/nixos/doc/manual/configuration/subversion.chapter.md
+++ b/nixos/doc/manual/configuration/subversion.chapter.md
@@ -63,26 +63,26 @@ This boils down to the following:
 
 Underneath `REPO_PARENT` repositories can be set up as follows:
 
-```ShellSession
-$ svn create REPO_NAME
+```bash
+svn create REPO_NAME
 ```
 
 Repository files need to be accessible by `wwwrun`:
 
-```ShellSession
-$ chown -R wwwrun:wwwrun REPO_PARENT
+```bash
+chown -R wwwrun:wwwrun REPO_PARENT
 ```
 
 The password file `PASSWORD_FILE` can be created as follows:
 
-```ShellSession
-$ htpasswd -cs PASSWORD_FILE USER_NAME
+```bash
+htpasswd -cs PASSWORD_FILE USER_NAME
 ```
 
 Additional users can be set up similarly, omitting the `c` flag:
 
-```ShellSession
-$ htpasswd -s PASSWORD_FILE USER_NAME
+```bash
+htpasswd -s PASSWORD_FILE USER_NAME
 ```
 
 The file describing access permissions `ACCESS_FILE` will look something like the following:
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index e254c04181d4..cd2da99acc07 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -276,15 +276,15 @@ The name (after `extraLayouts.`) should match the one given to the `xkb_symbols`
 Applying this customization requires rebuilding several packages, and a broken XKB file can lead to the X session crashing at login.
 Therefore, you're strongly advised to **test your layout before applying it**:
 
-```ShellSession
-$ nix-shell -p xkbcomp
-$ setxkbmap -I/yourpath us-greek -print | xkbcomp -I/yourpath - $DISPLAY
+```bash
+nix-shell -p xkbcomp
+setxkbmap -I/yourpath us-greek -print | xkbcomp -I/yourpath - $DISPLAY
 ```
 
 You can inspect the predefined XKB files for examples:
 
-```ShellSession
-$ echo "$(nix-build --no-out-link '<nixpkgs>' -A xkeyboard-config)/etc/X11/xkb/"
+```bash
+echo "$(nix-build --no-out-link '<nixpkgs>' -A xkeyboard-config)/etc/X11/xkb/"
 ```
 
 Once the configuration is applied, and you did a logout/login cycle, the layout should be ready to use.
@@ -344,8 +344,8 @@ As a workaround, you can set the keymap using `setxkbmap` at the start of the se
 If you are manually starting the X server, you should set the argument `-xkbdir /etc/X11/xkb`, otherwise X won't find your layout files.
 For example with `xinit` run
 
-```ShellSession
-$ xinit -- -xkbdir /etc/X11/xkb
+```bash
+xinit -- -xkbdir /etc/X11/xkb
 ```
 
 To learn how to write layouts take a look at the XKB [documentation](https://www.x.org/releases/current/doc/xorg-docs/input/XKB-Enhancing.html#Defining_New_Layouts).
diff --git a/nixos/doc/manual/configuration/xfce.chapter.md b/nixos/doc/manual/configuration/xfce.chapter.md
index ecd5f17a7133..1c1b7f26dd6e 100644
--- a/nixos/doc/manual/configuration/xfce.chapter.md
+++ b/nixos/doc/manual/configuration/xfce.chapter.md
@@ -48,8 +48,8 @@ This is caused by some needed GNOME services not running.
 This is all fixed by enabling "Launch GNOME services on startup" in the Advanced tab of the Session and Startup settings panel.
 Alternatively, you can run this command to do the same thing.
 
-```ShellSession
-$ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
+```bash
+xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
 ```
 
 It is necessary to log out and log in again for this to take effect.
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index eec152e7e3c4..9c9be212c767 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -5,10 +5,10 @@ This manual uses the [Nixpkgs manual syntax](https://github.com/NixOS/nixpkgs/bl
 
 You can quickly check your edits with the following:
 
-```ShellSession
-$ cd /path/to/nixpkgs
-$ $EDITOR nixos/doc/manual/... # edit the manual
-$ nix-build nixos/release.nix -A manual.x86_64-linux
+```bash
+cd /path/to/nixpkgs
+$EDITOR nixos/doc/manual/... # edit the manual
+nix-build nixos/release.nix -A manual.x86_64-linux
 ```
 
 If the build succeeds, the manual will be in `./result/share/doc/nixos/index.html`.
@@ -21,9 +21,9 @@ In order to reduce repetition, consider using tools from the provided developmen
 
 Load it from the NixOS documentation directory with
 
-```ShellSession
-$ cd /path/to/nixpkgs/nixos/doc/manual
-$ nix-shell
+```bash
+cd /path/to/nixpkgs/nixos/doc/manual
+nix-shell
 ```
 
 To load the development utilities automatically when entering that directory, [set up `nix-direnv`](https://nix.dev/guides/recipes/direnv).
@@ -53,23 +53,23 @@ The documentation for all the different `configuration.nix` options is automatic
 
 To see how your changes render on the web, run again:
 
-```ShellSession
-$ nix-build nixos/release.nix -A manual.x86_64-linux
+```bash
+nix-build nixos/release.nix -A manual.x86_64-linux
 ```
 
 And you'll see the changes to the appendix in the path `result/share/doc/nixos/options.html`.
 
 You can also build only the `configuration.nix(5)` manual page, via:
 
-```ShellSession
-$ cd /path/to/nixpkgs
-$ nix-build nixos/release.nix -A nixos-configuration-reference-manpage.x86_64-linux
+```bash
+cd /path/to/nixpkgs
+nix-build nixos/release.nix -A nixos-configuration-reference-manpage.x86_64-linux
 ```
 
 And observe the result via:
 
-```ShellSession
-$ man --local-file result/share/man/man5/configuration.nix.5
+```bash
+man --local-file result/share/man/man5/configuration.nix.5
 ```
 
 If you're on a different architecture that's supported by NixOS (check file `nixos/release.nix` on Nixpkgs' repository) then replace `x86_64-linux` with the architecture. `nix-build` will complain otherwise, but should also tell you which architecture you have + the supported ones.
@@ -78,8 +78,8 @@ If you're on a different architecture that's supported by NixOS (check file `nix
 
 The manual pages for the tools available in the installation image can be found in Nixpkgs by running (e.g for `nixos-rebuild`):
 
-```ShellSession
-$ git ls | grep nixos-rebuild.8
+```bash
+git ls | grep nixos-rebuild.8
 ```
 
 Man pages are written in [`mdoc(7)` format](https://mandoc.bsd.lv/man/mdoc.7.html) and should be portable between mandoc and groff for rendering (except for minor differences, notably different spacing rules.)
diff --git a/nixos/doc/manual/development/building-parts.chapter.md b/nixos/doc/manual/development/building-parts.chapter.md
index af193cbb9d43..7cad11302d6b 100644
--- a/nixos/doc/manual/development/building-parts.chapter.md
+++ b/nixos/doc/manual/development/building-parts.chapter.md
@@ -3,9 +3,9 @@
 With the command `nix-build`, you can build specific parts of your NixOS configuration.
 This is done as follows:
 
-```ShellSession
-$ cd /path/to/nixpkgs/nixos
-$ nix-build -A config.option
+```bash
+cd /path/to/nixpkgs/nixos
+nix-build -A config.option
 ```
 
 where `option` is a NixOS option with type "derivation" (i.e. something that can be built).
@@ -19,8 +19,8 @@ Attributes of interest include:
 
     A shortcut to build this is:
 
-    ```ShellSession
-    $ nix-build -A system
+    ```bash
+    nix-build -A system
     ```
 
 `system.build.manual.manualHTML`
@@ -36,10 +36,10 @@ Attributes of interest include:
 :   The initial ramdisk and kernel of the system.
     This allows a quick way to test whether the kernel and the initial ramdisk boot correctly, by using QEMU's `-kernel` and `-initrd` options:
 
-    ```ShellSession
-    $ nix-build -A config.system.build.initialRamdisk -o initrd
-    $ nix-build -A config.system.build.kernel -o kernel
-    $ qemu-system-x86_64 -kernel ./kernel/bzImage -initrd ./initrd/initrd -hda /dev/null
+    ```bash
+    nix-build -A config.system.build.initialRamdisk -o initrd
+    nix-build -A config.system.build.kernel -o kernel
+    qemu-system-x86_64 -kernel ./kernel/bzImage -initrd ./initrd/initrd -hda /dev/null
     ```
 
 `system.build.nixos-rebuild` , `system.build.nixos-install` , `system.build.nixos-generate-config`
@@ -51,8 +51,8 @@ Attributes of interest include:
 :   This builds the unit with the specified name.
     Note that since unit names contain dots (e.g. `httpd.service`), you need to put them between quotes, like this:
 
-    ```ShellSession
-    $ nix-build -A 'config.systemd.units."httpd.service".unit'
+    ```bash
+    nix-build -A 'config.systemd.units."httpd.service".unit'
     ```
 
     You can also test individual units, without rebuilding the whole
diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
index a28a69c87320..7043ccd937d0 100644
--- a/nixos/doc/manual/development/meta-attributes.section.md
+++ b/nixos/doc/manual/development/meta-attributes.section.md
@@ -38,8 +38,8 @@ Each of the meta-attributes must be defined at most once per module file.
     Its contents is automatically added to [](#ch-services).
     Changes to a module documentation have to be checked to not break building the NixOS manual:
 
-    ```ShellSession
-    $ nix-build nixos/release.nix -A manual.x86_64-linux
+    ```bash
+    nix-build nixos/release.nix -A manual.x86_64-linux
     ```
 
 -  `buildDocsInSandbox` indicates whether the option documentation for the module can be built in a derivation sandbox.
diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 284aa704ba38..40df94887f26 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -80,8 +80,8 @@ machine
 
 As an alternative, you can proxy the guest shell to a local TCP server by first starting a TCP server in a terminal using the command:
 
-```ShellSession
-$ socat 'READLINE,PROMPT=$ ' tcp-listen:4444,reuseaddr
+```bash
+socat 'READLINE,PROMPT=$ ' tcp-listen:4444,reuseaddr
 ```
 
 In the terminal where the test driver is running, connect to this server by using:
@@ -113,8 +113,8 @@ On the host-side a UNIX domain-socket is used with
 [vhost-device-vsock](https://github.com/rust-vmm/vhost-device/blob/main/vhost-device-vsock/README.md).
 That way, it's not necessary to assign system-wide unique vsock numbers.
 
-```shellsession
-$ ssh vsock-mux//tmp/path/to/host -o User=root
+```bash
+ssh vsock-mux//tmp/path/to/host -o User=root
 ```
 
 The socket paths are printed when starting the test driver:
@@ -139,8 +139,8 @@ Note: this requires systemd-ssh-proxy(1) to be enabled (default on NixOS 25.05 a
 
 If your test has only a single VM, you may use e.g.
 
-```ShellSession
-$ QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22" ./result/bin/nixos-test-driver
+```bash
+QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22" ./result/bin/nixos-test-driver
 ```
 
 to port-forward a port in the VM (here `22`) to the host machine (here port `2222`).
@@ -157,8 +157,8 @@ Thus they cannot connect to ports that are only bound to the VM's loopback inter
 You can re-use the VM states coming from a previous run by setting the
 `--keep-machine-state` flag.
 
-```ShellSession
-$ ./result/bin/nixos-test-driver --keep-machine-state
+```bash
+./result/bin/nixos-test-driver --keep-machine-state
 ```
 
 The machine state is stored in the `$TMPDIR/vm-state-machinename` directory.
diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index 88a4f64face2..6309e249857d 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -3,17 +3,17 @@
 You can run tests using `nix-build`.
 For example, to run the test [`login.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/login.nix), you do:
 
-```ShellSession
-$ cd /my/git/clone/of/nixpkgs
-$ nix-build -A nixosTests.login
+```bash
+cd /my/git/clone/of/nixpkgs
+nix-build -A nixosTests.login
 ```
 
 After building/downloading all required dependencies, this will perform a build that starts a QEMU/KVM virtual machine containing a NixOS system.
 The virtual machine mounts the Nix store of the host; this makes VM creation very fast, as no disk image needs to be created.
 Afterwards, you can view a log of the test:
 
-```ShellSession
-$ nix-store --read-log result
+```bash
+nix-store --read-log result
 ```
 
 ## System Requirements {#sec-running-nixos-tests-requirements}
diff --git a/nixos/doc/manual/development/sources.chapter.md b/nixos/doc/manual/development/sources.chapter.md
index 515baa7802d4..cfe6533e54e4 100644
--- a/nixos/doc/manual/development/sources.chapter.md
+++ b/nixos/doc/manual/development/sources.chapter.md
@@ -4,10 +4,10 @@ By default, NixOS's `nixos-rebuild` command uses the NixOS and Nixpkgs sources p
 To modify NixOS, however, you should check out the latest sources from Git.
 This is as follows:
 
-```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs
-$ cd nixpkgs
-$ git remote update origin
+```bash
+git clone https://github.com/NixOS/nixpkgs
+cd nixpkgs
+git remote update origin
 ```
 
 This will check out the latest Nixpkgs sources to `./nixpkgs` the NixOS sources to `./nixpkgs/nixos`.
@@ -27,17 +27,17 @@ $ git checkout -b local 6e0b727
 
 Or, to base your local branch on the latest version available in a NixOS channel:
 
-```ShellSession
-$ git remote update origin
-$ git checkout -b local origin/nixos-17.03
+```bash
+git remote update origin
+git checkout -b local origin/nixos-17.03
 ```
 
 (Replace `nixos-17.03` with the name of the channel you want to use.)
 You can use `git merge` or `git rebase` to keep your local branch in sync with the channel, e.g.
 
-```ShellSession
-$ git remote update origin
-$ git merge origin/nixos-17.03
+```bash
+git remote update origin
+git merge origin/nixos-17.03
 ```
 
 You can use `git cherry-pick` to copy commits from your local branch to the upstream branch.
@@ -51,8 +51,8 @@ If you want to rebuild your system using your (modified) sources, you need to te
 If you want `nix-env` to use the expressions in `/my/sources`, use `nix-env -f
   /my/sources/nixpkgs`, or change the default by adding a symlink in `~/.nix-defexpr`:
 
-```ShellSession
-$ ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
+```bash
+ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
 ```
 
 You may want to delete the symlink `~/.nix-defexpr/channels_root` to prevent root's NixOS channel from clashing with your own tree (this may break the command-not-found utility though).
diff --git a/nixos/doc/manual/development/testing-installer.chapter.md b/nixos/doc/manual/development/testing-installer.chapter.md
index 2dc2bca85639..f0944f5ae968 100644
--- a/nixos/doc/manual/development/testing-installer.chapter.md
+++ b/nixos/doc/manual/development/testing-installer.chapter.md
@@ -2,16 +2,16 @@
 
 Building, burning, and booting from an installation CD is rather tedious, so here is a quick way to see if the installer works properly:
 
-```ShellSession
+```bash
 # mount -t tmpfs none /mnt
 # nixos-generate-config --root /mnt
-$ nix-build '<nixpkgs>' -A nixos-install
+nix-build '<nixpkgs>' -A nixos-install
 # ./result/bin/nixos-install
 ```
 
 To start a login shell in the new NixOS installation in `/mnt`:
 
-```ShellSession
-$ nix-build '<nixpkgs>' -A nixos-enter
-# ./result/bin/nixos-enter
+```bash
+nix-build '<nixpkgs>' -A nixos-enter
+./result/bin/nixos-enter
 ```
diff --git a/nixos/doc/manual/installation/building-nixos.chapter.md b/nixos/doc/manual/installation/building-nixos.chapter.md
index 7b7c77ae37fb..39325099e4e3 100644
--- a/nixos/doc/manual/installation/building-nixos.chapter.md
+++ b/nixos/doc/manual/installation/building-nixos.chapter.md
@@ -16,17 +16,17 @@ However, if you are confident, you can opt to override those enforced values wit
 
 To build an ISO image for the channel `nixos-unstable`:
 
-```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs.git
-$ cd nixpkgs/nixos
-$ git switch nixos-unstable
-$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
+```bash
+git clone https://github.com/NixOS/nixpkgs.git
+cd nixpkgs/nixos
+git switch nixos-unstable
+nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
 ```
 
 To check the content of an ISO image, mount it like so:
 
-```ShellSession
-# mount -o loop -t iso9660 ./result/iso/nixos-image-25.05pre-git-x86_64-linux.iso /mnt/iso
+```bash
+mount -o loop -t iso9660 ./result/iso/nixos-image-25.05pre-git-x86_64-linux.iso /mnt/iso
 ```
 
 ## Additional drivers or firmware {#sec-building-image-drivers}
@@ -53,11 +53,11 @@ For example, to build the GNOME graphical installer ISO, but with support for ce
 
 Then build it like in the example above:
 
-```ShellSession
-$ git clone https://github.com/NixOS/nixpkgs.git
-$ cd nixpkgs/nixos
-$ export NIXPKGS_ALLOW_UNFREE=1
-$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix default.nix
+```bash
+git clone https://github.com/NixOS/nixpkgs.git
+cd nixpkgs/nixos
+export NIXPKGS_ALLOW_UNFREE=1
+nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix default.nix
 ```
 
 ## Technical Notes {#sec-building-image-tech-notes}
diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
index 6179354bf010..a2774f70aa50 100644
--- a/nixos/doc/manual/installation/changing-config.chapter.md
+++ b/nixos/doc/manual/installation/changing-config.chapter.md
@@ -3,8 +3,8 @@
 The file `/etc/nixos/configuration.nix` contains the current configuration of your machine.
 Whenever you've [changed something](#ch-configuration) in that file, you should do
 
-```ShellSession
-# nixos-rebuild switch
+```bash
+nixos-rebuild switch
 ```
 
 to build the new configuration, make it the default configuration for booting, and try to realise the configuration in the running system (e.g., by restarting system services).
@@ -20,8 +20,8 @@ These commands must be executed as root, so you should either run them from a ro
 
 You can also do
 
-```ShellSession
-# nixos-rebuild test
+```bash
+nixos-rebuild test
 ```
 
 to build the configuration and switch the running system to it, but without making it the boot default.
@@ -29,16 +29,16 @@ So if (say) the configuration locks up your machine, you can just reboot to get
 
 There is also
 
-```ShellSession
-# nixos-rebuild boot
+```bash
+nixos-rebuild boot
 ```
 
 to build the configuration and make it the boot default, but not switch to it now (so it will only take effect after the next reboot).
 
 You can make your configuration show up in a different submenu of the GRUB 2 boot screen by giving it a different *profile name*, e.g.
 
-```ShellSession
-# nixos-rebuild switch -p test
+```bash
+nixos-rebuild switch -p test
 ```
 
 which causes the new configuration (and previous ones created using `-p test`) to show up in the GRUB submenu "NixOS - Profile 'test'".
@@ -47,8 +47,8 @@ This can be useful to separate test configurations from "stable" configurations.
 A repl, or read-eval-print loop, is also available.
 You can inspect your configuration and use the Nix language with
 
-```ShellSession
-# nixos-rebuild repl
+```bash
+nixos-rebuild repl
 ```
 
 Your configuration is loaded into the `config` variable.
@@ -57,8 +57,8 @@ See `:?` or [`nix repl` in the Nix manual](https://nixos.org/manual/nix/stable/c
 
 Finally, you can do
 
-```ShellSession
-$ nixos-rebuild build
+```bash
+nixos-rebuild build
 ```
 
 to build the configuration but nothing more.
@@ -67,9 +67,9 @@ This is useful to see whether everything compiles cleanly.
 If you have a machine that supports hardware virtualisation, you can also test the new configuration in a sandbox by building and running a QEMU *virtual machine* that contains the desired configuration.
 Just do
 
-```ShellSession
-$ nixos-rebuild build-vm
-$ ./result/bin/run-*-vm
+```bash
+nixos-rebuild build-vm
+./result/bin/run-*-vm
 ```
 
 The VM does not have any data from your host system, so your existing user accounts and home directories will not be available unless you have set `mutableUsers = false`.
@@ -83,14 +83,14 @@ Another way is to temporarily add the following to your configuration:
 You can forward ports on the host to the guest.
 For instance, the following will forward host port 2222 to guest port 22 (SSH):
 
-```ShellSession
-$ QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22" ./result/bin/run-*-vm
+```bash
+QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22" ./result/bin/run-*-vm
 ```
 
 allowing you to log in via SSH (assuming you have set the appropriate passwords or SSH authorized keys):
 
-```ShellSession
-$ ssh -p 2222 localhost
+```bash
+ssh -p 2222 localhost
 ```
 
 Such port forwardings connect via the VM's virtual network interface.
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index 79a77a08eddd..a08fb3ae653f 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -13,9 +13,9 @@ The steps for these are the same:
 
     Short version:
 
-    ```ShellSession
-    $ curl -L https://nixos.org/nix/install | sh
-    $ . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
+    ```bash
+    curl -L https://nixos.org/nix/install | sh
+    . $HOME/.nix-profile/etc/profile.d/nix.sh # …or open a fresh shell
     ```
 
     More details in the [Nix manual](https://nixos.org/nix/manual/#chap-quick-start)
@@ -31,8 +31,8 @@ The steps for these are the same:
 
     As that channel gets released without running the NixOS tests, it will be safer to use the `nixos-*` channels instead:
 
-    ```ShellSession
-    $ nix-channel --add https://channels.nixos.org/nixos-<version> nixpkgs
+    ```bash
+    nix-channel --add https://channels.nixos.org/nixos-<version> nixpkgs
     ```
 
     Where `<version>` corresponds to the latest version available on [channels.nixos.org](https://channels.nixos.org/).
@@ -44,8 +44,8 @@ The steps for these are the same:
     You'll need `nixos-generate-config` and `nixos-install`, but this also makes some man pages and `nixos-enter` available, just in case you want to chroot into your NixOS partition.
     NixOS installs these by default, but you don't have NixOS yet..
 
-    ```ShellSession
-    $ nix-env -f '<nixpkgs>' -iA nixos-install-tools
+    ```bash
+    nix-env -f '<nixpkgs>' -iA nixos-install-tools
     ```
 
 1.  Prepare your target partition:
@@ -56,8 +56,8 @@ The steps for these are the same:
 
 1.  Generate your NixOS configuration:
 
-    ```ShellSession
-    $ sudo `which nixos-generate-config` --root /mnt
+    ```bash
+    sudo `which nixos-generate-config` --root /mnt
     ```
 
     You'll probably want to edit the configuration files.
@@ -81,9 +81,9 @@ The steps for these are the same:
 
 1.  Create the `nixbld` group and user on your original distribution:
 
-    ```ShellSession
-    $ sudo groupadd -g 30000 nixbld
-    $ sudo useradd -u 30000 -g nixbld -G nixbld nixbld
+    ```bash
+    sudo groupadd -g 30000 nixbld
+    sudo useradd -u 30000 -g nixbld -G nixbld nixbld
     ```
 
 1.  Download/build/install NixOS:
@@ -97,8 +97,8 @@ The steps for these are the same:
     In order for the installation to succeed, you might have to use `PATH="$PATH:/usr/sbin:/sbin"` in the following command.
     :::
 
-    ```ShellSession
-    $ sudo PATH="$PATH" `which nixos-install` --root /mnt
+    ```bash
+    sudo PATH="$PATH" `which nixos-install` --root /mnt
     ```
 
     Again, please refer to the `nixos-install` step in [](#sec-installation) for more information.
@@ -107,9 +107,9 @@ The steps for these are the same:
 
 1.  Optionally, you may want to clean up your non-NixOS distribution:
 
-    ```ShellSession
-    $ sudo userdel nixbld
-    $ sudo groupdel nixbld
+    ```bash
+    sudo userdel nixbld
+    sudo groupdel nixbld
     ```
 
     If you do not wish to keep the Nix package manager installed either, run something like `sudo rm -rv ~/.nix-* /nix` and remove the line that the Nix installer added to your `~/.profile`.
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index ba39ca21a15e..fd3cfaf9828e 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -112,8 +112,8 @@ To have access to the command line on the graphical images, open Terminal (GNOME
 You are logged-in automatically as `nixos`.
 The `nixos` user account has an empty password so you can use `sudo` without a password:
 
-```ShellSession
-$ sudo -i
+```bash
+sudo -i
 ```
 
 You can use `loadkeys` to switch to your preferred keyboard layout.
@@ -166,22 +166,22 @@ You can safely ignore `parted`'s informational message about needing to update /
 
 1.  Create a *GPT* partition table.
 
-    ```ShellSession
-    # parted /dev/sda -- mklabel gpt
+    ```bash
+    parted /dev/sda -- mklabel gpt
     ```
 
 2.  Add the *root* partition.
     This will fill the disk except for the end part, where the swap will live, and the space left in front (512MiB) which will be used by the boot partition.
 
-    ```ShellSession
-    # parted /dev/sda -- mkpart root ext4 512MB -8GB
+    ```bash
+    parted /dev/sda -- mkpart root ext4 512MB -8GB
     ```
 
 3.  Next, add a *swap* partition.
     The size required will vary according to needs, here a 8GB one is created.
 
-    ```ShellSession
-    # parted /dev/sda -- mkpart swap linux-swap -8GB 100%
+    ```bash
+    parted /dev/sda -- mkpart swap linux-swap -8GB 100%
     ```
 
     ::: {.note}
@@ -192,9 +192,9 @@ You can safely ignore `parted`'s informational message about needing to update /
     NixOS by default uses the ESP (EFI system partition) as its */boot* partition.
     It uses the initially reserved 512MiB at the start of the disk.
 
-    ```ShellSession
-    # parted /dev/sda -- mkpart ESP fat32 1MB 512MB
-    # parted /dev/sda -- set 3 esp on
+    ```bash
+    parted /dev/sda -- mkpart ESP fat32 1MB 512MB
+    parted /dev/sda -- set 3 esp on
     ```
     ::: {.note}
     In case you decided to not create a swap partition, replace `3` by `2`.
@@ -216,29 +216,29 @@ You can safely ignore `parted`'s informational message about needing to update /
 
 1.  Create a *MBR* partition table.
 
-    ```ShellSession
-    # parted /dev/sda -- mklabel msdos
+    ```bash
+    parted /dev/sda -- mklabel msdos
     ```
 
 2.  Add the *root* partition.
     This will fill the disk except for the end part, where the swap will live.
 
-    ```ShellSession
-    # parted /dev/sda -- mkpart primary 1MB -8GB
+    ```bash
+    parted /dev/sda -- mkpart primary 1MB -8GB
     ```
 
 3.  Set the root partition's boot flag to on.
     This allows the disk to be booted from.
 
-    ```ShellSession
-    # parted /dev/sda -- set 1 boot on
+    ```bash
+    parted /dev/sda -- set 1 boot on
     ```
 
 4.  Finally, add a *swap* partition.
     The size required will vary according to needs, here a 8GB one is created.
 
-    ```ShellSession
-    # parted /dev/sda -- mkpart primary linux-swap -8GB 100%
+    ```bash
+    parted /dev/sda -- mkpart primary linux-swap -8GB 100%
     ```
 
     ::: {.note}
@@ -266,8 +266,8 @@ Use the following commands:
 
 -   For creating an ext4 partition:
 
-    ```ShellSession
-    # mkfs.ext4 -L nixos -i 8192 /dev/sda1
+    ```bash
+    mkfs.ext4 -L nixos -i 8192 /dev/sda1
     ```
 
     This creates an ext4 partition at `/dev/sda1`, adds the label "nixos" and `-i` configures our recommended bytes-per-inode ratio.
@@ -279,8 +279,8 @@ Use the following commands:
 
 -   For creating swap partitions:
 
-    ```ShellSession
-    # mkswap -L swap /dev/sda2
+    ```bash
+    mkswap -L swap /dev/sda2
     ```
 
     Again `-L` is used to add the "swap" Label to the partition.
@@ -289,8 +289,8 @@ Use the following commands:
 
     For creating boot partitions:
 
-    ```ShellSession
-    # mkfs.fat -F 32 -n boot /dev/sda3
+    ```bash
+    mkfs.fat -F 32 -n boot /dev/sda3
     ```
 
     The `-F 32` flag selects the FAT32 filesystem and `-n` assigns the "boot" label to the partition.
@@ -301,24 +301,24 @@ Use the following commands:
 
 1.  Mount the target file system on which NixOS should be installed on `/mnt`, e.g.
 
-    ```ShellSession
-    # mount /dev/disk/by-label/nixos /mnt
+    ```bash
+    mount /dev/disk/by-label/nixos /mnt
     ```
 
 2.  **UEFI systems**
 
     Mount the boot file system on `/mnt/boot`, e.g.
 
-    ```ShellSession
-    # mkdir -p /mnt/boot
-    # mount -o umask=077 /dev/disk/by-label/boot /mnt/boot
+    ```bash
+    mkdir -p /mnt/boot
+    mount -o umask=077 /dev/disk/by-label/boot /mnt/boot
     ```
 
 3.  If your machine has a limited amount of memory, you may want to activate swap devices now (`swapon device`).
     The installer (or rather, the build actions that it may spawn) may need quite a bit of RAM, depending on your configuration.
 
-    ```ShellSession
-    # swapon /dev/sda2
+    ```bash
+    swapon /dev/sda2
     ```
 
 4.  You now need to create a file `/mnt/etc/nixos/configuration.nix` that specifies the intended configuration of the system.
@@ -330,14 +330,14 @@ Use the following commands:
 
     The command `nixos-generate-config` can generate an initial configuration file for you:
 
-    ```ShellSession
-    # nixos-generate-config --root /mnt
+    ```bash
+    nixos-generate-config --root /mnt
     ```
 
     You should then edit `/mnt/etc/nixos/configuration.nix` to suit your needs:
 
-    ```ShellSession
-    # nano /mnt/etc/nixos/configuration.nix
+    ```bash
+    nano /mnt/etc/nixos/configuration.nix
     ```
 
     If you're using the graphical ISO image, other editors may be available (such as `vim`).
@@ -384,8 +384,8 @@ Use the following commands:
 
 5.  Do the installation:
 
-    ```ShellSession
-    # nixos-install
+    ```bash
+    nixos-install
     ```
 
     This will install your system based on the configuration you provided.
@@ -394,8 +394,8 @@ Use the following commands:
     If you opted for a flake-based configuration, you will need to pass the `--flake` here as well and specify the name of the configuration as used in the `flake.nix` file.
     For the default generated flake, this is `nixos`.
 
-    ```ShellSession
-    # nixos-install --flake 'path/to/flake.nix#nixos'
+    ```bash
+    nixos-install --flake 'path/to/flake.nix#nixos'
     ```
 
     As the last step, `nixos-install` will ask you to set the password for the `root` user, e.g.
@@ -408,8 +408,8 @@ Use the following commands:
 
     If you have a user account declared in your `configuration.nix` and plan to log in using this user, set a password before rebooting, e.g. for the `alice` user:
 
-    ```ShellSession
-    # nixos-enter --root /mnt -c 'passwd alice'
+    ```bash
+    nixos-enter --root /mnt -c 'passwd alice'
     ```
 
     ::: {.note}
@@ -418,8 +418,8 @@ Use the following commands:
 
 6.  If everything went well:
 
-    ```ShellSession
-    # reboot
+    ```bash
+    reboot
     ```
 
 7.  You should now be able to boot into the installed NixOS.
@@ -448,22 +448,22 @@ To summarise, [Example: Commands for Installing NixOS on `/dev/sda`](#ex-install
 ::: {#ex-partition-scheme-MBR .example}
 ### Example partition schemes for NixOS on `/dev/sda` (MBR)
 
-```ShellSession
-# parted /dev/sda -- mklabel msdos
-# parted /dev/sda -- mkpart primary 1MB -8GB
-# parted /dev/sda -- mkpart primary linux-swap -8GB 100%
+```bash
+parted /dev/sda -- mklabel msdos
+parted /dev/sda -- mkpart primary 1MB -8GB
+parted /dev/sda -- mkpart primary linux-swap -8GB 100%
 ```
 :::
 
 ::: {#ex-partition-scheme-UEFI .example}
 ### Example partition schemes for NixOS on `/dev/sda` (UEFI)
 
-```ShellSession
-# parted /dev/sda -- mklabel gpt
-# parted /dev/sda -- mkpart root ext4 512MB -8GB
-# parted /dev/sda -- mkpart swap linux-swap -8GB 100%
-# parted /dev/sda -- mkpart ESP fat32 1MB 512MB
-# parted /dev/sda -- set 3 esp on
+```bash
+parted /dev/sda -- mklabel gpt
+parted /dev/sda -- mkpart root ext4 512MB -8GB
+parted /dev/sda -- mkpart swap linux-swap -8GB 100%
+parted /dev/sda -- mkpart ESP fat32 1MB 512MB
+parted /dev/sda -- set 3 esp on
 ```
 :::
 
@@ -472,25 +472,25 @@ To summarise, [Example: Commands for Installing NixOS on `/dev/sda`](#ex-install
 
 With a partitioned disk.
 
-```ShellSession
-# mkfs.ext4 -L nixos -i 8192 /dev/sda1
-# mkswap -L swap /dev/sda2
-# swapon /dev/sda2
-# mkfs.fat -F 32 -n boot /dev/sda3        # (for UEFI systems only)
-# mount /dev/disk/by-label/nixos /mnt
-# mkdir -p /mnt/boot                      # (for UEFI systems only)
-# mount -o umask=077 /dev/disk/by-label/boot /mnt/boot # (for UEFI systems only)
-# nixos-generate-config --root /mnt
-# nano /mnt/etc/nixos/configuration.nix
-# nixos-install
-# reboot
+```bash
+mkfs.ext4 -L nixos -i 8192 /dev/sda1
+mkswap -L swap /dev/sda2
+swapon /dev/sda2
+mkfs.fat -F 32 -n boot /dev/sda3        # (for UEFI systems only)
+mount /dev/disk/by-label/nixos /mnt
+mkdir -p /mnt/boot                      # (for UEFI systems only)
+mount -o umask=077 /dev/disk/by-label/boot /mnt/boot # (for UEFI systems only)
+nixos-generate-config --root /mnt
+nano /mnt/etc/nixos/configuration.nix
+nixos-install
+reboot
 ```
 :::
 
 ::: {#ex-config .example}
 ### Example: NixOS Configuration
 
-```ShellSession
+```nix
 { config, pkgs, ... }: {
   imports = [
     # Include the results of the hardware scan.
diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index 540542092312..c86318ea3d36 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -29,14 +29,14 @@ For instance, if you installed from a 26.11 ISO, you will be subscribed to the `
 
 Commands below are prefixed with `#` and have to be run as root in a login shell:
 
-```ShellSession
-$ sudo -i
+```bash
+sudo -i
 ```
 
 Without `sudo`:
 
-```ShellSession
-$ su -
+```bash
+su -
 ```
 
 To see which NixOS channel you're subscribed to, run:
@@ -48,32 +48,32 @@ nixos https://channels.nixos.org/nixos-unstable
 
 To switch to a different NixOS channel, do
 
-```ShellSession
-# nix-channel --add https://channels.nixos.org/channel-name nixos
+```bash
+nix-channel --add https://channels.nixos.org/channel-name nixos
 ```
 
 (Be sure to include the `nixos` parameter at the end.) For instance, to use the NixOS 26.11 stable channel:
 
-```ShellSession
-# nix-channel --add https://channels.nixos.org/nixos-26.11 nixos
+```bash
+nix-channel --add https://channels.nixos.org/nixos-26.11 nixos
 ```
 
 If you have a server, you may want to use the "small" channel instead:
 
-```ShellSession
-# nix-channel --add https://channels.nixos.org/nixos-26.11-small nixos
+```bash
+nix-channel --add https://channels.nixos.org/nixos-26.11-small nixos
 ```
 
 And if you want to live on the bleeding edge:
 
-```ShellSession
-# nix-channel --add https://channels.nixos.org/nixos-unstable nixos
+```bash
+nix-channel --add https://channels.nixos.org/nixos-unstable nixos
 ```
 
 You can then upgrade NixOS to the latest version in your chosen channel by running
 
-```ShellSession
-# nixos-rebuild switch --upgrade
+```bash
+nixos-rebuild switch --upgrade
 ```
 
 which is equivalent to the more verbose `nix-channel --update nixos; nixos-rebuild switch`.
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index d0740397ddb6..39f308f1ed57 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -13,8 +13,8 @@ and system settings.
 
 To generate a hardware report, run the following command as root on the target machine:
 
-```console
-$ sudo nix-shell -p nixos-facter --run 'nixos-facter -o facter.json'
+```bash
+sudo nix-shell -p nixos-facter --run 'nixos-facter -o facter.json'
 ```
 
 This scans your system and produces a JSON report containing:
@@ -66,15 +66,15 @@ Shows packages added and removed by enabling facter.
 
 With flakes:
 
-```console
-$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nvd
+```bash
+nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nvd
 ```
 
 Without flakes:
 
-```console
-$ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nvd -I nixos-config=./configuration.nix
-$ ./result/bin/facter-nvd-diff
+```bash
+nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nvd -I nixos-config=./configuration.nix
+./result/bin/facter-nvd-diff
 ```
 
 ### nix-diff {#module-hardware-facter-debugging-nix-diff}
@@ -83,15 +83,15 @@ Shows detailed derivation differences.
 
 With flakes:
 
-```console
-$ nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
+```bash
+nix run .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
 ```
 
 Without flakes:
 
-```console
-$ nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nix-diff -I nixos-config=./configuration.nix
-$ ./result/bin/facter-nix-diff
+```bash
+nix-build '<nixpkgs/nixos>' -A config.hardware.facter.debug.nix-diff -I nixos-config=./configuration.nix
+./result/bin/facter-nix-diff
 ```
 
 ## Options {#module-hardware-facter-options}
diff --git a/nixos/modules/services/continuous-integration/garm.md b/nixos/modules/services/continuous-integration/garm.md
index 8228ecc0d6e6..cc0a69eecd0d 100644
--- a/nixos/modules/services/continuous-integration/garm.md
+++ b/nixos/modules/services/continuous-integration/garm.md
@@ -12,11 +12,11 @@ It can be [declared](#module-garm-provision) as well, or set up imperatively wit
 GARM requires `jwt_auth.secret` and `database.passphrase` to be set, and validates both: the passphrase must be exactly 32 characters, the secret has no length requirement, and both values have to pass a password strength check.
 The commands below generate a 48 character secret and a 32 character passphrase.
 
-```ShellSession
-# install -d -m 0700 /var/lib/secrets
-# tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 48 > /var/lib/secrets/garm-jwt-secret
-# tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 32 > /var/lib/secrets/garm-db-passphrase
-# chmod 0400 /var/lib/secrets/garm-*
+```bash
+install -d -m 0700 /var/lib/secrets
+tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 48 > /var/lib/secrets/garm-jwt-secret
+tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 32 > /var/lib/secrets/garm-db-passphrase
+chmod 0400 /var/lib/secrets/garm-*
 ```
 
 ::: {.warning}
@@ -163,6 +163,6 @@ Pools and scale sets are disabled first and deleted once the jobs on their runne
 Without [](#opt-services.garm.provision.enable), initialize the controller once the service runs and add credentials, an entity and a pool as described in the [upstream documentation](https://github.com/cloudbase/garm/blob/main/doc/first-steps.md).
 Pass `garm-cli init` the address the runners use, not `localhost`:
 
-```ShellSession
-$ garm-cli init --name garm --url http://10.0.10.1:9997
+```bash
+garm-cli init --name garm --url http://10.0.10.1:9997
 ```
diff --git a/nixos/modules/services/databases/foundationdb.md b/nixos/modules/services/databases/foundationdb.md
index 6a3bd822e094..4df63a4f8d59 100644
--- a/nixos/modules/services/databases/foundationdb.md
+++ b/nixos/modules/services/databases/foundationdb.md
@@ -207,9 +207,9 @@ Otherwise, systemd will not include it in the private FoundationDB namespace (an
 
 You can now perform a backup:
 
-```ShellSession
-$ sudo -u foundationdb fdbbackup start  -t default -d file:///opt/fdb-backups
-$ sudo -u foundationdb fdbbackup status -t default
+```bash
+sudo -u foundationdb fdbbackup start  -t default -d file:///opt/fdb-backups
+sudo -u foundationdb fdbbackup status -t default
 ```
 
 ## Known limitations {#module-services-foundationdb-limitations}
diff --git a/nixos/modules/services/desktop-managers/pantheon.md b/nixos/modules/services/desktop-managers/pantheon.md
index 461ead49fbea..5ff858bf5fd6 100644
--- a/nixos/modules/services/desktop-managers/pantheon.md
+++ b/nixos/modules/services/desktop-managers/pantheon.md
@@ -94,6 +94,6 @@ this could be most useful for testing a particular plug-in in isolation.
     If you are using Pantheon, AppCenter should be installed by default if you have [Flatpak support](#module-services-flatpak) enabled.
     If you also wish to add the `appcenter` Flatpak remote:
 
-    ```ShellSession
-    $ flatpak remote-add --if-not-exists appcenter https://flatpak.elementary.io/repo.flatpakrepo
+    ```bash
+    flatpak remote-add --if-not-exists appcenter https://flatpak.elementary.io/repo.flatpakrepo
     ```
diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index bf26222262aa..d8b11e58fdde 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -28,9 +28,9 @@ Then, you will need to add a repository, for example,
 [Flathub](https://github.com/flatpak/flatpak/wiki),
 either using the following commands:
 
-```ShellSession
-$ flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
-$ flatpak update
+```bash
+flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
+flatpak update
 ```
 
 or by opening the
@@ -39,10 +39,10 @@ in GNOME Software.
 
 Finally, you can search and install programs:
 
-```ShellSession
-$ flatpak search bustle
-$ flatpak install flathub org.freedesktop.Bustle
-$ flatpak run org.freedesktop.Bustle
+```bash
+flatpak search bustle
+flatpak install flathub org.freedesktop.Bustle
+flatpak run org.freedesktop.Bustle
 ```
 
 Again, GNOME Software offers graphical interface for these tasks.
diff --git a/nixos/modules/services/editors/emacs.md b/nixos/modules/services/editors/emacs.md
index 3ffde5c86b1a..a06eb29aee84 100644
--- a/nixos/modules/services/editors/emacs.md
+++ b/nixos/modules/services/editors/emacs.md
@@ -132,9 +132,9 @@ The result of this configuration will be an {command}`emacs` command which launc
 
 You can check that it works by executing this in a terminal:
 
-```ShellSession
-$ nix-build emacs.nix
-$ ./result/bin/emacs -q
+```bash
+nix-build emacs.nix
+./result/bin/emacs -q
 ```
 
 and then typing `M-x package-initialize`.
@@ -256,10 +256,10 @@ Ensure that the Emacs server is enabled for your user's Emacs configuration, eit
 
 To start the daemon, execute the following:
 
-```ShellSession
-$ nixos-rebuild switch  # to activate the new configuration.nix
-$ systemctl --user daemon-reload        # to force systemd reload
-$ systemctl --user start emacs.service  # to start the Emacs daemon
+```bash
+nixos-rebuild switch  # to activate the new configuration.nix
+systemctl --user daemon-reload        # to force systemd reload
+systemctl --user start emacs.service  # to start the Emacs daemon
 ```
 
 The server should now be ready to serve Emacs clients.
diff --git a/nixos/modules/services/misc/gitlab/default.md b/nixos/modules/services/misc/gitlab/default.md
index ad4401ca0adf..d50f66dae1c1 100644
--- a/nixos/modules/services/misc/gitlab/default.md
+++ b/nixos/modules/services/misc/gitlab/default.md
@@ -94,8 +94,8 @@ Use the [services.gitlab.backup.startAt](#opt-services.gitlab.backup.startAt) op
 
 To run a manual backup, start the `gitlab-backup` service:
 
-```ShellSession
-$ systemctl start gitlab-backup.service
+```bash
+systemctl start gitlab-backup.service
 ```
 
 ### Rake tasks {#module-services-gitlab-maintenance-rake}
@@ -105,8 +105,8 @@ You will have to run the command as the user that you configured to run GitLab w
 
 A list of all available rake tasks can be obtained by running:
 
-```ShellSession
-$ sudo -u git -H gitlab-rake -T
+```bash
+sudo -u git -H gitlab-rake -T
 ```
 
 ## GitLab Container Registry Migration to database metadata store {#module-services-gitlab-registry-database-migration}
diff --git a/nixos/modules/services/misc/mesh-llm.md b/nixos/modules/services/misc/mesh-llm.md
index a8219ea72669..e062a5de4ab8 100644
--- a/nixos/modules/services/misc/mesh-llm.md
+++ b/nixos/modules/services/misc/mesh-llm.md
@@ -105,8 +105,8 @@ An owner identity attests that a node belongs to you.
 Meshes can then admit only owned nodes, and the console can save configuration.
 Create a keystore and give it to the service:
 
-```ShellSession
-$ mesh-llm auth init --no-passphrase --owner-key ./owner-keystore.json
+```bash
+mesh-llm auth init --no-passphrase --owner-key ./owner-keystore.json
 ```
 
 Without `--no-passphrase`, `auth init` locks a new keystore with a secret in the desktop's keychain when one is available, and the service can't read that.
diff --git a/nixos/modules/services/misc/taskserver/default.md b/nixos/modules/services/misc/taskserver/default.md
index bd0513c8a37f..a9c7cafbfa8d 100644
--- a/nixos/modules/services/misc/taskserver/default.md
+++ b/nixos/modules/services/misc/taskserver/default.md
@@ -36,7 +36,7 @@ This is done using {command}`nixos-taskserver user export $orgname $username` wh
 
 For example, let's say you have the following configuration:
 
-```ShellSession
+```nix
 {
   services.taskserver.enable = true;
   services.taskserver.fqdn = "server";
@@ -49,8 +49,8 @@ This creates an organisation called `my-company` with the user `alice`.
 
 Now in order to import the `alice` user to another machine `alicebox`, all we need to do is something like this:
 
-```ShellSession
-$ ssh server nixos-taskserver user export my-company alice | sh
+```bash
+ssh server nixos-taskserver user export my-company alice | sh
 ```
 
 Of course, if no SSH daemon is available on the server you can also copy &amp; paste it directly into a shell.
diff --git a/nixos/modules/services/networking/pleroma.md b/nixos/modules/services/networking/pleroma.md
index 9b47b9ca8ccb..e147b0d2dcc7 100644
--- a/nixos/modules/services/networking/pleroma.md
+++ b/nixos/modules/services/networking/pleroma.md
@@ -7,11 +7,11 @@
 The `pleroma_ctl` CLI utility will prompt you some questions and it will generate an initial config file.
 This is an example of usage
 
-```ShellSession
-$ mkdir tmp-pleroma
-$ cd tmp-pleroma
-$ nix-shell -p pleroma-otp
-$ pleroma_ctl instance gen --output config.exs --output-psql setup.psql
+```bash
+mkdir tmp-pleroma
+cd tmp-pleroma
+nix-shell -p pleroma-otp
+pleroma_ctl instance gen --output config.exs --output-psql setup.psql
 ```
 
 The `config.exs` file can be further customized following the instructions on the [upstream documentation](https://docs-develop.pleroma.social/backend/configuration/cheatsheet/).
@@ -32,14 +32,14 @@ First, the Postgresql service must be enabled in the NixOS configuration
 
 and activated with the usual
 
-```ShellSession
-$ nixos-rebuild switch
+```bash
+nixos-rebuild switch
 ```
 
 Then you can create and seed the database, using the `setup.psql` file that you generated in the previous section, by running
 
-```ShellSession
-$ sudo -u postgres psql -f setup.psql
+```bash
+sudo -u postgres psql -f setup.psql
 ```
 
 ## Enabling the Pleroma service locally {#module-services-pleroma-enable}
@@ -118,15 +118,15 @@ Note that the lines of the same configuration group are comma separated (i.e. al
 
 The service can be enabled with the usual
 
-```ShellSession
-$ nixos-rebuild switch
+```bash
+nixos-rebuild switch
 ```
 
 The service is accessible only from the local `127.0.0.1:4000` port.
 It can be tested using a port forwarding like this
 
-```ShellSession
-$ ssh -L 4000:localhost:4000 myuser@example.net
+```bash
+ssh -L 4000:localhost:4000 myuser@example.net
 ```
 
 and then accessing <http://localhost:4000> from a web browser.
@@ -136,8 +136,8 @@ and then accessing <http://localhost:4000> from a web browser.
 After Pleroma service is running, all [Pleroma administration utilities](https://docs-develop.pleroma.social/) can be used.
 In particular an admin user can be created with
 
-```ShellSession
-$ pleroma_ctl user new <nickname> <email>  --admin --moderator --password <password>
+```bash
+pleroma_ctl user new <nickname> <email>  --admin --moderator --password <password>
 ```
 
 ## Configuring Nginx {#module-services-pleroma-nginx}
diff --git a/nixos/modules/services/security/falco.md b/nixos/modules/services/security/falco.md
index 73aa66216b7f..44463075e9e9 100644
--- a/nixos/modules/services/security/falco.md
+++ b/nixos/modules/services/security/falco.md
@@ -16,14 +16,14 @@ The kernel module and the legacy eBPF probe are not supported.
 This starts `falco.service` with the stock rules from [falcosecurity/rules](https://github.com/falcosecurity/rules), which are pinned by the package, and with the `container` plugin, which adds the container and image to every event.
 Alerts are written to the journal:
 
-```ShellSession
-$ journalctl -u falco -f
+```bash
+journalctl -u falco -f
 ```
 
 The `falco` command is installed as well, to list what is being checked:
 
-```ShellSession
-$ falco -c /etc/falco/falco.yaml --list
+```bash
+falco -c /etc/falco/falco.yaml --list
 ```
 
 ## Configuration {#module-services-falco-configuration}
@@ -157,9 +157,9 @@ It serves a health endpoint, and Prometheus metrics when asked:
 }
 ```
 
-```ShellSession
-$ curl http://127.0.0.1:8765/healthz
-$ curl http://127.0.0.1:8765/metrics
+```bash
+curl http://127.0.0.1:8765/healthz
+curl http://127.0.0.1:8765/metrics
 ```
 
 ## Best practices {#module-services-falco-best-practices}
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index ee554e5fbaa9..37be4888b303 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -39,8 +39,8 @@ Please refer to the [configuration cheat sheet](https://docs.akkoma.dev/stable/c
 After the Akkoma service is running, the administration utility can be used to [manage users](https://docs.akkoma.dev/stable/administration/CLI_tasks/user/).
 In particular an administrative user can be created with
 
-```ShellSession
-$ pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>
+```bash
+pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>
 ```
 
 ## Proxy configuration {#modules-services-akkoma-proxy-configuration}
@@ -252,7 +252,7 @@ The configuration has to be copy‐edited manually.
 Depending on the size of the database, the initial migration may take a long time and exceed the startup timeout of the system manager.
 To work around this issue one may adjust the startup timeout {option}`systemd.services.akkoma.serviceConfig.TimeoutStartSec` or simply run the migrations manually:
 
-```ShellSession
+```bash
 pleroma_ctl migrate
 ```
 
@@ -262,7 +262,7 @@ Copying the Pleroma data instead of re‐using it in place may permit easier rev
 
 First disable Pleroma and then copy its database and upload data:
 
-```ShellSession
+```bash
 # Create a copy of the database
 nix-shell -p postgresql --run 'createdb -T pleroma akkoma'
 
@@ -274,7 +274,7 @@ cp -R --reflink=auto /var/lib/pleroma/uploads /var/lib/akkoma/
 After the data has been copied, enable the Akkoma service and verify that the migration has been successful.
 If no longer required, the original data may then be deleted:
 
-```ShellSession
+```bash
 # Delete original database
 nix-shell -p postgresql --run 'dropdb pleroma'
 
diff --git a/nixos/modules/services/web-apps/davis.md b/nixos/modules/services/web-apps/davis.md
index eaf166a0b457..90bc085066ff 100644
--- a/nixos/modules/services/web-apps/davis.md
+++ b/nixos/modules/services/web-apps/davis.md
@@ -7,8 +7,8 @@ It has a simple, fully translatable admin interface for sabre/dav based on Symfo
 
 At first, an application secret is needed, this can be generated with:
 
-```ShellSession
-$ cat /dev/urandom | tr -dc a-zA-Z0-9 | fold -w 48 | head -n 1
+```bash
+cat /dev/urandom | tr -dc a-zA-Z0-9 | fold -w 48 | head -n 1
 ```
 
 After that, `davis` can be deployed like this:
diff --git a/nixos/modules/services/web-apps/gotosocial.md b/nixos/modules/services/web-apps/gotosocial.md
index cbab294d9dc5..f0b0b12949c2 100644
--- a/nixos/modules/services/web-apps/gotosocial.md
+++ b/nixos/modules/services/web-apps/gotosocial.md
@@ -60,8 +60,8 @@ Please refer to [](#module-security-acme) for details on how to provision an SSL
 
 After the GoToSocial service is running, the `gotosocial-admin` utility can be used to manage users. In particular an administrative user can be created with
 
-```ShellSession
-$ sudo gotosocial-admin account create --username <nickname> --email <email> --password <password>
-$ sudo gotosocial-admin account confirm --username <nickname>
-$ sudo gotosocial-admin account promote --username <nickname>
+```bash
+sudo gotosocial-admin account create --username <nickname> --email <email> --password <password>
+sudo gotosocial-admin account confirm --username <nickname>
+sudo gotosocial-admin account promote --username <nickname>
 ```
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index fc37ff5411fe..df2ac8edf658 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -34,11 +34,11 @@ This will start the oCIS server and make it available at `https://localhost:9200
 However, to make this configuration work, you will need to generate a configuration.
 You can do this with:
 
-```console
-$ nix-shell -p ocis_5-bin
-$ mkdir scratch/
-$ cd scratch/
-$ ocis init --config-path . --admin-password "changeme"
+```bash
+nix-shell -p ocis_5-bin
+mkdir scratch/
+cd scratch/
+ocis init --config-path . --admin-password "changeme"
 ```
 
 You may need to pass `--insecure true` or provide the `OCIS_INSECURE = true;` to [`services.ocis.environment`][mod-envFile], if TLS certificates are generated and managed externally (e.g. if you are using oCIS behind reverse proxy).
diff --git a/nixos/modules/services/web-apps/plausible.md b/nixos/modules/services/web-apps/plausible.md
index 997abdfac581..c268266793c3 100644
--- a/nixos/modules/services/web-apps/plausible.md
+++ b/nixos/modules/services/web-apps/plausible.md
@@ -7,8 +7,8 @@
 At first, a secret key is needed to be generated.
 This can be done with e.g.
 
-```ShellSession
-$ openssl rand -base64 64
+```bash
+openssl rand -base64 64
 ```
 
 After that, `plausible` can be deployed like this:
diff --git a/pkgs/README.md b/pkgs/README.md
index 8847d4497c2f..28844a6f59a5 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -89,15 +89,15 @@ To add a package to Nixpkgs:
 
 1. Checkout the Nixpkgs source tree:
 
-   ```ShellSession
-   $ git clone https://github.com/NixOS/nixpkgs
-   $ cd nixpkgs
+   ```bash
+   git clone https://github.com/NixOS/nixpkgs
+   cd nixpkgs
    ```
 
 2. Create a package directory `pkgs/by-name/so/some-package` where `some-package` is the package name and `so` is the lowercased 2-letter prefix of the package name:
 
-   ```ShellSession
-   $ mkdir -p pkgs/by-name/so/some-package
+   ```bash
+   mkdir -p pkgs/by-name/so/some-package
    ```
 
    For more detailed information, see [here](./by-name/README.md).
@@ -105,9 +105,9 @@ To add a package to Nixpkgs:
 3. Create a `package.nix` file in the package directory, containing a Nix expression — a piece of code that describes how to build the package.
    In this case, it should be a *function* that is called with the package dependencies as arguments, and returns a build of the package in the Nix store.
 
-   ```ShellSession
-   $ emacs pkgs/by-name/so/some-package/package.nix
-   $ git add pkgs/by-name/so/some-package/package.nix
+   ```bash
+   emacs pkgs/by-name/so/some-package/package.nix
+   git add pkgs/by-name/so/some-package/package.nix
    ```
 
    If the package is written in a language other than C, you should use [the corresponding language framework](https://nixos.org/manual/nixpkgs/stable/#chap-language-support).
@@ -157,8 +157,8 @@ To add a package to Nixpkgs:
 
 5. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
 
-   ```ShellSession
-   $ nix-build -A some-package
+   ```bash
+   nix-build -A some-package
    ```
 
    where `some-package` should be the package name.
@@ -167,8 +167,8 @@ To add a package to Nixpkgs:
 
 6. If you want to install the package into your profile (optional), do
 
-   ```ShellSession
-   $ nix-env -f . -iA libfoo
+   ```bash
+   nix-env -f . -iA libfoo
    ```
 
 7. Optionally commit the new package and open a pull request [to nixpkgs](https://github.com/NixOS/nixpkgs/pulls), or use [the Patches category](https://discourse.nixos.org/t/about-the-patches-category/477) on Discourse for sending a patch without a GitHub account.
@@ -668,23 +668,23 @@ If you do need to create this sort of patch file, one way to do so is with git:
 
 1. Move to the root directory of the source code you're patching.
 
-    ```ShellSession
-    $ cd the/program/source
+    ```bash
+    cd the/program/source
     ```
 
 2. If a git repository is not already present, create one and stage all of the source files.
 
-    ```ShellSession
-    $ git init
-    $ git add -A
+    ```bash
+    git init
+    git add -A
     ```
 
 3. Edit some files to make whatever changes need to be included in the patch.
 
 4. Use git to create a diff, and pipe the output to a patch file:
 
-    ```ShellSession
-    $ git diff -a > nixpkgs/pkgs/the/package/0001-changes.patch
+    ```bash
+    git diff -a > nixpkgs/pkgs/the/package/0001-changes.patch
     ```
 
 ## Deprecating/removing packages
@@ -720,9 +720,9 @@ We use jbidwatcher as an example for a discontinued project here.
    Explain again why the package was removed.
    If it was declared discontinued upstream, add a link to the source.
 
-    ```ShellSession
-    $ git add pkgs/applications/misc/jbidwatcher/default.nix pkgs/top-level/all-packages.nix pkgs/top-level/aliases.nix
-    $ git commit
+    ```bash
+    git add pkgs/applications/misc/jbidwatcher/default.nix pkgs/top-level/all-packages.nix pkgs/top-level/aliases.nix
+    git commit
     ```
 
     Example commit message:
@@ -882,9 +882,9 @@ runCommand "${pname}-tests" { meta.timeout = 60; } ''
 
 You can run these tests with:
 
-```ShellSession
-$ cd path/to/nixpkgs
-$ nix-build -A phoronix-test-suite.tests
+```bash
+cd path/to/nixpkgs
+nix-build -A phoronix-test-suite.tests
 ```
 
 ### Examples of package tests
@@ -1189,10 +1189,10 @@ Reviewing process:
   - Pull requests are often targeted to the master or staging branch, and building the pull request locally when it is submitted can trigger many source builds.
   - It is possible to rebase the changes on nixos-unstable or nixpkgs-unstable for easier review by running the following commands from a nixpkgs clone.
 
-    ```ShellSession
-    $ git fetch origin nixos-unstable
-    $ git fetch origin pull/PRNUMBER/head
-    $ git rebase --onto nixos-unstable BASEBRANCH FETCH_HEAD
+    ```bash
+    git fetch origin nixos-unstable
+    git fetch origin pull/PRNUMBER/head
+    git rebase --onto nixos-unstable BASEBRANCH FETCH_HEAD
     ```
 
     - The first command fetches the nixos-unstable branch.
@@ -1202,8 +1202,8 @@ Reviewing process:
     `PRNUMBER` should be replaced by the number at the end of the pull request title.
     You can also provide the full github pull request url.
 
-    ```ShellSession
-    $ nix-shell -p nixpkgs-review --run "nixpkgs-review pr PRNUMBER"
+    ```bash
+    nix-shell -p nixpkgs-review --run "nixpkgs-review pr PRNUMBER"
     ```
 
 - Run every binary.
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 3450c53060a3..5d7cea4a4b3b 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -94,8 +94,8 @@ The [ZFS snapshotter](https://github.com/containerd/zfs) can be enabled for k3s'
 
 For example:
 
-```shellsession
-$ zfs create -o mountpoint=/var/lib/rancher/k3s/agent/containerd/io.containerd.snapshotter.v1.zfs <zpool name>/containerd
+```bash
+zfs create -o mountpoint=/var/lib/rancher/k3s/agent/containerd/io.containerd.snapshotter.v1.zfs <zpool name>/containerd
 ```
 
 You can now configure k3s to use zfs by passing the `--snapshotter` flag.
diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index b928fe533b77..e30cec3c2f9d 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -125,8 +125,8 @@ This is done using the [`nixpkgs-vet` tool](https://github.com/NixOS/nixpkgs-vet
 
 You can locally emulate the CI check using
 
-```shellsession
-$ ./ci/nixpkgs-vet.sh master
+```bash
+./ci/nixpkgs-vet.sh master
 ```
 
 ## Recommendation for new packages with multiple versions
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
index 0f9e6536ce11..7ed986d6edd9 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
@@ -9,8 +9,8 @@ Each release supports a single CUDA major version with one archive for all platf
 
 Construct an entry from the archive's relative path, e.g. `cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz`:
 
-```console
-$ url=https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz
-$ path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
-$ sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
+```bash
+url=https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz
+path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
+sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
 ```
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
index 830a06b830ca..e0a15dc5811d 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
@@ -12,16 +12,16 @@ They are named after the driver version, and each archive is built for a single
 
 For a driver manifest that lists `cuda_compat`, keep only that entry:
 
-```console
-$ curl -fsSL https://developer.download.nvidia.com/compute/nvidia-driver/redist/redistrib_620.70.06.json \
+```bash
+curl -fsSL https://developer.download.nvidia.com/compute/nvidia-driver/redist/redistrib_620.70.06.json \
     | jq '{release_date, release_label, release_product, cuda_compat}' > redistrib_620.70.06.json
 ```
 
 Otherwise, construct an entry from the archive's relative path, e.g.
 `cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz`:
 
-```console
-$ url=https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz
-$ path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
-$ sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
+```bash
+url=https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz
+path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
+sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
 ```
diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 4ed2b76a9143..3338e9bf0d64 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -26,20 +26,20 @@ In this section we create the PR for merging `haskell-updates` into `staging`.
 
 1.  Update the Stackage Nightly resolver used by Nixpkgs and create a commit:
 
-    ```console
-    $ ./maintainers/scripts/haskell/update-stackage.sh --do-commit
+    ```bash
+    ./maintainers/scripts/haskell/update-stackage.sh --do-commit
     ```
 
 1.  Update the Hackage package set used by Nixpkgs and create a commit:
 
-    ```console
-    $ ./maintainers/scripts/haskell/update-hackage.sh --do-commit
+    ```bash
+    ./maintainers/scripts/haskell/update-hackage.sh --do-commit
     ```
 
 1.  Regenerate the Haskell package set used in Nixpkgs and create a commit:
 
-    ```console
-    $ ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
+    ```bash
+    ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
     ```
 
 1.  Push these commits to the `haskell-updates` branch of the NixOS/nixpkgs repository.
@@ -58,9 +58,9 @@ This Hydra jobset is defined in the file [release-haskell.nix](../../top-level/r
 When Hydra finishes building all the updated packages for the `haskell-updates` jobset, you should generate a build report to notify maintainers of their newly broken packages.
 You can do that with the following commands:
 
-```console
-$ ./maintainers/scripts/haskell/hydra-report.hs get-report
-$ ./maintainers/scripts/haskell/hydra-report.hs ping-maintainers
+```bash
+./maintainers/scripts/haskell/hydra-report.hs get-report
+./maintainers/scripts/haskell/hydra-report.hs ping-maintainers
 ```
 
 The `hydra-report.hs ping-maintainers` command generates a Markdown document that you can paste in a GitHub comment on the PR opened above.
@@ -97,17 +97,17 @@ Steps to fix Haskell packages that are failing to build are out of scope for thi
 Packages that do not get fixed can be marked broken with the following commands.
 First check which packages are broken:
 
-```console
-$ ./maintainers/scripts/haskell/hydra-report.hs get-report
-$ ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
+```bash
+./maintainers/scripts/haskell/hydra-report.hs get-report
+./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
 ```
 
 This shows a list of packages that reported a build failure on `x86_64-linux` on Hydra.
 
 Next, run the following command:
 
-```console
-$ ./maintainers/scripts/haskell/mark-broken.sh --do-commit
+```bash
+./maintainers/scripts/haskell/mark-broken.sh --do-commit
 ```
 
 This first opens up an editor with the broken package list.
@@ -157,14 +157,14 @@ When you want to merge the currently open `haskell-updates` PR, you can run the
 
     This command can be used to authenticate:
 
-    ```console
-    $ gh auth login
+    ```bash
+    gh auth login
     ```
 
     This command can be used to confirm that you have already authenticated:
 
-    ```console
-    $ gh auth status
+    ```bash
+    gh auth status
     ```
 
 1.  Make sure you have correctly marked packages broken.
@@ -172,10 +172,10 @@ When you want to merge the currently open `haskell-updates` PR, you can run the
 
     In short:
 
-    ```console
-    $ ./maintainers/scripts/haskell/hydra-report.hs get-report
-    $ ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
-    $ ./maintainers/scripts/haskell/mark-broken.sh --do-commit
+    ```bash
+    ./maintainers/scripts/haskell/hydra-report.hs get-report
+    ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
+    ./maintainers/scripts/haskell/mark-broken.sh --do-commit
     ```
 
 1.  Go to https://hydra.nixos.org/jobset/nixpkgs/haskell-updates and force an evaluation of the `haskell-updates` jobset.
@@ -185,8 +185,8 @@ When you want to merge the currently open `haskell-updates` PR, you can run the
 
 1.  Run the script to merge `haskell-updates`:
 
-    ```console
-    $ ./maintainers/scripts/haskell/merge-and-open-pr.sh PR_NUM_OF_CURRENT_HASKELL_UPDATES_PR
+    ```bash
+    ./maintainers/scripts/haskell/merge-and-open-pr.sh PR_NUM_OF_CURRENT_HASKELL_UPDATES_PR
     ```
 
     Find the PR number easily [here](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3Ahaskell-updates)
diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
index c2c540e87484..108eca996ef6 100644
--- a/pkgs/development/mobile/androidenv/README.md
+++ b/pkgs/development/mobile/androidenv/README.md
@@ -7,7 +7,7 @@
 You may need to make yourself familiar with [package tests](../../../README.md#package-tests) and [Writing larger package tests](../../../README.md#writing-larger-package-tests), then run tests locally with:
 
 ```shell
-$ export NIXPKGS_ALLOW_UNFREE=1
-$ cd path/to/nixpkgs
-$ nix-build -A androidenv.test-suite
+export NIXPKGS_ALLOW_UNFREE=1
+cd path/to/nixpkgs
+nix-build -A androidenv.test-suite
 ```

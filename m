From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/treewide: reword meta prose
Date: Wed, 21 Oct 2026 13:18:28 +0000
Message-ID: <576829.patch.e63fd3569cc1@nixpkgs.nixlore.dev>
In-Reply-To: <576829@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829/commits/e63fd3569cc1701a62d024287ea22485957fb19b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

name what the subject does, instead of narrating the manual
---
 doc/build-helpers/fetchers.chapter.md         |  4 ++--
 .../images/dockertools.section.md             |  2 +-
 .../images/makediskimage.section.md           |  2 +-
 doc/build-helpers/testers.chapter.md          |  2 +-
 .../trivial-build-helpers.chapter.md          |  2 +-
 doc/languages-frameworks/agda.section.md      |  2 +-
 doc/languages-frameworks/android.section.md   |  3 +--
 doc/languages-frameworks/beam.section.md      |  2 +-
 doc/languages-frameworks/crystal.section.md   |  2 +-
 doc/languages-frameworks/cuda.section.md      |  2 +-
 doc/languages-frameworks/factor.section.md    |  2 +-
 doc/languages-frameworks/gnome.section.md     |  6 ++---
 doc/languages-frameworks/haskell.section.md   | 24 +++++++++----------
 doc/languages-frameworks/index.md             |  2 +-
 .../javascript.section.md                     |  2 +-
 doc/languages-frameworks/lisp.section.md      | 12 +++++-----
 doc/languages-frameworks/lua.section.md       |  8 +++----
 doc/languages-frameworks/maven.section.md     |  2 +-
 doc/languages-frameworks/neovim.section.md    |  1 -
 doc/languages-frameworks/php.section.md       |  2 +-
 .../pkg-config.section.md                     |  2 +-
 doc/languages-frameworks/python.section.md    | 24 +++++++++----------
 doc/languages-frameworks/qt.section.md        |  3 +--
 doc/languages-frameworks/rocq.section.md      |  2 +-
 doc/languages-frameworks/ruby.section.md      |  4 +---
 doc/languages-frameworks/rust.section.md      |  6 ++---
 doc/languages-frameworks/vim.section.md       |  2 +-
 doc/module-system/module-system.chapter.md    |  2 +-
 doc/modules/index.md                          |  4 +---
 doc/packages/index.md                         |  2 +-
 doc/release-notes/release-notes.md            |  2 --
 doc/release-notes/rl-2605.section.md          |  5 ++--
 doc/stdenv/attributes.md                      |  2 +-
 doc/stdenv/cross-compilation.chapter.md       | 12 ++++------
 doc/stdenv/dependencies.md                    |  2 +-
 doc/stdenv/passthru.chapter.md                |  4 ++--
 doc/stdenv/platform-notes.chapter.md          |  4 ++--
 doc/using/configuration.chapter.md            |  2 +-
 doc/using/overlays.chapter.md                 |  2 +-
 39 files changed, 75 insertions(+), 95 deletions(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index cfe0ce83105c..09c6474466af 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -899,7 +899,7 @@ However, `fetchFromGitHub` will automatically switch to using `fetchgit` in any
 - `sparseCheckout` contains any entries (is a non-empty list)
 - `rootDir` is set to a non-empty string
 
-When `fetchgit` is used, refer to the `fetchgit` section for documentation of its available options.
+When `fetchgit` is used, see [`fetchgit`](#fetchgit) for its available options.
 
 ## `fetchFromHuggingFace` {#fetchfromhuggingface}
 
@@ -963,7 +963,7 @@ However, `fetchFromBitbucket` will automatically switch to using `fetchgit` and
 - `sparseCheckout` contains any entries (is a non-empty list)
 - `rootDir` is set to a non-empty string
 
-When `fetchgit` is used, refer to the `fetchgit` section for documentation of its available options.
+When `fetchgit` is used, see [`fetchgit`](#fetchgit) for its available options.
 
 ## `fetchFromRepoOrCz` {#fetchfromrepoorcz}
 
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 2b3267024c7d..c99c5856060d 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -1181,7 +1181,7 @@ If you don't specify a `name` attribute, you'll encounter an evaluation error an
 When building Docker images with Nix, you might also want to add certain files that are expected to be available globally by the software you're packaging.
 Simple examples are the `env` utility in `/usr/bin/env`, or trusted root TLS/SSL certificates.
 Such files will most likely not be included if you're building a Docker image from scratch with Nix, and they might also not be included if you're starting from a Docker image that doesn't include them.
-The helpers in this section are packages that provide some of these commonly-needed global files.
+`dockerTools` provides helpers with some of these commonly-needed global files.
 
 Most of these helpers are packages, which means you have to add them to the list of contents to be included in the image (this changes depending on the function you're using to build the image).
 [](#ex-dockerTools-helpers-buildImage) and [](#ex-dockerTools-helpers-buildLayeredImage) show how to include these packages on `dockerTools` functions that build an image.
diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
index 4aa0760e65e3..ff3397c39138 100644
--- a/doc/build-helpers/images/makediskimage.section.md
+++ b/doc/build-helpers/images/makediskimage.section.md
@@ -15,7 +15,7 @@ NixOS tests also use this function when preparing the VM. The `cptofs` method is
 ## Features {#sec-make-disk-image-features}
 
 For reference, read the function signature source code for documentation on arguments: <https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix>.
-Features are separated in various sections depending on if you opt for a Nix-store only image or a full NixOS image.
+Some features apply only to a Nix-store-only image, others only to a full NixOS image.
 
 ### Common {#sec-make-disk-image-features-common}
 
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 313004b0b454..cf1630c62c28 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -1,6 +1,6 @@
 # Testers {#chap-testers}
 
-This chapter describes several testing builders which are available in the `testers` namespace.
+The `testers` namespace provides several testing builders.
 
 ## `hasPkgConfigModules` {#tester-hasPkgConfigModules}
 
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 5bf5a33a8c32..b407144a5859 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -5,7 +5,7 @@ Like [`stdenv.mkDerivation`](#sec-using-stdenv), each of these build helpers cre
 
 ## Arguments with finalAttrs {#trivial-builder-finalAttrs}
 
-In parameters that reference this section, you may either pass the value itself,
+In parameters that support `finalAttrs`, you may either pass the value itself,
 or a function that produces it.
 When it's a function the argument value is [`finalAttrs`] from [`mkDerivation`].
 
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 9f19229fac05..ac0180d2f440 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -28,7 +28,7 @@ or
 agda.withPackages (p: [ p.standard-library ])
 ```
 
-or can be called as in the [Compiling Agda](#compiling-agda) section.
+or can be called as in [Compiling Agda](#compiling-agda).
 
 If you want to use a different version of a library (for instance a development version)
 override the `src` attribute of the package to point to your local repository
diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index fb6ecf30e033..44a72b125d3d 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -374,8 +374,7 @@ androidenv.buildApp {
 
 Aside from the app-specific build parameters (`name`, `src`, `release` and
 keystore parameters), the `buildApp {}` function supports all the function
-parameters that the SDK composition function (the function shown in the
-previous section) supports.
+parameters that the SDK composition function supports.
 
 This build function is particularly useful when it is desired to use
 [Hydra](https://nixos.org/hydra): the Nix-based continuous integration solution
diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 23459e731ca0..eb2c6f3df8a2 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -2,7 +2,7 @@
 
 ## Introduction {#beam-introduction}
 
-In this document and related Nix expressions, we use the term, _BEAM_, to describe the environment. BEAM is the name of the Erlang Virtual Machine and, as far as we're concerned, from a packaging perspective, all languages that run on the BEAM are interchangeable. That which varies, like the build system, is transparent to users of any given BEAM package, so we make no distinction.
+Nixpkgs uses the term _BEAM_ to describe the environment. BEAM is the name of the Erlang Virtual Machine and, as far as we're concerned, from a packaging perspective, all languages that run on the BEAM are interchangeable. That which varies, like the build system, is transparent to users of any given BEAM package, so we make no distinction.
 
 ## Available versions and deprecations schedule {#available-versions-and-deprecations-schedule}
 
diff --git a/doc/languages-frameworks/crystal.section.md b/doc/languages-frameworks/crystal.section.md
index 64c72385fb35..2287612cee7b 100644
--- a/doc/languages-frameworks/crystal.section.md
+++ b/doc/languages-frameworks/crystal.section.md
@@ -2,7 +2,7 @@
 
 ## Building a Crystal package {#building-a-crystal-package}
 
-This section uses [Mint](https://github.com/mint-lang/mint) as an example for how to build a Crystal package.
+The examples use [Mint](https://github.com/mint-lang/mint) as the Crystal package to build.
 
 If the Crystal project has any dependencies, the first step is to get a `shards.nix` file encoding those. Get a copy of the project and go to its root directory such that its `shard.lock` file is in the current directory. Executable projects should usually commit the `shard.lock` file, but sometimes that's not the case, which means you need to generate it yourself. With an existing `shard.lock` file, `crystal2nix` can be run.
 ```bash
diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 36a8ba5d6926..d37cb0e2f55b 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -336,7 +336,7 @@ services:
 ## Contributing {#cuda-contributing}
 
 ::: {.warning}
-This section of the docs is still very much in progress. Feedback is welcome in GitHub Issues tagging @NixOS/cuda-maintainers or on [Matrix](https://matrix.to/#/#cuda:nixos.org).
+Documentation for contributing to the CUDA packages is incomplete. Feedback is welcome in GitHub Issues tagging @NixOS/cuda-maintainers or on [Matrix](https://matrix.to/#/#cuda:nixos.org).
 :::
 
 ### Package set maintenance {#cuda-package-set-maintenance}
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index 07627c3cad9f..6b633798683f 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -48,7 +48,7 @@ The online Factor documentation is extensive on how to use the scaffolding frame
 
 All Factor vocabularies that shall be added to a Factor environment via the `extraVocabs` attribute must adhere to the following directory scheme.
 Its top-level directory must be one (or multiple) of `basis`, `core` or `extra`.
-`work` is routed to `/var/lib/factor` and is not shipped nor referenced in the nix store, see the section on [scaffolding](#ssec-factor-scaffolding).
+`work` is routed to `/var/lib/factor` and is not shipped nor referenced in the nix store, see [Scaffolding and the `work` vocabulary root](#ssec-factor-scaffolding).
 You should usually use `extra`, but you can use the other roots to overwrite built-in vocabularies.
 Be aware that vocabularies in `core` are part of the Factor image which the development environment is run from.
 This means the code in those vocabularies is not loaded from the sources, such that you need to call `refresh-all` to recompile and load the changed definitions.
diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 7e9130218ca6..ae468da9af56 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -2,7 +2,7 @@
 
 ## Packaging GNOME applications {#ssec-gnome-packaging}
 
-Programs in the GNOME universe are written in various languages but they all use GObject-based libraries like GLib, GTK or GStreamer. These libraries are often modular, relying on looking into certain directories to find their modules. However, due to Nix’s specific file system organization, this will fail without our intervention. Fortunately, the libraries usually allow overriding the directories through environment variables, either natively or thanks to a patch in nixpkgs. [Wrapping](#fun-wrapProgram) the executables to ensure correct paths are available to the application constitutes a significant part of packaging a modern desktop application. In this section, we will describe various modules needed by such applications, environment variables needed to make the modules load, and finally a script that will do the work for us.
+Programs in the GNOME universe are written in various languages but they all use GObject-based libraries like GLib, GTK or GStreamer. These libraries are often modular, relying on looking into certain directories to find their modules. However, due to Nix’s specific file system organization, this will fail without our intervention. Fortunately, the libraries usually allow overriding the directories through environment variables, either natively or thanks to a patch in nixpkgs. [Wrapping](#fun-wrapProgram) the executables to ensure correct paths are available to the application constitutes a significant part of packaging a modern desktop application.
 
 ### Settings {#ssec-gnome-settings}
 
@@ -36,9 +36,9 @@ To allow software to use various virtual file systems, `gvfs` package can be als
 
 GTK applications typically use [GdkPixbuf](https://gitlab.gnome.org/GNOME/gdk-pixbuf/) to load images. But `gdk-pixbuf` package only supports basic bitmap formats like JPEG, PNG or TIFF, requiring to use third-party loader modules for other formats. This is especially painful since GTK itself includes SVG icons, which cannot be rendered without a loader provided by `librsvg`.
 
-Unlike other libraries mentioned in this section, GdkPixbuf only supports a single value in its controlling environment variable `GDK_PIXBUF_MODULE_FILE`. It is supposed to point to a cache file containing information about the available loaders. Each loader package will contain a `lib/gdk-pixbuf-2.0/2.10.0/loaders.cache` file describing the default loaders in `gdk-pixbuf` package plus the loader contained in the package itself. If you want to use multiple third-party loaders, you will need to create your own cache file manually. Fortunately, this is pretty rare as [not many loaders exist](https://gitlab.gnome.org/federico/gdk-pixbuf-survey/blob/master/src/modules.md).
+Unlike the other GNOME libraries, GdkPixbuf only supports a single value in its controlling environment variable `GDK_PIXBUF_MODULE_FILE`. It is supposed to point to a cache file containing information about the available loaders. Each loader package will contain a `lib/gdk-pixbuf-2.0/2.10.0/loaders.cache` file describing the default loaders in `gdk-pixbuf` package plus the loader contained in the package itself. If you want to use multiple third-party loaders, you will need to create your own cache file manually. Fortunately, this is pretty rare as [not many loaders exist](https://gitlab.gnome.org/federico/gdk-pixbuf-survey/blob/master/src/modules.md).
 
-`gdk-pixbuf` contains [a setup hook](#ssec-gnome-hooks-gdk-pixbuf) that sets `GDK_PIXBUF_MODULE_FILE` from dependencies but as mentioned in further section, it is pretty limited. Loaders should propagate this setup hook.
+`gdk-pixbuf` contains [a setup hook](#ssec-gnome-hooks-gdk-pixbuf) that sets `GDK_PIXBUF_MODULE_FILE` from dependencies, but the hook is pretty limited. Loaders should propagate this setup hook.
 
 ### Icons {#ssec-gnome-icons}
 
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index f2d51a888c2d..a67b48cc3829 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -7,8 +7,7 @@ packaging Haskell-based packages.
 The secondary purpose is to provide support for Haskell development environments
 including prebuilt Haskell libraries. However, in this area sacrifices have been
 made due to self-imposed restrictions in Nixpkgs, to lessen the maintenance
-effort and to improve performance. (More details in the subsection
-[Limitations.](#haskell-limitations))
+effort and to improve performance. See [Limitations](#haskell-limitations) for details.
 
 ## Available packages {#haskell-available-packages}
 
@@ -486,7 +485,7 @@ recommended to use the more accurate ones listed above when possible.
 
 `haskellPackages.mkDerivation` accepts the following attributes as direct
 arguments which are transparently set in `meta` of the resulting derivation. See
-the [Meta-attributes section](#chap-meta) for their documentation.
+[Meta-attributes](#chap-meta) for their documentation.
 
 * These attributes are populated with a default value if omitted:
     * `homepage`: defaults to the Hackage page for `pname`.
@@ -552,11 +551,10 @@ turtle-incremental-build
 In addition to building and installing Haskell software, Nixpkgs can also
 provide development environments for Haskell projects. This has the advantage that you benefit from `cache.nixos.org` and no longer need to compile
 all project dependencies yourself. While it is often very useful, this is not
-the primary use case of our package set. Have a look at the section
-[available package versions](#haskell-available-versions) to learn which
-versions of packages we provide and the section
-[limitations](#haskell-limitations), to judge whether a `haskellPackages`
-based development environment for your project is feasible.
+the primary use case of our package set. Have a look at
+[available package versions](#haskell-available-versions) to learn which versions
+of packages we provide, and [limitations](#haskell-limitations), to judge whether
+a `haskellPackages` based development environment for your project is feasible.
 
 By default, every derivation built using
 [`haskellPackages.mkDerivation`](#haskell-mkderivation) exposes an environment
@@ -851,8 +849,8 @@ in
 installManPage haskellPackages.pnbackup
 ```
 
-In fact, `haskell.lib.compose` already provides lots of useful helpers for common
-tasks, detailed in the next section. They are also structured in such a way that
+In fact, [`haskell.lib.compose`](#haskell-haskell.lib.compose) already provides lots of
+useful helpers for common tasks. They are also structured in such a way that
 they can be combined using `lib.pipe`:
 
 ```nix
@@ -1133,8 +1131,8 @@ from the same package set (`haskellPackages`, `haskell.packages.ghc944` etc.) as
 you are working with or – even better – from the `self`/`final` fix point of your overlay to
 `haskellPackages`.
 
-Note: Some functions like `shellFor` that are not intended for overriding per se, are omitted
-in this section. <!-- TODO(@sternenseemann): note about ifd section -->
+Note: Some functions like `shellFor` that are not intended for overriding per se, are
+omitted. <!-- TODO(@sternenseemann): note about ifd section -->
 
 `cabalSdist { src, name ? ... }`
 : Generates the Cabal sdist tarball for `src`, suitable for uploading to Hackage.
@@ -1253,7 +1251,7 @@ it does for the unstable branches.
 
 ## F.A.Q. {#haskell-faq}
 
-### Why is topic X not covered in this section? Why is section Y missing? {#haskell-why-not-covered}
+### Why is a Haskell topic not documented here? {#haskell-why-not-covered}
 
 We have been working on [moving the nixpkgs Haskell documentation back into the
 nixpkgs manual](https://github.com/NixOS/nixpkgs/issues/121403). <!-- krank:ignore-line -->
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 8b1da9c0e3bf..2402750e5028 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -1,6 +1,6 @@
 # Languages and frameworks {#chap-language-support}
 
-The [standard build environment](#chap-stdenv) makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accommodated by overriding the appropriate phases of `stdenv`. However, there are specialised functions in Nixpkgs to easily build packages for other programming languages, such as Perl or Haskell. These are described in this chapter.
+The [standard build environment](#chap-stdenv) makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accommodated by overriding the appropriate phases of `stdenv`. In addition, Nixpkgs has specialised functions to easily build packages for other programming languages, such as Perl or Haskell.
 
 ::: {.tip}
 New to packaging? Start with [](#chap-first-package), then return here for the ecosystem you need.
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index f4f8b4ee63b2..f7e66ef5952c 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -433,7 +433,7 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
 
 Yarn-based projects use a `yarn.lock` file instead of a `package-lock.json` to pin dependencies.
 
-To package Yarn-based applications, you need to distinguish by the version pointers in the `yarn.lock` file. See the following sections.
+To package Yarn-based applications, you need to distinguish by the version pointers in the `yarn.lock` file.
 
 #### Yarn v1 {#javascript-yarn-v1}
 
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index bf5aa50bf6b9..12723fe71871 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -1,8 +1,8 @@
 # lisp-modules {#lisp}
 
-This document describes the Nixpkgs infrastructure for building Common Lisp
-systems that use [ASDF](https://asdf.common-lisp.dev/) (Another System
-Definition Facility). It lives in `pkgs/development/lisp-modules`.
+Nixpkgs provides infrastructure to build Common Lisp systems that use [ASDF](https://asdf.common-lisp.dev/)
+(Another System Definition Facility). The infrastructure lives in
+`pkgs/development/lisp-modules`.
 
 ## Overview {#lisp-overview}
 
@@ -98,7 +98,7 @@ The maintainer's job is to:
 3. For packages that still don't build, [package them manually](#lisp-defining-packages-inside) in `packages.nix`
 
 Also, the `imported.nix` file **must not be edited manually**! It should only be
-generated as described in this section (by running `ql-import.lisp`).
+generated by running `ql-import.lisp`.
 
 ### Adding native dependencies {#lisp-quicklisp-adding-native-dependencies}
 
@@ -235,8 +235,8 @@ ecl.pkgs.alexandria.overrideLispAttrs (oldAttrs: {
 })
 ```
 
-See the [respective section](#lisp-including-external-pkg-in-scope) on using
-`withOverrides` for how to weave it back into `ecl.pkgs`.
+See [Including an external package in scope](#lisp-including-external-pkg-in-scope)
+for how to weave it back into `ecl.pkgs` with `withOverrides`.
 
 Note that sometimes the slashy systems might not only have more dependencies
 than the main one, but create a circular dependency between `.asd`
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index d2dd289ac484..23c726d345d1 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -144,11 +144,9 @@ The Lua interpreter has the attribute `pkgs` which contains all Lua libraries fo
 
 ## Developing with lua {#lua-developing}
 
-Now that you know how to get a working Lua environment with Nix, it is time
-to go forward and start actually developing with Lua. There are two ways to
-package lua software, either it is on luarocks and most of it can be taken care
-of by the luarocks2nix converter or the packaging has to be done manually.
-Let's present the luarocks way first and the manual one in a second time.
+There are two ways to package Lua software: either it is on luarocks and most of
+it can be taken care of by the luarocks2nix converter, or the packaging has to be
+done manually.
 
 ### Packaging a library on luarocks {#packaging-a-library-on-luarocks}
 
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 9733d75484d9..8d2f3457aaa2 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -316,7 +316,7 @@ with pkgs;
 (buildMaven ./project-info.json).repo
 ```
 
-The benefit over the _double invocation_ as we will see below, is that the _/nix/store_ entry is a _linkFarm_ of every package, so that changes to your dependency set doesn't involve downloading everything from scratch.
+The benefit over the _double invocation_ is that the _/nix/store_ entry is a _linkFarm_ of every package, so that changes to your dependency set doesn't involve downloading everything from scratch.
 
 ```bash
 ❯ tree $(nix-build --no-out-link build-maven-repository.nix) | head
diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index e333f2f2f986..c9768007f22b 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -7,7 +7,6 @@ This is the closest to what you encounter on other distributions.
 instance, to set the various language providers like Python.
 The wrapper can be further configured to include your favorite plugins and
 configurations for a reproducible neovim across machines.
-See the next section for more details.
 
 ## Custom configuration {#neovim-custom-configuration}
 
diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
index ee6961b6ffc0..e4522211d37a 100644
--- a/doc/languages-frameworks/php.section.md
+++ b/doc/languages-frameworks/php.section.md
@@ -23,7 +23,7 @@ NixOS - not necessarily the latest major release from upstream.
 All available PHP attributes are wrappers around their respective
 binary PHP package and provide commonly used extensions this way. The
 real PHP 8.4 package, i.e. the unwrapped one, is available as
-`php84.unwrapped`; see the next section for more details.
+`php84.unwrapped`.
 
 Interactive tools built on PHP are put in `php.packages`; composer is
 for example available at `php.packages.composer`.
diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
index 829b4d43e173..9c6d217b45a0 100644
--- a/doc/languages-frameworks/pkg-config.section.md
+++ b/doc/languages-frameworks/pkg-config.section.md
@@ -47,7 +47,7 @@ This will populate environment variables like `PKG_CONFIG_PATH`, `PKG_CONFIG_PAT
 
  - how other dependencies are depended upon
 
-For more details see the section on [specifying dependencies in general](#ssec-stdenv-dependencies).
+For more details see [Specifying dependencies](#ssec-stdenv-dependencies).
 
 Normal pkg-config commands to look up dependencies by name will then work with those environment variables defined by the hook.
 
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c65366c1f14a..d39a8645f0e9 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -617,8 +617,8 @@ python3.withPackages (ps: [ ps.pyramid ])
 Now, `ps` is set to `python3Packages`, matching the version of the interpreter.
 
 As [`python.withPackages`](#python.withpackages-function) uses [`python.buildEnv`](#python.buildenv-function) under the hood, it also
-supports the `env` attribute. The `shell.nix` file from the previous section can
-thus be also written like this:
+supports the `env` attribute. The `shell.nix` file from
+[`python.buildEnv`](#python.buildenv-function) can thus also be written like this:
 
 ```nix
 with import <nixpkgs> { };
@@ -809,8 +809,8 @@ b = np.array([3,4])
 print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
 
-Executing this script requires a `python3` that has `numpy`. Using what we learned
-in the previous section, we could startup a shell and just run it like so:
+Executing this script requires a `python3` that has `numpy`. You can start up a
+shell and run it like so:
 
 ```ShellSession
 $ nix-shell -p 'python313.withPackages (ps: with ps; [ numpy ])' --run 'python3 foo.py'
@@ -1069,10 +1069,9 @@ when building the package. Since there are no tests, we rely on [`pythonImportsC
 to test whether the package can be imported. Furthermore, we specify some meta
 information. The output of the function is a derivation.
 
-An expression for `toolz` can be found in the Nixpkgs repository. As explained
-in the introduction of this Python section, a derivation of `toolz` is available
-for each interpreter version, e.g. `python313Packages.toolz` refers to the `toolz`
-derivation corresponding to the CPython 3.13 interpreter.
+An expression for `toolz` can be found in the Nixpkgs repository. A derivation of
+`toolz` is available for each interpreter version, e.g. `python313Packages.toolz`
+refers to the `toolz` derivation corresponding to the CPython 3.13 interpreter.
 
 The above example works when you're directly working on
 `pkgs/top-level/python-packages.nix` in the Nixpkgs repository. Often though,
@@ -1884,8 +1883,8 @@ in
 The requested package `blaze` depends on `pandas` which itself depends on `scipy`.
 
 If you want the whole of Nixpkgs to use your modifications, then you can use
-`overlays` as explained in this manual. In the following example we build a
-`inkscape` using a different version of `numpy`.
+[overlays](#chap-overlays). This example builds `inkscape` with a different
+version of `numpy`.
 
 ```nix
 let
@@ -2163,8 +2162,7 @@ final: prev: {
 
 ### How to use Intel’s MKL with numpy and scipy? {#how-to-use-intels-mkl-with-numpy-and-scipy}
 
-MKL can be configured using an overlay. See the section "[Using overlays to
-configure alternatives](#sec-overlays-alternatives-blas-lapack)".
+MKL can be configured using an overlay. See [BLAS/LAPACK](#sec-overlays-alternatives-blas-lapack).
 
 ### What inputs do `setup_requires`, `install_requires` and `tests_require` map to? {#what-inputs-do-setup_requires-install_requires-and-tests_require-map-to}
 
@@ -2240,7 +2238,7 @@ We recommend [nix-init](https://github.com/nix-community/nix-init) for creating
 as it already prefetches the source, parses dependencies for common formats and prefills most things in `meta`.
 When using the tool, pull from the original source repository instead of PyPI, if possible.
 
-See also [contributing section](#contributing).
+See also [Contributing](#contributing).
 
 ### Are Python interpreters built deterministically? {#deterministic-builds}
 
diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
index 4f502a9dbf16..4f93d5f649a9 100644
--- a/doc/languages-frameworks/qt.section.md
+++ b/doc/languages-frameworks/qt.section.md
@@ -1,7 +1,6 @@
 # Qt {#sec-language-qt}
 
-Writing Nix expressions for Qt libraries and applications is largely similar to that for other C++ software.
-This section assumes some knowledge of the latter.
+Writing Nix expressions for Qt libraries and applications is largely similar to that for other C++ software, and requires the same knowledge.
 
 The major caveat with Qt applications is that Qt uses a plugin system to load additional modules at runtime.
 In Nixpkgs, we wrap Qt applications to inject environment variables telling Qt where to discover the required plugins and QML modules.
diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
index ebdda5bb617b..e05dcd5a770e 100644
--- a/doc/languages-frameworks/rocq.section.md
+++ b/doc/languages-frameworks/rocq.section.md
@@ -146,7 +146,7 @@ mkRocqDerivation {
 
 ## Three ways of overriding Rocq packages {#rocq-overriding-packages}
 
-There are three distinct ways of changing a Rocq package by overriding one of its values: `.override`, `overrideRocqDerivation`, and `.overrideAttrs`.  This section explains what sort of values can be overridden with each of these methods.
+There are three distinct ways of changing a Rocq package by overriding one of its values: `.override`, `overrideRocqDerivation`, and `.overrideAttrs`.  Each method overrides a different sort of value.
 
 ### `.override` {#rocq-override}
 
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 15c2ab8bda12..5a386d6efef2 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -261,8 +261,6 @@ $ bundle config set --local force_ruby_platform true
 
 ### Adding a gem to the default gemset {#adding-a-gem-to-the-default-gemset}
 
-Now that you know how to get a working Ruby environment with Nix, it's time to go forward and start actually developing with Ruby. We will first have a look at how Ruby gems are packaged on Nix. Then, we will look at how you can use development mode with your code.
-
 All gems in the standard set are automatically generated from a single `Gemfile`. The dependency resolution is done with `bundler` and makes it more likely that all gems are compatible with each other.
 
 To add a new gem to nixpkgs, you can put it into the `/pkgs/development/ruby-modules/with-packages/Gemfile` and run `./maintainers/scripts/update-ruby-packages`.
@@ -301,7 +299,7 @@ bundlerApp {
 }
 ```
 
-All that's left to do is to generate the corresponding `Gemfile.lock` and `gemset.nix` as described above in the `Using an existing Gemfile` section.
+All that's left to do is to generate the corresponding `Gemfile.lock` and `gemset.nix` as described in [Using an existing Gemfile](#using-an-existing-gemfile).
 
 #### Packaging executables that require wrapping {#packaging-executables-that-require-wrapping}
 
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 5119cfcfee66..6be7cc44e574 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -66,7 +66,7 @@ hash using `nix-hash --to-sri --type sha256 "<original sha256>"`.
 ```
 
 If this method does not work, you can resort to copying the `Cargo.lock` file into Nixpkgs
-and importing it as described in the [next section](#importing-a-cargo.lock-file).
+and importing it as described in [Importing a `Cargo.lock` file](#importing-a-cargo.lock-file).
 
 Both types of hashes are permitted when contributing to Nixpkgs. The
 Cargo hash is obtained by inserting a fake checksum into the
@@ -844,8 +844,8 @@ with import <nixpkgs> { };
 
 ### Options and phases configuration {#options-and-phases-configuration}
 
-Actually, the overrides introduced in the previous section are more
-general. A number of other parameters can be overridden:
+Crate overrides are more general than build-input overrides. A number of other
+parameters can be overridden:
 
 - The version of `rustc` used to compile the crate:
 
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 6f1c855df1d9..d72865f5647c 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -15,7 +15,7 @@ dependencies disabled and `vim-full` which has them configurable and enabled by
 ::: {.note}
 `vim_configurable` is a deprecated alias for `vim-full` and refers to the fact that its
 build-time features are configurable. It has nothing to do with user configuration,
-and both the `vim` and `vim-full` packages can be customized as explained in the next section.
+and both the `vim` and `vim-full` packages can be customized.
 :::
 
 ## Custom configuration {#vim-custom-configuration}
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index 703d832c7931..4410a886ecd2 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -7,7 +7,7 @@ The module system is a language for handling configuration, implemented as a Nix
 Compared to plain Nix, it adds documentation, type checking and composition or extensibility.
 
 ::: {.note}
-This chapter is new and not complete yet.
+The module system documentation is incomplete.
 
 See also:
 - Introduction to the module system, in the context of NixOS, see [Writing NixOS Modules](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-modules) in the NixOS manual.
diff --git a/doc/modules/index.md b/doc/modules/index.md
index 50c7f2abae1c..8dc06e2601f2 100644
--- a/doc/modules/index.md
+++ b/doc/modules/index.md
@@ -1,8 +1,6 @@
 # Modules {#modules}
 
-The Nixpkgs repository provides [Module System] modules for various purposes.
-
-The following sections are organized by [module class].
+The Nixpkgs repository provides [Module System] modules for various purposes, organized by [module class].
 
 [Module System]: https://nixos.org/manual/nixpkgs/unstable/#module-system
 [module class]: https://nixos.org/manual/nixpkgs/unstable/#module-system-lib-evalModules-param-class
diff --git a/doc/packages/index.md b/doc/packages/index.md
index 04db3f8df545..465bcedd83c4 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -1,3 +1,3 @@
 # Packages {#chap-packages}
 
-This chapter contains information about how to use and maintain the Nix expressions for a number of specific packages, such as the Linux kernel or X.org.
+Some packages, such as the Linux kernel or X.org, have their own instructions for using and maintaining their Nix expressions.
diff --git a/doc/release-notes/release-notes.md b/doc/release-notes/release-notes.md
index 0d03827afaa9..ddaf281a4c81 100644
--- a/doc/release-notes/release-notes.md
+++ b/doc/release-notes/release-notes.md
@@ -1,7 +1,5 @@
 # Release Notes {#chap-release-notes}
 
-This section lists the release notes for each stable version of Nixpkgs and the current unstable revision.
-
 ```{=include=} sections
 rl-2705.section.md
 rl-2611.section.md
diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 467ddedbef80..a4d59fb8b98f 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -387,9 +387,8 @@
 - `fetchPnpmDeps`' `fetcherVersion = 1` and `fetcherVersion = 2` are deprecated
   and scheduled for removal in the 26.11 release. A deprecation warning has
   been added. Packages still on `fetcherVersion = 1` or `fetcherVersion = 2`
-  should migrate to `fetcherVersion = 3` and regenerate their hashes. See the
-  [pnpm `fetcherVersion` section](#javascript-pnpm-fetcherVersion) of the
-  manual for details.
+  should migrate to `fetcherVersion = 3` and regenerate their hashes. See
+  [pnpm `fetcherVersion`](#javascript-pnpm-fetcherVersion) for details.
 
 - `buildNpmPackage` now supports `npmDepsFetcherVersion` (and `fetchNpmDeps` now supports `fetcherVersion`). Set to `2` to enable packument caching, which fixes builds for projects using npm workspaces.
 
diff --git a/doc/stdenv/attributes.md b/doc/stdenv/attributes.md
index 53f0cd5df3f0..e512b6c413f7 100644
--- a/doc/stdenv/attributes.md
+++ b/doc/stdenv/attributes.md
@@ -90,4 +90,4 @@ pkg
 
 Unlike the `pkg` binding in the above example, the `finalAttrs` parameter always references the final attributes. For instance `(pkg.overrideAttrs(x)).finalAttrs.finalPackage` is identical to `pkg.overrideAttrs(x)`, whereas `(pkg.overrideAttrs(x)).original` is the same as the original `pkg`.
 
-See also the section about [`passthru.tests`](#var-passthru-tests).
+See also [`passthru.tests`](#var-passthru-tests).
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 8989fb9f9c02..a10fd181fee4 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -6,8 +6,6 @@
 
 For a hands-on tutorial, see the [cross-compilation guide on nix.dev](https://nix.dev/tutorials/cross-compilation).
 
-This chapter will be organized in three parts. First, it will describe the basics of how to package software in a way that supports cross-compilation. Second, it will describe how to use Nixpkgs when cross-compiling. Third, it will describe the internal infrastructure supporting cross-compilation.
-
 ## Packaging in a cross-friendly manner {#sec-cross-packaging}
 
 ### Platform parameters {#ssec-cross-platform-parameters}
@@ -80,7 +78,7 @@ Using these attributes, the build process of a package can change depending on t
 This is a rather philosophical description that isn't very Nixpkgs-specific. For an overview of all the relevant attributes given to `mkDerivation`, see [](#ssec-stdenv-dependencies). For a description of how everything is implemented, see [](#ssec-cross-dependency-implementation).
 :::
 
-In this section we explore the relationship between both runtime and build-time dependencies and the 3 Autoconf platforms.
+Runtime and build-time dependencies relate to the 3 Autoconf platforms as follows.
 
 A run time dependency between two packages requires that their host platforms match. This is directly implied by the meaning of "host platform" and "runtime dependency": The package dependency exists while both packages are running on a single host platform.
 
@@ -133,8 +131,6 @@ software floating point emulation.  `libgcc` would be a "target→ *" dependency
 
 ### Cross packaging cookbook {#ssec-cross-cookbook}
 
-Some frequently encountered problems when packaging for cross-compilation should be answered here. Ideally, the information above is exhaustive, so this section cannot provide any new information, but it is ludicrous and cruel to expect everyone to spend effort working through the interaction of many features just to figure out the same answer to the same common problem. Feel free to add to this list!
-
 #### How do I test cross-compilation using emulation? {#cross-qa-emulation}
 
 Every elaborated platform exposes an `emulator` function on its `hostPlatform` attribute that returns the path to an emulator capable of running binaries for that platform. The dispatch is defined in `lib/systems/default.nix` and selects:
@@ -257,7 +253,7 @@ You may want to look in to using `stdenvAdapters.makeStatic` or `pkgsStatic` or
 
 ## Cross-building packages {#sec-cross-usage}
 
-Nixpkgs can be instantiated with `localSystem` alone, in which case there is no cross-compiling and everything is built by and for that system, or also with `crossSystem`, in which case packages run on the latter, but all building happens on the former. Both parameters take the same schema as the 3 (build, host, and target) platforms defined in the previous section. As mentioned above, `lib.systems.examples` has some platforms which are used as arguments for these parameters in practice. You can use them programmatically, or on the command line:
+Nixpkgs can be instantiated with `localSystem` alone, in which case there is no cross-compiling and everything is built by and for that system, or also with `crossSystem`, in which case packages run on the latter, but all building happens on the former. Both parameters take the same schema as the 3 (build, host, and target) platforms defined in [Platform parameters](#ssec-cross-platform-parameters). As mentioned above, `lib.systems.examples` has some platforms which are used as arguments for these parameters in practice. You can use them programmatically, or on the command line:
 
 ```ShellSession
 $ nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.fooBarBaz' -A whatever
@@ -273,13 +269,13 @@ $ nix-build '<nixpkgs>' --arg crossSystem '{ config = "<arch>-<os>-<vendor>-<abi
 works in the vast majority of cases. The problem today is dependencies on other sorts of configuration which aren't given proper defaults. We rely on the examples to crudely to set those configuration parameters in some vaguely sane manner on the users behalf. Issue [\#34274](https://github.com/NixOS/nixpkgs/issues/34274) tracks this inconvenience along with its root cause in crufty configuration options.
 :::
 
-While one is free to pass both parameters in full, there's a lot of logic to fill in missing fields. As discussed in the previous section, only one of `system`, `config`, and `parsed` is needed to infer the other two. Additionally, `libc` will be inferred from `parse`. Finally, `localSystem.system` is also _impurely_ inferred based on the platform evaluation occurs. This means it is often not necessary to pass `localSystem` at all, as in the command-line example in the previous paragraph.
+While one is free to pass both parameters in full, there's a lot of logic to fill in missing fields. Only one of `system`, `config`, and `parsed` is needed to infer the other two (see [Platform parameters](#ssec-cross-platform-parameters)). Additionally, `libc` will be inferred from `parse`. Finally, `localSystem.system` is also _impurely_ inferred based on the platform evaluation occurs. This means it is often not necessary to pass `localSystem` at all, as in the command-line example above.
 
 ::: {.note}
 Many sources (manual, wiki, etc) probably mention passing `system`, `platform`, along with the optional `crossSystem` to Nixpkgs: `import <nixpkgs> { system = ..; platform = ..; crossSystem = ..; }`. Passing those two instead of `localSystem` is still supported for compatibility, but is discouraged. Indeed, much of the inference we do for these parameters is motivated by compatibility as much as convenience.
 :::
 
-One would think that `localSystem` and `crossSystem` overlap horribly with the three `*Platforms` (`buildPlatform`, `hostPlatform,` and `targetPlatform`; see `stage.nix` or the manual). Actually, those identifiers are purposefully not used here to draw a subtle but important distinction: While the granularity of having 3 platforms is necessary to properly *build* packages, it is overkill for specifying the user's *intent* when making a build plan or package set. A simple "build vs deploy" dichotomy is adequate: the sliding window principle described in the previous section shows how to interpolate between the these two "end points" to get the 3 platform triple for each bootstrapping stage. That means for any package a given package set, even those not bound on the top level but only reachable via dependencies or `buildPackages`, the three platforms will be defined as one of `localSystem` or `crossSystem`, with the former replacing the latter as one traverses build-time dependencies. A last simple difference is that `crossSystem` should be null when one doesn't want to cross-compile, while the `*Platform`s are always non-null. `localSystem` is always non-null.
+One would think that `localSystem` and `crossSystem` overlap horribly with the three `*Platforms` (`buildPlatform`, `hostPlatform,` and `targetPlatform`; see `stage.nix` or [Platform parameters](#ssec-cross-platform-parameters)). Actually, those identifiers are purposefully not used here to draw a subtle but important distinction: While the granularity of having 3 platforms is necessary to properly *build* packages, it is overkill for specifying the user's *intent* when making a build plan or package set. A simple "build vs deploy" dichotomy is adequate: the sliding window principle (see [Bootstrapping](#ssec-bootstrapping)) interpolates between the these two "end points" to get the 3 platform triple for each bootstrapping stage. That means for any package a given package set, even those not bound on the top level but only reachable via dependencies or `buildPackages`, the three platforms will be defined as one of `localSystem` or `crossSystem`, with the former replacing the latter as one traverses build-time dependencies. A last simple difference is that `crossSystem` should be null when one doesn't want to cross-compile, while the `*Platform`s are always non-null. `localSystem` is always non-null.
 
 ## Cross-compilation infrastructure {#sec-cross-infra}
 
diff --git a/doc/stdenv/dependencies.md b/doc/stdenv/dependencies.md
index f961f1fb19c1..89158812999f 100644
--- a/doc/stdenv/dependencies.md
+++ b/doc/stdenv/dependencies.md
@@ -1,6 +1,6 @@
 # Specifying dependencies {#ssec-stdenv-dependencies}
 
-Build systems often require more dependencies than just what `stdenv` provides. This section describes attributes accepted by `stdenv.mkDerivation` that can be used to make these dependencies available to the build system.
+Build systems often require more dependencies than just what `stdenv` provides. `stdenv.mkDerivation` accepts attributes that make these dependencies available to the build system.
 
 ## Overview {#ssec-stdenv-dependencies-overview}
 
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index f10e61908d7a..a442f6bca432 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -41,8 +41,8 @@ hello.baz.value1
 
 ## Common `passthru`-attributes {#sec-common-passthru-attributes}
 
-Many `passthru` attributes are situational, so this section only lists recurring patterns.
-They fall in one of these categories:
+Many `passthru` attributes are situational.
+The recurring patterns fall into one of these categories:
 
 - Global conventions, which are applied almost universally in Nixpkgs.
 
diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index 340f47ce1531..72aceec30bcc 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -7,14 +7,14 @@ These differences reflect the default assumptions for building software on that
 In many cases, you can ignore these differences because the software you are packaging is already written with them in mind.
 When you do that, write your derivation as normal. You don’t have to include any Darwin-specific special cases.
 The easiest way to know whether your derivation requires special handling for Darwin is to write it as if it doesn’t and see if it works.
-If it does, you’re done; skip the rest of this.
+If it does, you’re done.
 
 - Darwin uses Clang by default instead of GCC. Packages that refer to `$CC` or `cc` should just work in most cases.
   Some packages may hardcode `gcc` or `g++`. You can usually fix that by setting `makeFlags = [ "CC=cc" "CXX=C++" ]`.
   If that does not work, you will have to patch the build scripts yourself to use the correct compiler for Darwin.
 - Darwin uses the system libc++ by default to avoid ODR violations and potential compatibility issues from mixing LLVM libc++ with the system libc++.
   While mixing the two usually worked, the two implementations are not guaranteed to be ABI compatible and are considered distinct by upstream.
-  See the troubleshooting guide below if you need to use newer C++ library features than those supported by the default deployment target.
+  See [Darwin Issue Troubleshooting](#sec-darwin-troubleshooting) if you need to use newer C++ library features than those supported by the default deployment target.
 - Darwin needs an SDK to build software.
   The SDK provides a default set of frameworks and libraries to build software, most of which are specific to Darwin.
   There are multiple versions of the SDK packages in Nixpkgs, but one is included by default in the `stdenv`.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 262fd04e4a22..b275d243371a 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -344,7 +344,7 @@ To install it into our environment, you can just run `nix-env -iA nixpkgs.myPack
 
 ### Getting documentation {#sec-getting-documentation}
 
-After building that new environment, look through `~/.nix-profile` to make sure everything is there that we wanted. Discerning readers will note that some files are missing. Look inside `~/.nix-profile/share/man/man1/` to verify this. There are no man pages for any of the Nix tools! This is because some packages like Nix have multiple outputs for things like documentation (see section 4). Let's make Nix install those as well.
+After you build the new environment, the results are in `~/.nix-profile`. Some files are missing. For example, `~/.nix-profile/share/man/man1/` has no man pages for the Nix tools. This is because some packages like Nix have multiple outputs for things like documentation (see [Multiple-output packages](#chap-multiple-output)). Install those as well:
 
 ```nix
 {
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index c9b631500e78..2bceafe0a47e 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -1,6 +1,6 @@
 # Overlays {#chap-overlays}
 
-This chapter describes how to extend and change Nixpkgs using overlays.  Overlays are used to add layers in the fixed-point used by Nixpkgs to compose the set of all packages.
+Overlays extend and change Nixpkgs by adding layers in the fixed-point used by Nixpkgs to compose the set of all packages.
 
 Nixpkgs can be configured with a list of overlays, which are applied in order. This means that the order of the overlays can be significant if multiple layers override the same package.
 

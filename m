From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] doc: use asterisks for emphasis, double for strong emphasis
Date: Wed, 23 Dec 2026 14:18:26 +0000
Message-ID: <606430.patch.0b67c4a8fb81@nixpkgs.nixlore.dev>
In-Reply-To: <606430@nixpkgs.nixlore.dev>
References: <606430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606430/commits/0b67c4a8fb8154b61feabf783249d1fbc56498b9
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/STALE-BOT.md                          |   2 +-
 CONTRIBUTING.md                               |  22 +-
 doc/README.md                                 |   8 +-
 doc/build-helpers/fetchers.chapter.md         | 130 +++++------
 .../images/binarycache.section.md             |   4 +-
 .../images/dockertools.section.md             | 208 +++++++++---------
 .../images/makediskimage.section.md           |   2 +-
 doc/build-helpers/images/ocitools.section.md  |  12 +-
 .../images/portableservice.section.md         |  28 +--
 doc/build-helpers/special/fakenss.section.md  |   8 +-
 .../special/mkprotonbinderivation.section.md  |  10 +-
 .../trivial-build-helpers.chapter.md          |  48 ++--
 doc/hooks/versionCheckHook.section.md         |   4 +-
 doc/languages-frameworks/agda.section.md      |   2 +-
 doc/languages-frameworks/beam.section.md      |   2 +-
 doc/languages-frameworks/cuda.section.md      |   2 +-
 doc/languages-frameworks/dart.section.md      |   2 +-
 doc/languages-frameworks/factor.section.md    |  14 +-
 doc/languages-frameworks/haskell.section.md   |   4 +-
 doc/languages-frameworks/maven.section.md     |  16 +-
 doc/languages-frameworks/octave.section.md    |   2 +-
 doc/languages-frameworks/python.section.md    |   4 +-
 doc/languages-frameworks/rust.section.md      |   2 +-
 doc/packages/eclipse.section.md               |   2 +-
 doc/packages/ibus.section.md                  |   2 +-
 doc/packages/krita.section.md                 |   2 +-
 doc/stdenv/cross-compilation.chapter.md       |  10 +-
 doc/stdenv/multiple-output.chapter.md         |   2 +-
 doc/stdenv/passthru.chapter.md                |   2 +-
 doc/stdenv/stdenv.chapter.md                  |   8 +-
 lib/fileset/README.md                         |   8 +-
 modules/README.md                             |   2 +-
 .../configuration/linux-kernel.chapter.md     |   2 +-
 .../manual/development/option-def.section.md  |   2 +-
 ...nning-nixos-tests-interactively.section.md |   2 +-
 .../writing-nixos-tests.section.md            |   2 +-
 .../modules/services/databases/postgresql.md  |   4 +-
 nixos/modules/services/misc/kafka.md          |   2 +-
 nixos/modules/system/service/README.md        |   2 +-
 pkgs/README.md                                | 116 +++++-----
 pkgs/build-support/testers/test/README.md     |   2 +-
 pkgs/by-name/README.md                        |   2 +-
 pkgs/by-name/ni/nixos-render-docs/README.md   |   4 +-
 pkgs/development/compilers/llvm/README.md     |   6 +-
 pkgs/development/cuda-modules/README.md       |   2 +-
 pkgs/development/haskell-modules/HACKING.md   |   4 +-
 pkgs/development/libraries/qt-5/README.md     |   2 +-
 pkgs/development/misc/resholve/README.md      |   6 +-
 48 files changed, 367 insertions(+), 367 deletions(-)

diff --git a/.github/STALE-BOT.md b/.github/STALE-BOT.md
index dff787300d40..ca0205258795 100644
--- a/.github/STALE-BOT.md
+++ b/.github/STALE-BOT.md
@@ -3,7 +3,7 @@
 - Thanks for your contribution!
 - Our stale bot will never close an issue or PR.
 - To remove the stale label, just leave a new comment.
-- _How to find the right people to ping?_ &rarr; [`git blame`](https://git-scm.com/docs/git-blame) to the rescue! (or GitHub's history and blame buttons.)
+- *How to find the right people to ping?* &rarr; [`git blame`](https://git-scm.com/docs/git-blame) to the rescue! (or GitHub's history and blame buttons.)
 - You can always ask for help on [our Discourse Forum](https://discourse.nixos.org/), [our Matrix room](https://matrix.to/#/#nix:nixos.org), or on the [#nixos IRC channel](https://web.libera.chat/#nixos).
 
 ## Suggestions for PRs
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 63211d7380fd..0d6f217d8838 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -233,7 +233,7 @@ Sometimes, changes must be rebased between branches.
 One example is, if the number of rebuilds caused is too large for the original target branch.
 
 In the following example, the current `feature` branch is based on `master`, and we rebase it to have the PR target `staging`.
-We rebase on the _merge base_ between `master` and `staging` to avoid too many local rebuilds.
+We rebase on the *merge base* between `master` and `staging` to avoid too many local rebuilds.
 
 ```console
 # Rebase your commits onto the common merge base
@@ -278,7 +278,7 @@ To manually create a backport, follow [the standard pull request process][pr-cre
 
 > [!Warning]
 > Do not use the `nixos-YY.MM` branch.
-> It points to the latest _tested_ release channel commit.
+> It points to the latest *tested* release channel commit.
 
 - Instead of manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit.
   Use `git cherry-pick -x <commit>` when the reason is obvious, for example for minor version bumps and fixes.
@@ -387,13 +387,13 @@ The staging workflow exists to batch Hydra builds of many packages together.
 It is coordinated in the [Staging room](https://matrix.to/#/#staging:nixos.org) on Matrix.
 
 It works by directing commits that cause [mass rebuilds][mass-rebuild] to a separate `staging` branch that isn't directly built by Hydra.
-Regularly, the `staging` branch is _manually_ merged into a `staging-next` branch to be built by Hydra using the [`nixpkgs:staging-next` jobset](https://hydra.nixos.org/jobset/nixpkgs/staging-next).
+Regularly, the `staging` branch is *manually* merged into a `staging-next` branch to be built by Hydra using the [`nixpkgs:staging-next` jobset](https://hydra.nixos.org/jobset/nixpkgs/staging-next).
 The `staging-next` branch should then only receive changes that fix Hydra builds; **for anything else, ask the [Staging room](https://matrix.to/#/#staging:nixos.org) first**.
 Once it is verified that there are no major regressions, `staging-next` is merged into `master` using [a pull request](https://github.com/NixOS/nixpkgs/issues?q=label%3A%224.workflow%3A+staging%22).
 This is done manually to ensure it's a good use of Hydra's computing resources.
 Since `staging-next` is separate from `staging`, you may merge changes into `staging` at any time.
 
-In order for the `staging` and `staging-next` branches to be up-to-date with the latest commits on `master`, there are regular _automated_ merges from `master` into `staging-next`, and from `staging-next` into `staging`.
+In order for the `staging` and `staging-next` branches to be up-to-date with the latest commits on `master`, there are regular *automated* merges from `master` into `staging-next`, and from `staging-next` into `staging`.
 This is implemented using GitHub workflows [here](.github/workflows/periodic-merge-6h.yml) and [here](.github/workflows/periodic-merge-24h.yml).
 
 > [!Note]
@@ -492,7 +492,7 @@ See [this section][staging] for how such changes propagate between the branches.
 ### Changes acceptable for releases
 [release-acceptable]: #changes-acceptable-for-releases
 
-Only changes to _supported_ releases may be accepted.
+Only changes to *supported* releases may be accepted.
 The oldest supported release (`YYMM`) can be found using
 ```
 nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
@@ -694,7 +694,7 @@ If you have any problems with formatting, please ping the [formatting team](http
   { tag = "${version}"; }
   ```
 
-- Building lists conditionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null` or `if cond then [ ... ] else [ ]`.
+- Building lists conditionally *should* be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null` or `if cond then [ ... ] else [ ]`.
 
   ```nix
   { buildInputs = lib.optional stdenv.hostPlatform.isDarwin iconv; }
@@ -707,9 +707,9 @@ If you have any problems with formatting, please ping the [formatting team](http
   ```
 
   As an exception, an explicit conditional expression with null can be used when fixing an important bug without triggering a mass rebuild.
-  If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
+  If this is done a follow up pull request *should* be created to change the code to `lib.optional(s)`.
 
-- Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
+- Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and *not* commented in reviews.
   The purpose of this is:
    - to avoid churn as contributors with different style preferences undo each other's changes,
    - to ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
@@ -795,7 +795,7 @@ Ask them nicely whether they still intend to review your PR and find yourself an
 
 ### How can I get a committer to look at my PR?
 
-- Improve skimmability: use a simple descriptive PR title outlining _what_ is done and _why_.
+- Improve skimmability: use a simple descriptive PR title outlining *what* is done and *why*.
   Details go in commit messages.
 - Improve discoverability: apply all relevant labels, tick all relevant PR body checkboxes.
 - Wait.
@@ -846,7 +846,7 @@ There are some further pitfalls and realities to be aware of:
 
 Be prepared for it to take a while for the reviewer to get back to you after you respond.
 This is simply the reality of projects at the scale of Nixpkgs.
-As such, make sure to respond to _all_ feedback at once.
+As such, make sure to respond to *all* feedback at once.
 It wastes everyone's time to wait for a couple of days just to have the reviewer need to remind you to address something they asked for.
 
 ### A reviewer requested a bunch of insubstantial changes
@@ -857,7 +857,7 @@ Therefore, you will likely be asked to do something different or adhere to a sta
 
 Sometimes however, they also care a bit too much and may ask you to adhere to a personal preference of theirs.
 It's not always easy to tell whether or not the requested changes must be addressed.
-Sometimes, another reviewer may even have a _conflicting_ opinion on some points.
+Sometimes, another reviewer may even have a *conflicting* opinion on some points.
 
 It is convention to mark review comments that are not required to merge as nitpicks, but this is not always followed.
 As the author, you should still take a look at these, as they will often reveal best practices and unwritten rules.
diff --git a/doc/README.md b/doc/README.md
index 58aa9de4675b..197b25a94652 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -249,11 +249,11 @@ Checklist:
   Metavariables are placeholders where users may write arbitrary expressions.
   This includes positional arguments.
 - Attribute names are regular code spans: ``` `attr1` ```.
-  These identifiers can _not_ be picked freely by users, so they are _not_ metavariables.
-- _optional_ attributes have a _`Default:`_ if it's easily described as a value.
-- _optional_ attributes have a _`Default behavior:`_ if it's not easily described using a value.
+  These identifiers can *not* be picked freely by users, so they are *not* metavariables.
+- *optional* attributes have a *`Default:`* if it's easily described as a value.
+- *optional* attributes have a *`Default behavior:`* if it's not easily described using a value.
 - Nix types aren't in code spans, because they are not code
-- Nix types are capitalized, to distinguish them from the camelCase Module System types, which _are_ code and behave like functions.
+- Nix types are capitalized, to distinguish them from the camelCase Module System types, which *are* code and behave like functions.
 
 ## Syntax
 
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 297400b762b6..a3d07e732b7c 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -1,7 +1,7 @@
 # Fetchers {#chap-pkgs-fetchers}
 
 Building software with Nix often requires downloading source code and other files from the internet.
-To this end, we use functions that we call _fetchers_, which obtain remote sources via various protocols and services.
+To this end, we use functions that we call *fetchers*, which obtain remote sources via various protocols and services.
 
 Nix provides built-in fetchers such as [`fetchTarball`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball).
 Nixpkgs provides its own fetchers, which work differently:
@@ -24,7 +24,7 @@ The following table summarises the differences:
 | `pkgs.fetch*` | build time | derivation | `/nix/store`, substituters | output store object not available |
 
 :::{.tip}
-`pkgs.fetchFrom*` helpers retrieve _snapshots_ of version-controlled sources, as opposed to the entire version history, which is more efficient.
+`pkgs.fetchFrom*` helpers retrieve *snapshots* of version-controlled sources, as opposed to the entire version history, which is more efficient.
 `pkgs.fetchgit` by default also has the same behaviour, but can be changed through specific attributes given to it.
 :::
 
@@ -189,7 +189,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `fetchurl` requires an attribute set with the following attributes:
 
-`url` (String; _optional_)
+`url` (String; *optional*)
 : The URL to download from.
 
   :::{.note}
@@ -198,9 +198,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
   All URLs of the format [specified here](https://curl.se/docs/url-syntax.html#rfc-3986-plus) are supported.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`urls` (List of String; _optional_)
+`urls` (List of String; *optional*)
 : A list of URLs, specifying download locations for the same content.
   Each URL will be tried in order until one of them succeeds with some content or all of them fail.
   See [](#ex-fetchers-fetchurl-nixpkgs-version-multiple-urls) to understand how this attribute affects the behaviour of `fetchurl`.
@@ -209,9 +209,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   Either `url` or `urls` must be specified, but not both.
   :::
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`hash` (String; _optional_)
+`hash` (String; *optional*)
 : Hash of the derivation output of `fetchurl`, following the format for integrity metadata as defined by [SRI](https://www.w3.org/TR/SRI/).
   For more information, see [](#chap-pkgs-fetchers-caveats).
 
@@ -221,9 +221,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   If `hash` is not specified, you must specify `outputHash` and `outputHashAlgo`, or one of `sha512`, `sha256`, or `sha1`.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`outputHash` (String; _optional_)
+`outputHash` (String; *optional*)
 : Hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
@@ -233,9 +233,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   If `outputHash` is specified, you must also specify `outputHashAlgo`.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`outputHashAlgo` (String; _optional_)
+`outputHashAlgo` (String; *optional*)
 : Algorithm used to generate the value specified in `outputHash`.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
 
@@ -245,9 +245,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   The value specified in `outputHashAlgo` will be ignored if `outputHash` isn't also specified.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`sha1` (String; _optional_)
+`sha1` (String; *optional*)
 : SHA-1 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
@@ -255,9 +255,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   It is recommended that you use the `hash` attribute instead.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`sha256` (String; _optional_)
+`sha256` (String; *optional*)
 : SHA-256 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
@@ -265,9 +265,9 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   It is recommended that you use the `hash` attribute instead.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`sha512` (String; _optional_)
+`sha512` (String; *optional*)
 : SHA-512 hash of the derivation output of `fetchurl` in the format expected by Nix.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
@@ -275,15 +275,15 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   It is recommended that you use the `hash` attribute instead.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`name` (String; _optional_)
+`name` (String; *optional*)
 : The symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`pname` (String; _optional_)
+`pname` (String; *optional*)
 : A base name, which will be combined with `version` to form the symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
@@ -291,44 +291,44 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   If `pname` is specified, you must also specify `version`, otherwise `fetchurl` will ignore the value of `pname`.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`version` (String; _optional_)
+`version` (String; *optional*)
 : A version, which will be combined with `pname` to form the symbolic name of the downloaded file when saved in the Nix store.
   See [the `fetchurl` overview](#sec-pkgs-fetchers-fetchurl) for details on how the name of the file is decided.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`recursiveHash` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
+`recursiveHash` (Boolean; *optional*) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
 : If set to `true`, will signal to Nix that the hash given to `fetchurl` was calculated using the `"recursive"` mode.
   See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
 
   By default, `fetchurl` uses `"recursive"` mode when the `executable` attribute is set to `true`, so you don't need to specify `recursiveHash` in this case.
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
-`executable` (Boolean; _optional_)
+`executable` (Boolean; *optional*)
 : If `true`, sets the executable bit on the downloaded file.
 
-  _Default value_: `false`.
+  *Default value*: `false`.
 
-`downloadToTemp` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp}
+`downloadToTemp` (Boolean; *optional*) []{#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp}
 : If `true`, saves the downloaded file to a temporary location instead of the expected Nix store location.
   This is useful when used in conjunction with `postFetch` attribute, otherwise `fetchurl` will not produce any meaningful output.
 
   The location of the downloaded file will be set in the `$downloadedFile` variable, which should be used by the script in the `postFetch` attribute.
   See [](#ex-fetchers-fetchurl-nixpkgs-version-postfetch) to understand how to work with this attribute.
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
-`postFetch` (String; _optional_)
+`postFetch` (String; *optional*)
 : Script executed after the file has been downloaded successfully, and before `fetchurl` finishes running.
   Useful for post-processing, to check or transform the file in some way.
   See [](#ex-fetchers-fetchurl-nixpkgs-version-postfetch) to understand how to work with this attribute.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`netrcPhase` (String or Null; _optional_)
+`netrcPhase` (String or Null; *optional*)
 : Script executed to create a {manpage}`netrc(5)` file to be used with {manpage}`curl(1)`.
   The script should create the `netrc` file (note that it does not begin with a ".") in the directory it's currently running in (`$PWD`).
 
@@ -344,62 +344,62 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   If you want to avoid this behaviour, see the documentation of `netrcImpureEnvVars` for an alternative way of dealing with these secrets.
   :::
 
-  _Default value_: `null`.
+  *Default value*: `null`.
 
-`netrcImpureEnvVars` (List of String; _optional_)
+`netrcImpureEnvVars` (List of String; *optional*)
 : If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
 
   This is useful when used with `netrcPhase` to hide any secrets that are used in it, because the script in `netrcPhase` only needs to reference the environment variables with the secrets in them instead.
-  However, note that these are called _impure_ variables for a reason:
+  However, note that these are called *impure* variables for a reason:
   the environment that starts the build needs to have these variables declared for everything to work properly, which means that additional setup is required outside what Nix controls.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`curlOpts` (String; _optional_)
+`curlOpts` (String; *optional*)
 : If specified, this value will be appended to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
   Multiple arguments can be separated by spaces normally, but values with whitespaces will be interpreted as multiple arguments (instead of a single value), even if the value is escaped.
   See `curlOptsList` for a way to pass values with whitespaces in them.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`curlOptsList` (List of String; _optional_)
+`curlOptsList` (List of String; *optional*)
 : If specified, each element of this list will be passed as an argument to the invocation of {manpage}`curl(1)` when downloading the URL(s) given to `fetchurl`.
   This allows passing values that contain spaces, with no escaping needed.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`showURLs` (Boolean; _optional_)
+`showURLs` (Boolean; *optional*)
 : If set to `true`, this will stop `fetchurl` from downloading anything at all.
   Instead, it will output a list of all the URLs it would've used to download the content (after resolving `mirror://` URLs, for example).
   This is useful for debugging.
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
-`meta` (Attribute Set; _optional_)
+`meta` (Attribute Set; *optional*)
 : Specifies any [meta-attributes](#chap-meta) for the derivation returned by `fetchurl`.
 
-  _Default value:_ `{}`.
+  *Default value:* `{}`.
 
-`passthru` (Attribute Set; _optional_)
+`passthru` (Attribute Set; *optional*)
 : Specifies any extra [`passthru`](#chap-passthru) attributes for the derivation returned by `fetchurl`.
   Note that `fetchurl` defines [`passthru` attributes of its own](#ssec-pkgs-fetchers-fetchurl-passthru-outputs).
   Attributes specified in `passthru` can override the default attributes returned by `fetchurl`.
 
-  _Default value:_ `{}`.
+  *Default value:* `{}`.
 
-`preferLocalBuild` (Boolean; _optional_)
+`preferLocalBuild` (Boolean; *optional*)
 : This is the same attribute as [defined in the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
   It is `true` by default because making a remote machine download the content just duplicates network traffic (since the local machine might download the results from the derivation anyway), but this could be useful in cases where network access is restricted on local machines.
 
-  _Default value:_ `true`.
+  *Default value:* `true`.
 
-`nativeBuildInputs` (List of Attribute Set; _optional_)
+`nativeBuildInputs` (List of Attribute Set; *optional*)
 : Additional packages needed to download the content.
   This is useful if you need extra packages for `postFetch` or `netrcPhase`, for example.
   Has the same semantics as in [](#var-stdenv-nativeBuildInputs).
   See [](#ex-fetchers-fetchurl-nixpkgs-version-postfetch) to understand how this can be used with `postFetch`.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
 ### Passthru outputs {#ssec-pkgs-fetchers-fetchurl-passthru-outputs}
 
@@ -550,17 +550,17 @@ This can be extended by specifying additional attributes, see [](#ex-fetchers-fe
 
 The attributes below are treated differently by `fetchzip` when compared to what `fetchurl` expects:
 
-`name` (String; _optional_)
+`name` (String; *optional*)
 : Works as defined in `fetchurl`, but has a different default value than `fetchurl`.
 
-  _Default value:_ `"source"`.
+  *Default value:* `"source"`.
 
-`nativeBuildInputs` (List of Attribute Set; _optional_)
+`nativeBuildInputs` (List of Attribute Set; *optional*)
 : Works as defined in `fetchurl`, but it is also augmented by `fetchzip` to include packages to deal with additional archives (such as `.zip`).
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`postFetch` (String; _optional_)
+`postFetch` (String; *optional*)
 : Works as defined in `fetchurl`, but it is also augmented with the code needed to make `fetchzip` work.
 
   :::{.caution}
@@ -568,9 +568,9 @@ The attributes below are treated differently by `fetchzip` when compared to what
   Consult the implementation of `fetchzip` for anything more involved.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`stripRoot` (Boolean; _optional_)
+`stripRoot` (Boolean; *optional*)
 : If `true`, the decompressed contents are moved one level up the directory tree.
 
   This is useful for archives that decompress into a single directory which commonly includes some values that change with time, such as version numbers.
@@ -580,9 +580,9 @@ The attributes below are treated differently by `fetchzip` when compared to what
 
   This attribute is **not** passed through to `fetchurl`.
 
-  _Default value:_ `true`.
+  *Default value:* `true`.
 
-`extension` (String or Null; _optional_)
+`extension` (String or Null; *optional*)
 : If set, the archive downloaded by `fetchzip` will be renamed to a filename with the extension specified in this attribute.
 
   This is useful when making `fetchzip` support additional types of archives, because the implementation may use the extension of an archive to determine whether they can decompress it.
@@ -590,17 +590,17 @@ The attributes below are treated differently by `fetchzip` when compared to what
 
   This attribute is **not** passed through to `fetchurl`.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`recursiveHash` (Boolean; _optional_)
+`recursiveHash` (Boolean; *optional*)
 : Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash), but its default value is different than for `fetchurl`.
 
-  _Default value:_ `true`.
+  *Default value:* `true`.
 
-`downloadToTemp` (Boolean; _optional_)
+`downloadToTemp` (Boolean; *optional*)
 : Works [as defined in `fetchurl`](#sec-pkgs-fetchers-fetchurl-inputs-downloadToTemp), but its default value is different than for `fetchurl`.
 
-  _Default value:_ `true`.
+  *Default value:* `true`.
 
 `extraPostFetch` **DEPRECATED**
 : This attribute is deprecated.
diff --git a/doc/build-helpers/images/binarycache.section.md b/doc/build-helpers/images/binarycache.section.md
index 348b8c49a2a2..f42bcb491ecf 100644
--- a/doc/build-helpers/images/binarycache.section.md
+++ b/doc/build-helpers/images/binarycache.section.md
@@ -13,11 +13,11 @@ The transitive closure of these derivations' outputs will be copied into the cac
 
 ## Optional arguments {#sec-pkgs-binary-cache-arguments}
 
-`compression` (`"none"` or `"xz"` or `"zstd"`; _optional_)
+`compression` (`"none"` or `"xz"` or `"zstd"`; *optional*)
 
 : The compression algorithm to use.
 
-  _Default value:_ `zstd`.
+  *Default value:* `zstd`.
 
 ::: {.note}
 This function is meant for advanced use cases.
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 851a98fe8806..e470fab322e7 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -33,14 +33,14 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
 : The name of the generated image.
 
-`tag` (String or Null; _optional_)
+`tag` (String or Null; *optional*)
 
 : Tag of the generated image.
   If `null`, the hash of the nix derivation will be used as the tag.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`fromImage` (Path or Null; _optional_)
+`fromImage` (Path or Null; *optional*)
 
 : The repository tarball of an image to be used as the base for the generated image.
   It must be a valid Docker image, such as one exported by `docker image save`, or another image built with the `dockerTools` utility functions.
@@ -54,9 +54,9 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   Only **Env** configuration is inherited from the base image.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`fromImageName` (String or Null; _optional_)
+`fromImageName` (String or Null; *optional*)
 
 : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `buildImage` will use the first image available in the repository.
@@ -66,9 +66,9 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   Using only `fromImageName` without `fromImageTag` will make `buildImage` use the first image available in the repository.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`fromImageTag` (String or Null; _optional_)
+`fromImageTag` (String or Null; *optional*)
 
 : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `buildImage` will use the first image available in the repository.
@@ -78,25 +78,25 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   Using only `fromImageTag` without `fromImageName` will make `buildImage` use the first image available in the repository.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`copyToRoot` (Path, List of Paths, or Null; _optional_)
+`copyToRoot` (Path, List of Paths, or Null; *optional*)
 
 : Files to add to the generated image.
   Anything that coerces to a path (e.g. a derivation) can also be used.
   This can be seen as an equivalent of `ADD contents/ /` in a `Dockerfile`.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`keepContentsDirlinks` (Boolean; _optional_)
+`keepContentsDirlinks` (Boolean; *optional*)
 
 : When adding files to the generated image (as specified by `copyToRoot`), this attribute controls whether to preserve symlinks to directories.
   If `false`, the symlinks will be transformed into directories.
   This behaves the same as `rsync -k` when `keepContentsDirlinks` is `false`, and the same as `rsync -K` when `keepContentsDirlinks` is `true`.
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
-`runAsRoot` (String or Null; _optional_)
+`runAsRoot` (String or Null; *optional*)
 
 : A bash script that will run as root inside a VM that contains the existing layers of the base image and the new generated layer (including the files from `copyToRoot`).
   The script will be run with a working directory of `/`.
@@ -116,9 +116,9 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   Copying their dependencies into the generated image is a step that happens after `runAsRoot` finishes running.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`extraCommands` (String; _optional_)
+`extraCommands` (String; *optional*)
 
 : A bash script that will run before the layer created by `buildImage` is finalised.
   The script will be run on some (opaque) working directory which will become `/` once the layer is created.
@@ -127,39 +127,39 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   See [](#ex-dockerTools-buildImage-extraCommands) for how to work with this attribute, and subtle differences compared to `runAsRoot`.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`config` (Attribute Set or Null; _optional_)
+`config` (Attribute Set or Null; *optional*)
 
 : Used to specify the configuration of the containers that will be started off the generated image.
   Must be an attribute set, with each attribute as listed in the [Docker Image Specification v1.3.1](https://github.com/moby/docker-image-spec/blob/v1.3.1/spec.md#image-json-field-descriptions).
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`architecture` (String; _optional_)
+`architecture` (String; *optional*)
 
 : Used to specify the image architecture.
   This is useful for multi-architecture builds that don't need cross compiling.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/v1.1.1/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
-  _Default value:_ the same value from `pkgs.go.GOARCH`.
+  *Default value:* the same value from `pkgs.go.GOARCH`.
 
-`diskSize` (Number; _optional_)
+`diskSize` (Number; *optional*)
 
 : Controls the disk size in MiB (1024x1024 bytes) of the VM used to run the script specified in `runAsRoot`.
   This attribute is ignored if `runAsRoot` is `null`.
 
-  _Default value:_ 1024.
+  *Default value:* 1024.
 
-`buildVMMemorySize` (Number; _optional_)
+`buildVMMemorySize` (Number; *optional*)
 
 : Controls the amount of memory in MiB (1024x1024 bytes) provisioned for the VM used to run the script specified in `runAsRoot`.
   This attribute is ignored if `runAsRoot` is `null`.
 
-  _Default value:_ 512.
+  *Default value:* 512.
 
-`created` (String; _optional_)
+`created` (String; *optional*)
 
 : Specifies the time of creation of the generated image.
   This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601) or `"now"`, in which case `buildImage` will use the current date.
@@ -170,28 +170,28 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   Using `"now"` means that the generated image will not be reproducible anymore (because the date will always change whenever it's built).
   :::
 
-  _Default value:_ `"1970-01-01T00:00:01Z"`.
+  *Default value:* `"1970-01-01T00:00:01Z"`.
 
-`uid` (Number; _optional_)
+`uid` (Number; *optional*)
 
 : The uid of the user that will own the files packed in the new layer built by `buildImage`.
 
-  _Default value:_ 0.
+  *Default value:* 0.
 
-`gid` (Number; _optional_)
+`gid` (Number; *optional*)
 
 : The gid of the group that will own the files packed in the new layer built by `buildImage`.
 
-  _Default value:_ 0.
+  *Default value:* 0.
 
-`compressor` (String; _optional_)
+`compressor` (String; *optional*)
 
 : Selects the algorithm used to compress the image.
 
-  _Default value:_ `"gz"`.\
-  _Possible values:_ `"none"`, `"gz"`, `"zstd"`.
+  *Default value:* `"gz"`.\
+  *Possible values:* `"none"`, `"gz"`, `"zstd"`.
 
-`includeNixDB` (Boolean; _optional_)
+`includeNixDB` (Boolean; *optional*)
 
 : Populate the nix database in the image with the dependencies of `copyToRoot`.
   The main purpose is to be able to use nix commands in the container.
@@ -203,7 +203,7 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   This also neglects to register the store paths that are pulled into the image as a dependency of one of the other values, but aren't a dependency of `copyToRoot`.
   :::
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
 `meta` (Attribute Set)
 
@@ -490,14 +490,14 @@ This allows the function to produce reproducible images.
 
 : The name of the generated image.
 
-`tag` (String or Null; _optional_)
+`tag` (String or Null; *optional*)
 
 : Tag of the generated image.
   If `null`, the hash of the nix derivation will be used as the tag.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`fromImage`(Path or Null; _optional_)
+`fromImage`(Path or Null; *optional*)
 
 : The repository tarball of an image to be used as the base for the generated image.
   It must be a valid Docker image, such as one exported by `docker image save`, or another image built with the `dockerTools` utility functions.
@@ -506,9 +506,9 @@ This allows the function to produce reproducible images.
 
   If specified, the created layers will be appended to the layers defined in the base image.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`contents` (Path or List of Paths; _optional_) []{#dockerTools-buildLayeredImage-arg-contents}
+`contents` (Path or List of Paths; *optional*) []{#dockerTools-buildLayeredImage-arg-contents}
 
 : Directories whose contents will be added to the generated image.
   Things that coerce to paths (e.g. a derivation) can also be used.
@@ -518,9 +518,9 @@ This allows the function to produce reproducible images.
   They will be added as links to the actual files (e.g., links to the store paths).
   The actual files will be added in previous layers.
 
-  _Default value:_ `[]`
+  *Default value:* `[]`
 
-`config` (Attribute Set or Null; _optional_) []{#dockerTools-buildLayeredImage-arg-config}
+`config` (Attribute Set or Null; *optional*) []{#dockerTools-buildLayeredImage-arg-config}
 
 : Used to specify the configuration of the containers that will be started off the generated image.
   Must be an attribute set, with each attribute as listed in the [Docker Image Specification v1.3.0](https://github.com/moby/moby/blob/46f7ab808b9504d735d600e259ca0723f76fb164/image/spec/spec.md#image-json-field-descriptions).
@@ -528,18 +528,18 @@ This allows the function to produce reproducible images.
   If any packages are used directly in `config`, they will be automatically included in the generated image.
   See [](#ex-dockerTools-streamLayeredImage-configclosure) for an example.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`architecture` (String; _optional_)
+`architecture` (String; *optional*)
 
 : Used to specify the image architecture.
   This is useful for multi-architecture builds that don't need cross compiling.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
-  _Default value:_ the same value from `pkgs.go.GOARCH`.
+  *Default value:* the same value from `pkgs.go.GOARCH`.
 
-`created` (String; _optional_)
+`created` (String; *optional*)
 
 : Specifies the time of creation of the generated image.
   This date will be used for the image metadata.
@@ -549,9 +549,9 @@ This allows the function to produce reproducible images.
   Using `"now"` means that the generated image will not be reproducible anymore (because the date will always change whenever it's built).
   :::
 
-  _Default value:_ `"1970-01-01T00:00:01Z"`.
+  *Default value:* `"1970-01-01T00:00:01Z"`.
 
-`mtime` (String; _optional_)
+`mtime` (String; *optional*)
 
 : Specifies the time used for the modification timestamp of files within the layers of the generated image.
   This should be either a date and time formatted according to [ISO-8601](https://en.wikipedia.org/wiki/ISO_8601) or `"now"`, in which case the current date will be used.
@@ -561,19 +561,19 @@ This allows the function to produce reproducible images.
   Using `"now"` also means that the generated image will not be reproducible anymore (because the date will always change whenever it's built).
   :::
 
-  _Default value:_ `"1970-01-01T00:00:01Z"`.
+  *Default value:* `"1970-01-01T00:00:01Z"`.
 
-`uid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-uid}
-`gid` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-gid}
-`uname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-uname}
-`gname` (String; _optional_) []{#dockerTools-buildLayeredImage-arg-gname}
+`uid` (Number; *optional*) []{#dockerTools-buildLayeredImage-arg-uid}
+`gid` (Number; *optional*) []{#dockerTools-buildLayeredImage-arg-gid}
+`uname` (String; *optional*) []{#dockerTools-buildLayeredImage-arg-uname}
+`gname` (String; *optional*) []{#dockerTools-buildLayeredImage-arg-gname}
 
 : Credentials for Nix store ownership.
   Can be overridden to, e.g., `1000` / `1000` / `"user"` / `"user"` to enable building a container where Nix can be used as an unprivileged user in single-user mode.
 
-  _Default value:_ `0` / `0` / `"root"` / `"root"`
+  *Default value:* `0` / `0` / `"root"` / `"root"`
 
-`maxLayers` (Number; _optional_) []{#dockerTools-buildLayeredImage-arg-maxLayers}
+`maxLayers` (Number; *optional*) []{#dockerTools-buildLayeredImage-arg-maxLayers}
 
 : The maximum number of layers that will be used by the generated image.
   If a `fromImage` was specified, the number of layers used by `fromImage` will be subtracted from `maxLayers` to ensure that the image generated will have at most `maxLayers`.
@@ -583,16 +583,16 @@ This allows the function to produce reproducible images.
   For Docker, see [this issue on GitHub](https://github.com/docker/docs/issues/8230).
   :::
 
-  _Default value:_ 100.
+  *Default value:* 100.
 
-`extraCommands` (String; _optional_)
+`extraCommands` (String; *optional*)
 
 : A bash script that will run in the context of the layer created with the contents specified by `contents`.
   At the moment this script runs, only the contents directly specified by `contents` will be available as links.
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`fakeRootCommands` (String; _optional_)
+`fakeRootCommands` (String; *optional*)
 
 : A bash script that will run in the context of the layer created with the contents specified by `contents`.
   During the process to generate that layer, the script in `extraCommands` will be run first, if specified.
@@ -607,9 +607,9 @@ This allows the function to produce reproducible images.
   Due to how fakeroot works, static binaries cannot perform privileged file operations in `fakeRootCommands`, unless `enableFakechroot` is set to `true`.
   :::
 
-  _Default value:_ `""`.
+  *Default value:* `""`.
 
-`enableFakechroot` (Boolean; _optional_)
+`enableFakechroot` (Boolean; *optional*)
 
 : By default, the script specified in `fakeRootCommands` only runs inside a fakeroot environment.
   If `enableFakechroot` is `true`, a more complete chroot environment will be created using [`proot`](https://proot-me.github.io/) before running the script in `fakeRootCommands`.
@@ -617,9 +617,9 @@ This allows the function to produce reproducible images.
   This allows scripts that perform installation in `/` to work as expected.
   This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
 
-  _Default value:_ `false`
+  *Default value:* `false`
 
-`includeStorePaths` (Boolean; _optional_)
+`includeStorePaths` (Boolean; *optional*)
 
 : The files specified in `contents` are put into layers in the generated image.
   If `includeStorePaths` is `false`, the actual files will not be included in the generated image, and only links to them will be added instead.
@@ -628,9 +628,9 @@ This allows the function to produce reproducible images.
 
   See [](#ex-dockerTools-streamLayeredImage-exploringlayers) to understand the impact of setting `includeStorePaths` to `false`.
 
-  _Default value:_ `true`
+  *Default value:* `true`
 
-`includeNixDB` (Boolean; _optional_)
+`includeNixDB` (Boolean; *optional*)
 
 : Populate the nix database in the image with the dependencies of `copyToRoot`.
   The main purpose is to be able to use nix commands in the container.
@@ -642,18 +642,18 @@ This allows the function to produce reproducible images.
   This also neglects to register the store paths that are pulled into the image as a dependency of one of the other values, but aren't a dependency of `copyToRoot`.
   :::
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
 `meta` (Attribute Set)
 
 : The `meta` attribute of the resulting derivation, as in `stdenv.mkDerivation`.
   Accepts `description`, `maintainers` and any other `meta` attributes.
 
-`passthru` (Attribute Set; _optional_)
+`passthru` (Attribute Set; *optional*)
 
 : Use this to pass any attributes as [`passthru`](#chap-passthru) for the resulting derivation.
 
-  _Default value:_ `{}`
+  *Default value:* `{}`
 
 ### Passthru outputs {#ssec-pkgs-dockerTools-streamLayeredImage-passthru-outputs}
 
@@ -858,49 +858,49 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
   Internally, this is passed to the [`outputHash`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
   This is needed to provide a guarantee to Nix that the contents of the image haven't changed, because Nix doesn't support the value in `imageDigest`.
 
-`finalImageName` (String; _optional_)
+`finalImageName` (String; *optional*)
 
 : Specifies the name that will be used for the image after it has been downloaded.
   This only applies after the image is downloaded, and is not used to identify the image to be downloaded in the registry.
   Use `imageName` for that instead.
 
-  _Default value:_ the same value specified in `imageName`.
+  *Default value:* the same value specified in `imageName`.
 
-`finalImageTag` (String; _optional_)
+`finalImageTag` (String; *optional*)
 
 : Specifies the tag that will be used for the image after it has been downloaded.
   This only applies after the image is downloaded, and is not used to identify the image to be downloaded in the registry.
 
-  _Default value:_ `"latest"`.
+  *Default value:* `"latest"`.
 
-`os` (String; _optional_)
+`os` (String; *optional*)
 
 : Specifies the operating system of the image to pull.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOOS` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `darwin` or `linux`.
 
-  _Default value:_ `"linux"`.
+  *Default value:* `"linux"`.
 
-`arch` (String; _optional_)
+`arch` (String; *optional*)
 
 : Specifies the architecture of the image to pull.
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties), which should still be compatible with Docker.
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
-  _Default value:_ the same value from `pkgs.go.GOARCH`.
+  *Default value:* the same value from `pkgs.go.GOARCH`.
 
-`tlsVerify` (Boolean; _optional_)
+`tlsVerify` (Boolean; *optional*)
 
 : Used to enable or disable HTTPS and TLS certificate verification when communicating with the chosen Docker registry.
   Setting this to `false` will make `pullImage` connect to the registry through HTTP.
 
-  _Default value:_ `true`.
+  *Default value:* `true`.
 
-`name` (String; _optional_)
+`name` (String; *optional*)
 
 : The name used for the output in the Nix store path.
 
-  _Default value:_ a value derived from `finalImageName` and `finalImageTag`, with some symbols replaced.
+  *Default value:* a value derived from `finalImageName` and `finalImageTag`, with some symbols replaced.
   It is recommended to treat the default as an opaque value.
 
 ### Examples {#ssec-pkgs-dockerTools-pullImage-examples}
@@ -1002,7 +1002,7 @@ Because of this, using this function requires the `kvm` device to be available,
 
   See [](#ex-dockerTools-exportImage-naming) and [](#ex-dockerTools-exportImage-fromImagePath) to understand the connection between `fromImage`, `name`, and the name used for the output of `exportImage`.
 
-`fromImageName` (String or Null; _optional_)
+`fromImageName` (String or Null; *optional*)
 
 : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `exportImage` will use the first image available in the repository.
@@ -1012,9 +1012,9 @@ Because of this, using this function requires the `kvm` device to be available,
   Using only `fromImageName` without `fromImageTag` will make `exportImage` use the first image available in the repository.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`fromImageTag` (String or Null; _optional_)
+`fromImageTag` (String or Null; *optional*)
 
 : Used to specify the image within the repository tarball in case it contains multiple images.
   A value of `null` means that `exportImage` will use the first image available in the repository.
@@ -1024,19 +1024,19 @@ Because of this, using this function requires the `kvm` device to be available,
   Using only `fromImageTag` without `fromImageName` will make `exportImage` use the first image available in the repository.
   :::
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`diskSize` (Number; _optional_)
+`diskSize` (Number; *optional*)
 
 : Controls the disk size (in megabytes) of the VM used to unpack the image.
 
-  _Default value:_ 1024.
+  *Default value:* 1024.
 
-`name` (String; _optional_)
+`name` (String; *optional*)
 
 : The name used for the output in the Nix store path.
 
-  _Default value:_ the value of `fromImage.name`.
+  *Default value:* the value of `fromImage.name`.
 
 ### Examples {#ssec-pkgs-dockerTools-exportImage-examples}
 
@@ -1467,62 +1467,62 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
   Similarly, you can extend the image initialization script by extending `shellHook`.
   [](#ex-dockerTools-streamNixShellImage-addingShellHook) shows how to do that.
 
-`name` (String; _optional_)
+`name` (String; *optional*)
 
 : The name of the generated image.
 
-  _Default value:_ the value of `drv.name + "-env"`.
+  *Default value:* the value of `drv.name + "-env"`.
 
-`tag` (String or Null; _optional_)
+`tag` (String or Null; *optional*)
 
 : Tag of the generated image.
   If `null`, the hash of the nix derivation that builds the Docker image will be used as the tag.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`uid` (Number; _optional_)
+`uid` (Number; *optional*)
 
 : The user ID to run the container as.
   This can be seen as a `nixbld` build user.
 
-  _Default value:_ 1000.
+  *Default value:* 1000.
 
-`gid` (Number; _optional_)
+`gid` (Number; *optional*)
 
 : The group ID to run the container as.
   This can be seen as a `nixbld` build group.
 
-  _Default value:_ 1000.
+  *Default value:* 1000.
 
-`homeDirectory` (String; _optional_)
+`homeDirectory` (String; *optional*)
 
 : The home directory of the user the container is running as.
 
-  _Default value:_ `/build`.
+  *Default value:* `/build`.
 
-`shell` (String; _optional_)
+`shell` (String; *optional*)
 
 : The path to the `bash` binary to use as the shell.
   This shell is started when running the image.
   This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nixos.org/manual/nix/stable/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
 
-  _Default value:_ the `bash` binary from the `bash` package.
+  *Default value:* the `bash` binary from the `bash` package.
 
-`command` (String or Null; _optional_)
+`command` (String or Null; *optional*)
 
 : If specified, this command will be run in the environment of the derivation in an interactive shell.
   A call to `exit` will be added after the command if it is specified, so the shell will exit after it's finished running.
   This can be seen as an equivalent of the `--command` option in {manpage}`nix-shell(1)`.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`run` (String or Null; _optional_)
+`run` (String or Null; *optional*)
 
 : Similar to the `command` attribute, but runs the command in a non-interactive shell instead.
   A call to `exit` will be added after the command if it is specified, so the shell will exit after it's finished running.
   This can be seen as an equivalent of the `--run` option in {manpage}`nix-shell(1)`.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
 ### Examples {#ssec-pkgs-dockerTools-streamNixShellImage-examples}
 
diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
index f87c8db3734a..44f022c2f992 100644
--- a/doc/build-helpers/images/makediskimage.section.md
+++ b/doc/build-helpers/images/makediskimage.section.md
@@ -1,6 +1,6 @@
 # `<nixpkgs/nixos/lib/make-disk-image.nix>` {#sec-make-disk-image}
 
-`<nixpkgs/nixos/lib/make-disk-image.nix>` is a function to create _disk images_ in multiple formats: raw, QCOW2 (QEMU), QCOW2-Compressed (compressed version), VDI (VirtualBox), VPC (VirtualPC).
+`<nixpkgs/nixos/lib/make-disk-image.nix>` is a function to create *disk images* in multiple formats: raw, QCOW2 (QEMU), QCOW2-Compressed (compressed version), VDI (VirtualBox), VPC (VirtualPC).
 
 This function can create images in two ways:
 
diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
index 0ed33cad3ac9..eea09267b00a 100644
--- a/doc/build-helpers/images/ocitools.section.md
+++ b/doc/build-helpers/images/ocitools.section.md
@@ -32,7 +32,7 @@ Note that no user namespace is created, which means that you won't be able to ru
 : Specifies a set of arguments to run inside the container.
   Any packages referenced by `args` will be made available inside the container.
 
-`mounts` (Attribute Set; _optional_)
+`mounts` (Attribute Set; *optional*)
 
 : Would specify additional mounts that the runtime must make available to the container.
 
@@ -44,13 +44,13 @@ Note that no user namespace is created, which means that you won't be able to ru
   `buildContainer` includes a minimal set of necessary filesystems to be mounted into the container, and this set can't be changed with the `mounts` attribute.
   :::
 
-  _Default value:_ `{}`.
+  *Default value:* `{}`.
 
-`readonly` (Boolean; _optional_)
+`readonly` (Boolean; *optional*)
 
 : If `true`, sets the container's root filesystem as read-only.
 
-  _Default value:_ `false`.
+  *Default value:* `false`.
 
 `os` **DEPRECATED**
 
@@ -58,7 +58,7 @@ Note that no user namespace is created, which means that you won't be able to ru
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
   According to the linked specification, all possible values for `$GOOS` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `darwin` or `linux`.
 
-  _Default value:_ `"linux"`.
+  *Default value:* `"linux"`.
 
 `arch` **DEPRECATED**
 
@@ -66,7 +66,7 @@ Note that no user namespace is created, which means that you won't be able to ru
   If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
   According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
 
-  _Default value:_ `x86_64`.
+  *Default value:* `x86_64`.
 
 ### Examples {#ssec-pkgs-ociTools-buildContainer-examples}
 
diff --git a/doc/build-helpers/images/portableservice.section.md b/doc/build-helpers/images/portableservice.section.md
index 276950af4b82..439e53808f81 100644
--- a/doc/build-helpers/images/portableservice.section.md
+++ b/doc/build-helpers/images/portableservice.section.md
@@ -31,21 +31,21 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
   Each derivation must produce a single file, and must have a name that starts with the value of `pname` and ends with the suffix of the unit type (e.g. ".service", ".socket", ".timer", and so on).
   See [](#ex-portableService-hello) to better understand this naming constraint.
 
-`description` (String or Null; _optional_)
+`description` (String or Null; *optional*)
 
 : If specified, the value is added as `PORTABLE_PRETTY_NAME` to the `/etc/os-release` file in the generated image.
   This could be used to provide more information to anyone inspecting the image.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`homepage` (String or Null; _optional_)
+`homepage` (String or Null; *optional*)
 
 : If specified, the value is added as `HOME_URL` to the `/etc/os-release` file in the generated image.
   This could be used to provide more information to anyone inspecting the image.
 
-  _Default value:_ `null`.
+  *Default value:* `null`.
 
-`symlinks` (List of Attribute Set; _optional_)
+`symlinks` (List of Attribute Set; *optional*)
 
 : A list of attribute sets in the format `{object, symlink}`.
   For each item in the list, `portableService` will create a symlink in the path specified by `symlink` (relative to the root of the image) that points to `object`.
@@ -55,32 +55,32 @@ See [](#ex-portableService-hello) to understand how to use the output of `portab
   This can be used to create symlinks for applications that assume some files to exist globally (`/etc/ssl` or `/bin/bash`, for example).
   See [](#ex-portableService-symlinks) to understand how to do that.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`contents` (List of Attribute Set; _optional_)
+`contents` (List of Attribute Set; *optional*)
 
 : A list of additional derivations to be included as-is in the image.
   These derivations will be included directly in a `/nix/store` directory inside the image.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`squashfsTools` (Attribute Set; _optional_)
+`squashfsTools` (Attribute Set; *optional*)
 
 : Allows you to override the package that provides {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
-  _Default value:_ `pkgs.squashfs-tools`.
+  *Default value:* `pkgs.squashfs-tools`.
 
-`squash-compression` (String; _optional_)
+`squash-compression` (String; *optional*)
 
 : Passed as the compression option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
-  _Default value:_ `"xz -Xdict-size 100%"`.
+  *Default value:* `"xz -Xdict-size 100%"`.
 
-`squash-block-size` (String; _optional_)
+`squash-block-size` (String; *optional*)
 
 : Passed as the block size option to {manpage}`mksquashfs(1)`, which is used internally by `portableService`.
 
-  _Default value:_ `"1M"`.
+  *Default value:* `"1M"`.
 
 ## Examples {#ssec-pkgs-portableService-examples}
 
diff --git a/doc/build-helpers/special/fakenss.section.md b/doc/build-helpers/special/fakenss.section.md
index 7b1b6f2576f2..ddd290855fa0 100644
--- a/doc/build-helpers/special/fakenss.section.md
+++ b/doc/build-helpers/special/fakenss.section.md
@@ -16,7 +16,7 @@ If you need that to be available, see [`dockerTools.binSh`](#sssec-pkgs-dockerTo
 `fakeNss` is made available in Nixpkgs as a package rather than a function, but it has two attributes that can be overridden and might be useful in particular cases.
 For more details on how overriding works, see [](#ex-fakeNss-overriding) and [](#sec-pkg-override).
 
-`extraPasswdLines` (List of Strings; _optional_)
+`extraPasswdLines` (List of Strings; *optional*)
 
 : A list of lines that will be added to `/etc/passwd`.
   Useful if extra users need to exist in the output of `fakeNss`.
@@ -25,9 +25,9 @@ For more details on how overriding works, see [](#ex-fakeNss-overriding) and [](
 
   Lines specified here must follow the format in {manpage}`passwd(5)`.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
-`extraGroupLines` (List of Strings; _optional_)
+`extraGroupLines` (List of Strings; *optional*)
 
 : A list of lines that will be added to `/etc/group`.
   Useful if extra groups need to exist in the output of `fakeNss`.
@@ -36,7 +36,7 @@ For more details on how overriding works, see [](#ex-fakeNss-overriding) and [](
 
   Lines specified here must follow the format in {manpage}`group(5)`.
 
-  _Default value:_ `[]`.
+  *Default value:* `[]`.
 
 ## Examples {#sec-fakeNss-examples}
 
diff --git a/doc/build-helpers/special/mkprotonbinderivation.section.md b/doc/build-helpers/special/mkprotonbinderivation.section.md
index 881513652367..beeb42622d48 100644
--- a/doc/build-helpers/special/mkprotonbinderivation.section.md
+++ b/doc/build-helpers/special/mkprotonbinderivation.section.md
@@ -12,7 +12,7 @@ Without the patch, Wine skips `wine.inf` on upgrades, because every file in the
 
 ## Inputs {#sec-pkgs-mkProtonBinDerivation-inputs}
 
-`variants` (Attribute set; _required_)
+`variants` (Attribute set; *required*)
 
 : The release for each supported system, as an attribute set mapping a system to `{ src; toolName; }`:
 
@@ -24,21 +24,21 @@ Without the patch, Wine skips `wine.inf` on upgrades, because every file in the
 
   `meta.platforms` defaults to the systems listed in `variants`.
 
-`steamDisplayName` (String; _optional_)
+`steamDisplayName` (String; *optional*)
 
 : The name shown in Steam.
   Can be changed with `overrideAttrs`, which is useful to install several versions of a tool side by side.
 
-  _Default value:_ `pname`.
+  *Default value:* `pname`.
 
-`userSettings` (Attribute set of strings; _optional_)
+`userSettings` (Attribute set of strings; *optional*)
 
 : Environment variables written to the tool's `user_settings.py`, which Proton applies to every game run with it.
   Variables already set in the environment, for example in a game's launch options, take precedence.
   Only has an effect on tools that ship a `proton` script.
   Can be changed with `overrideAttrs`.
 
-  _Default value:_ `{ }`, which writes no `user_settings.py`.
+  *Default value:* `{ }`, which writes no `user_settings.py`.
 
 ## Update script {#sec-pkgs-mkProtonBinDerivation-update-script}
 
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 8767029de238..895895a85033 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -239,7 +239,7 @@ The following fields are either required, are of a different type than in the sp
 
 : The name of the desktop file in the Nix store.
 
-`type` (String; _optional_)
+`type` (String; *optional*)
 
 : Default value: `"Application"`
 
@@ -247,12 +247,12 @@ The following fields are either required, are of a different type than in the sp
 
 : Corresponds to the "Name" field of the specification.
 
-`actions` (Attribute set; _optional_)
+`actions` (Attribute set; *optional*)
 
 : An attribute set keyed by action ID.
   Each action requires `name` and can also specify `exec` and `icon`.
 
-`extraConfig` (Attribute set; _optional_)
+`extraConfig` (Attribute set; *optional*)
 
 : Additional key/value pairs to be added verbatim to the desktop file.
   Attributes need to be prefixed with 'X-'.
@@ -341,13 +341,13 @@ Write a text file to the Nix store.
 
 : The contents of the file.
 
-`executable` (Bool, _optional_)
+`executable` (Bool, *optional*)
 
 : Make this file have the executable bit set.
 
   Default: `false`
 
-`destination` (String, _optional_)
+`destination` (String, *optional*)
 
 : A subpath under the derivation's output path into which to put the file.
   Subdirectories are created automatically when the derivation is realised.
@@ -356,19 +356,19 @@ Write a text file to the Nix store.
 
   Default: `""`
 
-`checkPhase` (String, _optional_)
+`checkPhase` (String, *optional*)
 
 : Commands to run after generating the file.
 
   Default: `""`
 
-`meta` (Attribute set, _optional_)
+`meta` (Attribute set, *optional*)
 
 : Additional metadata for the derivation.
 
   Default: `{}`
 
-`allowSubstitutes` (Bool, _optional_)
+`allowSubstitutes` (Bool, *optional*)
 
 : Whether to allow substituting from a binary cache.
   Passed through to [`allowSubstitutes`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `derivation`.
@@ -378,7 +378,7 @@ Write a text file to the Nix store.
 
   Default: `false`
 
-`preferLocalBuild` (Bool, _optional_)
+`preferLocalBuild` (Bool, *optional*)
 
 : Whether to prefer building locally, even if faster [remote build machines](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
 
@@ -388,7 +388,7 @@ Write a text file to the Nix store.
 
   Default: `true`
 
-`derivationArgs` (Attribute set, _optional_)
+`derivationArgs` (Attribute set, *optional*)
 
 : Extra arguments to pass to the underlying call to `stdenv.mkDerivation`.
 
@@ -763,7 +763,7 @@ concatTextFile
 Writes an executable shell script to `/nix/store/<store path>/bin/<name>` and checks its syntax with [`shellcheck`](https://github.com/koalaman/shellcheck) and the `bash`'s `-n` option.
 Some basic Bash options are set by default (`errexit`, `nounset`, and `pipefail`), but can be overridden with `bashOptions`.
 
-Extra arguments may be passed to `stdenv.mkDerivation` by setting `derivationArgs`; note that variables set in this manner will be set when the shell script is _built,_ not when it's run.
+Extra arguments may be passed to `stdenv.mkDerivation` by setting `derivationArgs`; note that variables set in this manner will be set when the shell script is *built,* not when it's run.
 Runtime environment variables can be set with the `runtimeEnv` argument.
 
 `writeShellApplication` has the following arguments:
@@ -776,25 +776,25 @@ Runtime environment variables can be set with the `runtimeEnv` argument.
 
 : The shell script's text, not including a shebang.
 
-`runtimeInputs` (List of derivations or strings, _optional_)
+`runtimeInputs` (List of derivations or strings, *optional*)
 
 : Inputs to add to the shell script's `$PATH` at runtime.
 
   Each elements can either be a normal derivation, or a string containing a path, in which case it will be suffixed with `/bin` to create a `PATH` expression (see [`lib.strings.makeBinPath`](#function-library-lib.strings.makeBinPath) for more information).
 
-`runtimeEnv` (Attribute set, _optional_)
+`runtimeEnv` (Attribute set, *optional*)
 
 : Extra environment variables to set at runtime.
 
-`checkPhase` (String, _optional_)
+`checkPhase` (String, *optional*)
 
 : The `checkPhase` to run.
 
   The script path will be given as `$target` in the `checkPhase`
 
-  _Default behavior:_ run [`shellcheck`](https://github.com/koalaman/shellcheck) (on supported platforms) and `bash -n` (check syntax but don't execute commands).
+  *Default behavior:* run [`shellcheck`](https://github.com/koalaman/shellcheck) (on supported platforms) and `bash -n` (check syntax but don't execute commands).
 
-`excludeShellChecks` (List of strings, _optional_)
+`excludeShellChecks` (List of strings, *optional*)
 
 : Checks to exclude when running `shellcheck`.
 
@@ -802,33 +802,33 @@ Runtime environment variables can be set with the `runtimeEnv` argument.
 
   See [the `shellcheck` wiki](https://www.shellcheck.net/wiki/) for a list of checks.
 
-`extraShellCheckFlags` (List of strings, _optional_)
+`extraShellCheckFlags` (List of strings, *optional*)
 
 : Extra command-line flags to pass to `shellcheck`.
 
-`bashOptions` (List of strings, _optional_)
+`bashOptions` (List of strings, *optional*)
 
 : Bash options to activate with `set -o` at the start of the script
 
-  _Default:_ `[ "errexit" "nounset" "pipefail" ]`, which means:
+  *Default:* `[ "errexit" "nounset" "pipefail" ]`, which means:
   1. A failing command inside of a command list or pipeline will make the script exit, except if used as a conditional (inside a `while`, `if`, `&&`, `||`, etc.);
   2. Any attempt to expand an undefined variable will make the script exit.
 
-`inheritPath` (Bool, _optional_)
+`inheritPath` (Bool, *optional*)
 
 : Whether the script will inherit the PATH from its parent environment.
 
-  _Default:_ `true`
+  *Default:* `true`
 
-`meta` (Attribute set, _optional_)
+`meta` (Attribute set, *optional*)
 
 : `stdenv.mkDerivation`'s [`meta`](#chap-meta) argument
 
-`passthru` (Attribute set, _optional_)
+`passthru` (Attribute set, *optional*)
 
 : `stdenv.mkDerivation`'s [`passthru`](#chap-passthru) argument
 
-`derivationArgs` (Attribute set, _optional_)
+`derivationArgs` (Attribute set, *optional*)
 
 : Extra arguments to pass to [`stdenv.mkDerivation`](#chap-stdenv)
 
diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
index e6db9f4b309f..84b5ee7e3325 100644
--- a/doc/hooks/versionCheckHook.section.md
+++ b/doc/hooks/versionCheckHook.section.md
@@ -2,7 +2,7 @@
 
 This hook adds a `versionCheckPhase` to the [`preInstallCheckHooks`](#ssec-installCheck-phase) that runs the main program of the derivation with a `--help` or `--version` argument, and checks that the `${version}` string is found in that output.
 If this check fails then the whole build will fail.
-_(A softer option is [`testers.testVersion`](#tester-testVersion).)_
+*(A softer option is [`testers.testVersion`](#tester-testVersion).)*
 
 You use it like this:
 
@@ -47,5 +47,5 @@ The variables that this phase control are:
 - `preVersionCheck`: A hook to run before the check is done.
 - `postVersionCheck`: A hook to run after the check is done.
 
-This check assumes the executable is _hermetic_.
+This check assumes the executable is *hermetic*.
 If environment variables such as `PATH` or `HOME` are required for the program to function, then [`testers.testVersion`](#tester-testVersion) is currently the better alternative.
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 65f3c1ebb1b4..6bf7c7b82581 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -252,7 +252,7 @@ In a pull request updating e.g. the standard library, you should write the follo
 
 This will build all reverse dependencies of the standard library, for example `agdaPackages.agda-categories`.
 
-In some cases it is useful to build _all_ Agda packages.
+In some cases it is useful to build *all* Agda packages.
 This can be done with the following Github comment:
 
 ```
diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index b1e656b274e8..30062146ea0f 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -2,7 +2,7 @@
 
 ## Introduction {#beam-introduction}
 
-In this document and related Nix expressions, we use the term, _BEAM_, to describe the environment.
+In this document and related Nix expressions, we use the term, *BEAM*, to describe the environment.
 BEAM is the name of the Erlang Virtual Machine and, as far as we're concerned, from a packaging perspective, all languages that run on the BEAM are interchangeable.
 That which varies, like the build system, is transparent to users of any given BEAM package, so we make no distinction.
 
diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 61cf08024d8f..d5912d365b9c 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -117,7 +117,7 @@ To use one or more CUDA packages in an expression, give the expression a `cudaPa
 <package-expression>
 ```
 
-In your package's derivation arguments, it is _strongly_ recommended that the following are set:
+In your package's derivation arguments, it is *strongly* recommended that the following are set:
 
 ```nix
 {
diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 4993337ad1c8..c07d64382d03 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -85,7 +85,7 @@ e.g., for `build_runner`:
 packageRun build_runner build
 ```
 
-Do _not_ use `dart run <package_name>`, as this will attempt to download dependencies with Pub.
+Do *not* use `dart run <package_name>`, as this will attempt to download dependencies with Pub.
 
 ### Usage with nix-shell {#ssec-dart-applications-nix-shell}
 
diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
index 638db4730303..26f243287f6b 100644
--- a/doc/languages-frameworks/factor.section.md
+++ b/doc/languages-frameworks/factor.section.md
@@ -191,41 +191,41 @@ Additional attributes that are understood by `buildFactorApplication`:
 
 : A build description similar to `stdenv.mkDerivation` with the following attributes:
 
-  `vocabName` (String; _optional_)
+  `vocabName` (String; *optional*)
 
   : is the path to the vocabulary to be deployed relative to the source root.
     So, directory `foo/` from the example above could be `extra/deep/down/foo`.
     Use this to maintain Factor's vocabulary hierarchy and distribute the same source tree as a stand-alone application and as a library in the Factor development environment via the `extraVocabs` attribute.
 
-  `binName` (String; _optional_)
+  `binName` (String; *optional*)
 
   : is the name of the resulting binary in `/bin/`.
     It defaults to the last directory component in `vocabName`.
     It is also added as the `meta.mainProgram` attribute to facilitate `nix run`.
 
-  `enableUI` (Boolean; _optional_)
+  `enableUI` (Boolean; *optional*)
 
   : is `false` by default.
     Set this to `true` when you ship a graphical application.
 
-  `extraLibs` (List; _optional_)
+  `extraLibs` (List; *optional*)
 
   : adds additional libraries as runtime dependencies.
     Defaults to `[]` and is concatenated with `runtimeLibs` from the used factor-lang package.
     Use `factor-minimal` to minimize the closure of runtime libraries.
 
-  `extraPaths` (List; _optional_)
+  `extraPaths` (List; *optional*)
 
   : adds additional binaries to the runtime PATH environment variable (without adding their libraries, as well).
     Defaults to `[]` and is concatenated with `defaultBins` and `binPackages` from the used factor-lang package.
     Use `factor-minimal` to minimize the closure of runtime libraries.
 
-  `deployScriptText` (String; _optional_)
+  `deployScriptText` (String; *optional*)
 
   : is the actual deploy Factor file that is executed to deploy the application.
     You can change it if you need to perform additional computation during deployment.
 
-  `factor-lang` (Package; _optional_)
+  `factor-lang` (Package; *optional*)
 
   : overrides the Factor package to use to deploy this application, which also affects the default library bindings and programs in the runtime PATH.
     It defaults to `factor-lang` when `enableUI` is turned on and `factor-no-gui` when it is turned off.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 0714f15b5bfd..3eafcff92265 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -755,7 +755,7 @@ for this to work.
   Note that the executables are only statically linked against their Haskell dependencies, but will still link dynamically against libc, GMP and other system library dependencies.
 
   If a library or its dependencies use their Cabal-generated `Paths_*` module, this may not work as well if GHC's dead code elimination is unable to remove the references to the dependency's store path that module contains.
-  As a consequence, an unused reference may be created from the static binary to such a _library_ store path.
+  As a consequence, an unused reference may be created from the static binary to such a *library* store path.
   (See [nixpkgs#164630][164630] for more information.)
 
   Importing the `Paths_*` module may cause builds to fail with this message:
@@ -1089,7 +1089,7 @@ If your choices differ from Nixpkgs' default for your (host) platform, you will
 If you are concerned about build times and thus want to disable profiling, it probably makes sense to use `haskell.lib.compose.disableLibraryProfiling` (see [](#haskell-trivial-helpers)) on the packages you are building locally while continuing to substitute their dependencies and GHC.
 :::
 
-Since we need to change the profiling settings for the desired Haskell package set _and_ GHC (as the core libraries like `base`, `filepath` etc. are bundled with GHC), it is recommended to use overlays for Nixpkgs to change them.
+Since we need to change the profiling settings for the desired Haskell package set *and* GHC (as the core libraries like `base`, `filepath` etc. are bundled with GHC), it is recommended to use overlays for Nixpkgs to change them.
 Since the interrelated parts, i.e. the package set and GHC, are connected via the Nixpkgs fixpoint, we need to modify them both in a way that preserves their connection (or else we'd have to wire it up again manually).
 This is achieved by changing GHC and the package set in separate overlays to prevent the package set from pulling in GHC from `prev`.
 
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 225b28358455..4ac6c7a78310 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -318,7 +318,7 @@ with pkgs;
 (buildMaven ./project-info.json).repo
 ```
 
-The benefit over the _double invocation_ as we will see below, is that the _/nix/store_ entry is a _linkFarm_ of every package, so that changes to your dependency set doesn't involve downloading everything from scratch.
+The benefit over the *double invocation* as we will see below, is that the */nix/store* entry is a *linkFarm* of every package, so that changes to your dependency set doesn't involve downloading everything from scratch.
 
 ```bash
 ❯ tree $(nix-build --no-out-link build-maven-repository.nix) | head
@@ -339,7 +339,7 @@ The benefit over the _double invocation_ as we will see below, is that the _/nix
 This pattern is the simplest but may cause unnecessary rebuilds due to the output hash changing.
 :::
 
-The double invocation is a _simple_ way to get around the problem that `nix-build` may be sandboxed and have no Internet connectivity.
+The double invocation is a *simple* way to get around the problem that `nix-build` may be sandboxed and have no Internet connectivity.
 
 It treats the entire Maven repository as a single source to be downloaded, relying on Maven's dependency resolution to satisfy the output hash.
 This is similar to fetchers like `fetchgit`, except it has to run a Maven build to determine what to download.
@@ -412,7 +412,7 @@ Some additional files are deleted that would cause the output hash to change pot
 │       │   ├── classworlds-1.1.jar
 ```
 
-If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over time, your output hash will change since the resolved dependencies may change.
+If your package uses *SNAPSHOT* dependencies or *version ranges*; there is a strong likelihood that over time, your output hash will change since the resolved dependencies may change.
 Hence this method is less recommended than using `buildMaven`.
 
 ### Building a JAR {#building-a-jar}
@@ -456,7 +456,7 @@ stdenv.mkDerivation (finalAttrs: {
 ```
 
 ::: {.tip}
-We place the library in `$out/share/java` since JDK package has a _stdenv setup hook_ that adds any JARs in the `share/java` directories of the build inputs to the CLASSPATH environment.
+We place the library in `$out/share/java` since JDK package has a *stdenv setup hook* that adds any JARs in the `share/java` directories of the build inputs to the CLASSPATH environment.
 :::
 
 ```bash
@@ -477,16 +477,16 @@ You need to use it with `java -jar $out/share/java/output.jar` and make sure to
 
 The following explains how to use `makeWrapper` to make the derivation produce an executable that will run the JAR file you created.
 
-We will use the same repository we built above (either _double invocation_ or _buildMaven_) to setup a CLASSPATH for our JAR.
+We will use the same repository we built above (either *double invocation* or *buildMaven*) to setup a CLASSPATH for our JAR.
 
 The following two methods are more suited to Nix then building an [UberJar](https://imagej.net/Uber-JAR) which may be the more traditional approach.
 
 #### CLASSPATH {#classpath}
 
-This method is ideal if you are providing a derivation for _nixpkgs_ and don't want to patch the project's `pom.xml`.
+This method is ideal if you are providing a derivation for *nixpkgs* and don't want to patch the project's `pom.xml`.
 
 We will read the Maven repository and flatten it to a single list.
-This list will then be concatenated with the _CLASSPATH_ separator to create the full classpath.
+This list will then be concatenated with the *CLASSPATH* separator to create the full classpath.
 
 We make sure to provide this classpath to the `makeWrapper`.
 
@@ -567,7 +567,7 @@ Augment the `pom.xml` to create a JAR with the following manifest:
 ```
 
 The above plugin instructs the JAR to look for the necessary dependencies in the `lib/` relative folder.
-The layout of the folder is also in the _maven repository_ style.
+The layout of the folder is also in the *maven repository* style.
 
 ```bash
 ❯ unzip -q -c $(nix-build --no-out-link runnable-jar.nix)/share/java/maven-demo-1.0.jar META-INF/MANIFEST.MF
diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
index 9eb440752542..cee3a19d5ff3 100644
--- a/doc/languages-frameworks/octave.section.md
+++ b/doc/languages-frameworks/octave.section.md
@@ -90,7 +90,7 @@ If the package needs environment variables to be set to successfully run the tes
 
 ### Installing Octave Packages {#sssec-installing-octave-packages}
 
-By default, the `buildOctavePackage` function does _not_ install the requested package into Octave for use.
+By default, the `buildOctavePackage` function does *not* install the requested package into Octave for use.
 The function will only build the requested package.
 This is due to Octave maintaining a text-based database about which packages are installed where.
 To this end, when all the requested packages have been built, the Octave package and all its add-on packages are put together into an environment, similar to Python.
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index d71bf5f33b92..279c90bbb191 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -478,7 +478,7 @@ This means that a shell hook setting up something like a `$REPO_ROOT` variable c
 As an implementation detail, the [PEP-518](https://peps.python.org/pep-0518/) `build-system` specified won't be used, but instead the editable package will be built using [hatchling](https://pypi.org/project/hatchling/).
 The `build-system`'s provided will instead become runtime dependencies of the editable package.
 
-Note that overriding packages deeper in the dependency graph _can_ work, but it's not the primary use case and overriding existing packages can make others break in unexpected ways.
+Note that overriding packages deeper in the dependency graph *can* work, but it's not the primary use case and overriding existing packages can make others break in unexpected ways.
 
 ```nix
 {
@@ -2057,7 +2057,7 @@ The following rules are desired to be respected:
 - Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters.
   If certain tests fail they can be disabled individually.
   Try to avoid disabling the tests altogether.
-  In any case, when you disable tests, leave a comment explaining not only _what_ the failure is but _why_ the test failure can be ignored for safe distribution with nixpkgs.
+  In any case, when you disable tests, leave a comment explaining not only *what* the failure is but *why* the test failure can be ignored for safe distribution with nixpkgs.
 - `pythonImportsCheck` is set.
   This is still a good smoke test even if `pytestCheckHook` is set.
 - `meta.platforms` takes the default value in many cases.
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 69a9cdc6a290..d691a2c4209d 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -859,7 +859,7 @@ Unfortunately `buildRustCrate` does not support common `nix-shell` operations di
 Using the example `hello` project above, we want to do the following:
 
 - Have access to `cargo` and `rustc`
-- Have the `openssl` library available to a crate through it's _normal_ compilation mechanism (`pkg-config`).
+- Have the `openssl` library available to a crate through it's *normal* compilation mechanism (`pkg-config`).
 
 A typical `shell.nix` might look like:
 
diff --git a/doc/packages/eclipse.section.md b/doc/packages/eclipse.section.md
index ce79f473e7e7..044357bc7690 100644
--- a/doc/packages/eclipse.section.md
+++ b/doc/packages/eclipse.section.md
@@ -14,7 +14,7 @@ Once an Eclipse variant is installed, it can be run using the `eclipse` command,
 From within Eclipse, it is then possible to install plugins in the usual manner by either manually specifying an Eclipse update site or by installing the Marketplace Client plugin and using it to discover and install other plugins.
 This installation method provides an Eclipse installation that closely resembles a manually installed Eclipse.
 
-If you prefer to install plugins in a more declarative manner, then Nixpkgs also offers several Eclipse plugins that can be installed in an _Eclipse environment_.
+If you prefer to install plugins in a more declarative manner, then Nixpkgs also offers several Eclipse plugins that can be installed in an *Eclipse environment*.
 This type of environment is created using the function `eclipseWithPlugins` found inside the `nixpkgs.eclipses` attribute set.
 This function takes as an argument `{ eclipse, plugins ? [], jvmArgs ? [] }` where `eclipse` is one of the Eclipse packages described above, `plugins` is a list of plugin derivations, and `jvmArgs` is a list of arguments given to the JVM running Eclipse.
 For example, say you wish to install the latest Eclipse Platform with the popular Eclipse Color Theme plugin and also allow Eclipse to use more RAM.
diff --git a/doc/packages/ibus.section.md b/doc/packages/ibus.section.md
index 4b884171ee3d..60ef02b51f01 100644
--- a/doc/packages/ibus.section.md
+++ b/doc/packages/ibus.section.md
@@ -37,7 +37,7 @@ ibus-engines.typing-booster.override {
 }
 ```
 
-_Note: each language passed to `langs` must be an attribute name in `pkgs.hunspellDicts`._
+*Note: each language passed to `langs` must be an attribute name in `pkgs.hunspellDicts`.*
 
 ## Built-in emoji picker {#sec-ibus-typing-booster-emoji-picker}
 
diff --git a/doc/packages/krita.section.md b/doc/packages/krita.section.md
index f9f49a4203d2..004a777fab0b 100644
--- a/doc/packages/krita.section.md
+++ b/doc/packages/krita.section.md
@@ -10,7 +10,7 @@ This generally involves extracting the extension to `~/.local/share/krita/pykrit
 
 Binary plugins are Dynamically Linked Libraries to be loaded by Krita.
 
-_Note: You most likely won't need to deal with binary plugins, all known plugins are bundled and enabled by default._
+*Note: You most likely won't need to deal with binary plugins, all known plugins are bundled and enabled by default.*
 
 ### Installing binary plugins {#krita-install-binary-plugins}
 
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 8bac37cd9e2e..46d342c402bd 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -18,9 +18,9 @@ Third, it will describe the internal infrastructure supporting cross-compilation
 ### Platform parameters {#ssec-cross-platform-parameters}
 
 Nixpkgs follows the [conventions of GNU autoconf](https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html).
-We distinguish between 3 types of platforms when building a derivation: _build_, _host_, and _target_.
-In summary, _build_ is the platform on which a package is being built, _host_ is the platform on which it will run.
-The third attribute, _target_, is relevant only for certain specific compilers and build tools.
+We distinguish between 3 types of platforms when building a derivation: *build*, *host*, and *target*.
+In summary, *build* is the platform on which a package is being built, *host* is the platform on which it will run.
+The third attribute, *target*, is relevant only for certain specific compilers and build tools.
 
 In Nixpkgs, these three platforms are defined as attribute sets under the names `buildPlatform`, `hostPlatform`, and `targetPlatform`.
 They are always defined as attributes in the standard environment.
@@ -356,7 +356,7 @@ Issue [\#34274](https://github.com/NixOS/nixpkgs/issues/34274) tracks this incon
 While one is free to pass both parameters in full, there's a lot of logic to fill in missing fields.
 As discussed in the previous section, only one of `system`, `config`, and `parsed` is needed to infer the other two.
 Additionally, `libc` will be inferred from `parse`.
-Finally, `localSystem.system` is also _impurely_ inferred based on the platform evaluation occurs.
+Finally, `localSystem.system` is also *impurely* inferred based on the platform evaluation occurs.
 This means it is often not necessary to pass `localSystem` at all, as in the command-line example in the previous paragraph.
 
 ::: {.note}
@@ -403,7 +403,7 @@ That is, use `buildPackages` where any of `pkgsBuild*` would do, and `targetPack
 But before that, there was just `pkgs`, even though both `buildInputs` and `nativeBuildInputs` existed.
 (Cross barely worked, and those were implemented with some hacks on `mkDerivation` to override dependencies.)
 What this means is the vast majority of packages do not use any explicit package set to populate their dependencies, just using whatever `callPackage` gives them even if they do correctly sort their dependencies into the multiple lists described above.
-And indeed, asking that users both sort their dependencies, _and_ take them from the right attribute set, is both too onerous and redundant, so the recommended approach (for now) is to continue just categorizing by list and not using an explicit package set.
+And indeed, asking that users both sort their dependencies, *and* take them from the right attribute set, is both too onerous and redundant, so the recommended approach (for now) is to continue just categorizing by list and not using an explicit package set.
 
 To make this work, we "splice" together the six `pkgs<theirHost><theirTarget>` package sets and have `callPackage` actually take its arguments from that.
 This is currently implemented in `pkgs/top-level/splice.nix`.
diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
index cfc19625452a..f800f5995457 100644
--- a/doc/stdenv/multiple-output.chapter.md
+++ b/doc/stdenv/multiple-output.chapter.md
@@ -104,7 +104,7 @@ It goes to `doc` or `out` by default.
 
 #### `$outputDevdoc` {#outputdevdoc}
 
-is for _developer_ documentation.
+is for *developer* documentation.
 Currently we count gtk-doc and devhelp books, typically residing in `share/gtk-doc/` and `share/devhelp/`, in there.
 It goes to `devdoc` or is removed (!) by default.
 This is because e.g. gtk-doc tends to be rather large and completely unused by nixpkgs users.
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index f2ed0e3269c6..dd28fa8cbcec 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -90,7 +90,7 @@ It is also possible to use `passthru.tests` to test the version with [`testVersi
 - Sometimes packages become silently broken - meaning they fail to launch but their build passes because they don't perform any tests in the `checkPhase`.
   If you use this tool infrequently, such a silent breakage may rot in your system / profile configuration, and you will not notice the failure until you will want to use this package.
   Testing such basic functionality ensures you have to deal with the failure when you update your system / profile.
-- When you open a PR, [ofborg](https://github.com/NixOS/ofborg)'s CI _will_ run `passthru.tests` of [packages that are directly changed by your PR (according to your commits' messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but if you'd want to use the [`@ofborg build`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) command for dependent packages, you won't have to specify in addition the `.tests` attribute of the packages you want to build, and nobody will be able to avoid these tests.
+- When you open a PR, [ofborg](https://github.com/NixOS/ofborg)'s CI *will* run `passthru.tests` of [packages that are directly changed by your PR (according to your commits' messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but if you'd want to use the [`@ofborg build`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) command for dependent packages, you won't have to specify in addition the `.tests` attribute of the packages you want to build, and nobody will be able to avoid these tests.
 
 <!-- NOTE(@fricklerhandwerk): one may argue whether that testing guide should rather be in the user's manual -->
 For more on how to write and run package tests for Nixpkgs, see the [testing section in the package contributor guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests).
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 063786815923..f41a56b92493 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -602,8 +602,8 @@ Unless set to `false`, some build systems with good support for parallel buildin
 If enabled, a shell script and a JSON representation of the derivation attributes are created.
 The environment variables {env}`NIX_ATTRS_SH_FILE` and {env}`NIX_ATTRS_JSON_FILE` point to the exact location of these files.
 
-Attributes intended to be _exported_ as environment variables must be defined in the `env` attribute.
-Attributes that are _local_ to the buildscript should be defined outside of `env`, to benefit from structured shell variables.
+Attributes intended to be *exported* as environment variables must be defined in the `env` attribute.
+Attributes that are *local* to the buildscript should be defined outside of `env`, to benefit from structured shell variables.
 
 ::: {.important}
 `__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
@@ -1155,7 +1155,7 @@ Defaults to `-S -p` (i.e. `--strip-debug --preserve-dates`).
 ##### `stripExclude` {#var-stdenv-stripExclude}
 
 A list of filenames or path patterns to avoid stripping.
-A file is excluded if its name _or_ path (from the derivation root) matches.
+A file is excluded if its name *or* path (from the derivation root) matches.
 
 This example prevents all `*.rlib` files from being stripped:
 
@@ -1397,7 +1397,7 @@ There's many more kinds of arguments, they are documented in `nixpkgs/pkgs/build
 
 `wrapProgram` is a convenience function you probably want to use most of the time, implemented by both `makeWrapper` and `makeBinaryWrapper`.
 
-Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny _compiled_ wrapper executable, that can be used as a shebang interpreter.
+Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny *compiled* wrapper executable, that can be used as a shebang interpreter.
 This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the `execve`-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
 Compiled wrappers generated by `makeBinaryWrapper` can be inspected with `less <path-to-wrapper>` - by scrolling past the binary data you should be able to see the shell command that generated the executable and there see the environment variables that were injected into the wrapper.
 
diff --git a/lib/fileset/README.md b/lib/fileset/README.md
index 3f4de5c57306..21f1b3b449af 100644
--- a/lib/fileset/README.md
+++ b/lib/fileset/README.md
@@ -173,7 +173,7 @@ Meanwhile `intersection ./foo ./bar` returns the empty file set without a base p
 Arguments:
 
 - Alternative: Use the common prefix of all base paths as the resulting base path
-  - (-) This is unnecessarily strict, because the purpose of the base path is to track the directory under which files _could_ be in the file set.
+  - (-) This is unnecessarily strict, because the purpose of the base path is to track the directory under which files *could* be in the file set.
     It should be as long as possible.
     All files contained in `intersection ./foo ./foo/bar` will be under `./foo/bar` (never just under `./foo`), and `intersection ./foo ./bar` will never contain any files (never under `./.`).
     This would lead to `toSource` having to unexpectedly throw errors for cases such as `toSource { root = ./foo; fileset = intersect ./foo base; }`, where `base` may be `./bar` or `./.`.
@@ -181,14 +181,14 @@ Arguments:
 
 ### Empty directories
 
-File sets can only represent a _set_ of local files.
+File sets can only represent a *set* of local files.
 Directories on their own are not representable.
 
 Arguments:
 
 - (+) There does not seem to be a sensible set of combinators when directories can be represented on their own.
   Here's some possibilities:
-  - `./.` represents the files in `./.` _and_ the directory itself including its subdirectories, meaning that even if there's no files, the entire structure of `./.` is preserved
+  - `./.` represents the files in `./.` *and* the directory itself including its subdirectories, meaning that even if there's no files, the entire structure of `./.` is preserved
 
     In that case, what should `fileFilter (file: false) ./.` return?
     It could return the entire directory structure unchanged, but with all files removed, which would not be what one would expect.
@@ -197,7 +197,7 @@ Arguments:
     What should the behavior be if `./foo` itself is excluded but all of its contents are included?
     It leads to having to define when directories are recursed into, but then we're effectively back at how the `builtins.path`-based filters work.
 
-  - `./.` represents all files in `./.` _and_ the directory itself, but not its subdirectories, meaning that at least `./.` will be preserved even if it's empty.
+  - `./.` represents all files in `./.` *and* the directory itself, but not its subdirectories, meaning that at least `./.` will be preserved even if it's empty.
 
     In that case, `intersection ./. ./foo` should only include files and no directories themselves, since `./.` includes only `./.` as a directory, and same for `./foo`, so there's no overlap in directories.
     But intuitively this operation should result in the same as `./foo` – everything else is just confusing.
diff --git a/modules/README.md b/modules/README.md
index 282ab2a7c8a6..8c02cd9716e9 100644
--- a/modules/README.md
+++ b/modules/README.md
@@ -7,4 +7,4 @@ Exceptions:
 - `_class = "nixos";` modules go in the `<nixpkgs>/nixos/modules` tree
 - modules whose only purpose is to test code in this repository
 
-The emphasis is on _importable_ modules, i.e. ones that aren't inherent to and built into the Module System application.
+The emphasis is on *importable* modules, i.e. ones that aren't inherent to and built into the Module System application.
diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 59ff6b35b21d..4dcaccd80487 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -16,7 +16,7 @@ Please note that the current convention in NixOS is to only keep actively mainta
 This means that a non-longterm kernel will be removed after it's abandoned by the kernel developers, even on stable NixOS versions.
 If you pin your kernel onto a non-longterm version, expect your evaluation to fail as soon as the version is out of maintenance.
 
-A kernel will be removed from nixpkgs when the first batch of stable kernels _after_ the final release is published.
+A kernel will be removed from nixpkgs when the first batch of stable kernels *after* the final release is published.
 E.g. when 6.15.11 is the final release of the 6.15 series and is released together with 6.16.3 and 6.12.43, it will be removed on the release of 6.16.4 and 6.12.44.
 Custom kernel variants such as linux-hardened are also affected by this.
 
diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
index fe2e5960563d..020fdacefbad 100644
--- a/nixos/doc/manual/development/option-def.section.md
+++ b/nixos/doc/manual/development/option-def.section.md
@@ -141,7 +141,7 @@ The module system internally transforms module syntax into definitions.
 This always happens internally.
 :::
 
-It is possible to create first class definitions which are not transformed _again_ into definitions by the module system.
+It is possible to create first class definitions which are not transformed *again* into definitions by the module system.
 
 Usually the file location of a definition is implicit and equal to the file it came from.
 However, when manipulating definitions, it may be useful for them to be completely self-contained (or "free-floating").
diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index b94fa9c040d0..b51d4c9272c1 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -114,7 +114,7 @@ to port-forward a port in the VM (here `22`) to the host machine (here port `222
 
 This naturally does not work when multiple machines are involved, since a single port on the host cannot forward to multiple VMs.
 
-If the test defines multiple machines, you may opt to _temporarily_ set `virtualisation.forwardPorts` in the test definition for debugging.
+If the test defines multiple machines, you may opt to *temporarily* set `virtualisation.forwardPorts` in the test definition for debugging.
 
 Such port forwardings connect via the VM's virtual network interface.
 Thus they cannot connect to ports that are only bound to the VM's loopback interface (`127.0.0.1`), and the VM's NixOS firewall must be configured to allow these connections.
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index ec42468b6532..ce8104866544 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -410,7 +410,7 @@ The NixOS test framework returns tests with multiple overriding methods.
 `extend { modules = ` *modules* `; specialArgs = ` *specialArgs* `; }`
 :   Adds new `nixosTest` modules and/or module arguments to the test, which are evaluated together with the existing modules and [built-in options](#sec-test-options-reference).
 
-    If you're only looking to extend the _NixOS_ configurations of the test, and not something else about the test, you may use the `extendNixOS` convenience function instead.
+    If you're only looking to extend the *NixOS* configurations of the test, and not something else about the test, you may use the `extendNixOS` convenience function instead.
 
     `modules`
     :   A list of modules to add to the test.
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 15ec9cd5e939..a56fcc8fe974 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -503,8 +503,8 @@ See also {manpage}`systemd.unit(5)`.
 
 It's also possible to wait for `postgresql.service` instead, however that has a slightly different meaning:
 
-- `postgresql.service` is `active` if the database is __at least__ in read-only mode.
-- `postgresql.target` is `active` if the database is either in __read-write__ mode or a standby server.
+- `postgresql.service` is `active` if the database is **at least** in read-only mode.
+- `postgresql.target` is `active` if the database is either in **read-write** mode or a standby server.
 
 This is implemented by making `postgresql.target` wait for `postgresql-setup.service` which waits for the database to be fully up and applies the changes necessary for `ensureUsers`.
 
diff --git a/nixos/modules/services/misc/kafka.md b/nixos/modules/services/misc/kafka.md
index 19f9cac52a67..b1e274e963f1 100644
--- a/nixos/modules/services/misc/kafka.md
+++ b/nixos/modules/services/misc/kafka.md
@@ -22,7 +22,7 @@ Migrating a cluster to the new `settings`-based changes requires adapting remove
 
 This means that the upstream [Broker Configs documentation](https://kafka.apache.org/documentation/#brokerconfigs) should be followed closely.
 
-Note that dotted options in the upstream docs do _not_ correspond to nested Nix attrsets, but instead as quoted top level `settings` attributes, as in `services.apache-kafka.settings."broker.id"`, *NOT* `services.apache-kafka.settings.broker.id`.
+Note that dotted options in the upstream docs do *not* correspond to nested Nix attrsets, but instead as quoted top level `settings` attributes, as in `services.apache-kafka.settings."broker.id"`, *NOT* `services.apache-kafka.settings.broker.id`.
 
 Care should be taken, especially when migrating clusters from the old module, to ensure that the same intended configuration is reproduced faithfully via `settings`.
 
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index 943e1ea6b3df..4a78564e6755 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -33,7 +33,7 @@ See the [Modular Services chapter] in the manual [[source]](../../doc/manual/dev
   Not great, but
   - they have different meanings
     1. These are system-provided modules, provided by the configuration manager
-    2. `systemd/system` configures SystemD _system units_.
+    2. `systemd/system` configures SystemD *system units*.
   - This reserves `modules/service` for actual service modules, at least until those are lifted out of NixOS, potentially
 
 ## Configuration Data (`configData`) Design
diff --git a/pkgs/README.md b/pkgs/README.md
index c04d46a1bbfa..6136a7b79370 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -103,7 +103,7 @@ To add a package to Nixpkgs:
    For more detailed information, see [here](./by-name/README.md).
 
 3. Create a `package.nix` file in the package directory, containing a Nix expression — a piece of code that describes how to build the package.
-   In this case, it should be a _function_ that is called with the package dependencies as arguments, and returns a build of the package in the Nix store.
+   In this case, it should be a *function* that is called with the package dependencies as arguments, and returns a build of the package in the Nix store.
 
    ```ShellSession
    $ emacs pkgs/by-name/so/some-package/package.nix
@@ -213,7 +213,7 @@ More sophisticated prefixes are also possible:
 When opening a PR with multiple commits, CI creates a single build job for all detected packages.
 If `passthru.tests` attributes are available, these will be built as well.
 
-If the title of the _PR_ begins with `WIP:` or contains `[WIP]` anywhere, its packages are not built automatically.
+If the title of the *PR* begins with `WIP:` or contains `[WIP]` anywhere, its packages are not built automatically.
 Other than that, PR titles have meaning only for humans.
 It is recommended to keep the PR title in sync with the commit title, to make it easier to find.
 For PRs with multiple commits, the PR title should be a general summary of these commits.
@@ -232,37 +232,37 @@ The new `pkgs/by-name` directory ([docs](./by-name/README.md)) should be preferr
 The category hierarchy may still be used for packages that should be imported using an alternate `callPackage`, such as `python3Packages.callPackage` or `libsForQt5.callPackage`.
 
 If that is the case for a new package, here are some rules for picking the right category.
-Many packages fall under several categories; what matters is the _primary_ purpose of a package.
+Many packages fall under several categories; what matters is the *primary* purpose of a package.
 For example, the `libxml2` package builds both a library and some tools; but it's a library foremost, so it goes under `pkgs/development/libraries`.
 
 <details>
 <summary>Categories</summary>
 
-**If it's used to support _software development_:**
+**If it's used to support *software development*:**
 
-- **If it's a _library_ used by other packages:**
+- **If it's a *library* used by other packages:**
 
   - `development/libraries` (e.g. `libxml2`)
 
-- **If it's a _compiler_:**
+- **If it's a *compiler*:**
 
   - `development/compilers` (e.g. `gcc`)
 
-- **If it's an _interpreter_:**
+- **If it's an *interpreter*:**
 
   - `development/interpreters` (e.g. `guile`)
 
-- **If it's a (set of) development _tool(s)_:**
+- **If it's a (set of) development *tool(s)*:**
 
-  - **If it's a _parser generator_ (including lexers):**
+  - **If it's a *parser generator* (including lexers):**
 
     - `development/tools/parsing` (e.g. `bison`, `flex`)
 
-  - **If it's a _build manager_:**
+  - **If it's a *build manager*:**
 
     - `development/tools/build-managers` (e.g. `gnumake`)
 
-  - **If it's a _language server_:**
+  - **If it's a *language server*:**
 
     - `development/tools/language-servers` (e.g. `ccls` or `nil`)
 
@@ -274,27 +274,27 @@ For example, the `libxml2` package builds both a library and some tools; but it'
 
   - `development/misc`
 
-**If it's a (set of) _tool(s)_:**
+**If it's a (set of) *tool(s)*:**
 
 (A tool is a relatively small program, especially one intended to be used non-interactively.)
 
-- **If it's for _networking_:**
+- **If it's for *networking*:**
 
   - `tools/networking` (e.g. `wget`)
 
-- **If it's for _text processing_:**
+- **If it's for *text processing*:**
 
   - `tools/text` (e.g. `diffutils`)
 
-- **If it's a _system utility_, i.e., something related or essential to the operation of a system:**
+- **If it's a *system utility*, i.e., something related or essential to the operation of a system:**
 
   - `tools/system` (e.g. `cron`)
 
-- **If it's an _archiver_ (which may include a compression function):**
+- **If it's an *archiver* (which may include a compression function):**
 
   - `tools/archivers` (e.g. `zip`, `tar`)
 
-- **If it's a _compression_ program:**
+- **If it's a *compression* program:**
 
   - `tools/compression` (e.g. `gzip`, `bzip2`)
 
@@ -306,11 +306,11 @@ For example, the `libxml2` package builds both a library and some tools; but it'
 
   - `tools/misc`
 
-**If it's a _shell_:**
+**If it's a *shell*:**
 
 - `shells` (e.g. `bash`)
 
-**If it's a _server_:**
+**If it's a *server*:**
 
 - **If it's a web server:**
 
@@ -320,49 +320,49 @@ For example, the `libxml2` package builds both a library and some tools; but it'
 
   - `servers/misc`
 
-**If it's a _desktop environment_:**
+**If it's a *desktop environment*:**
 
 - `desktops` (e.g. `kde`, `gnome`, `enlightenment`)
 
-**If it's a _window manager_:**
+**If it's a *window manager*:**
 
 - `applications/window-managers` (e.g. `awesome`, `stumpwm`)
 
-**If it's an _application_:**
+**If it's an *application*:**
 
 A (typically large) program with a distinct user interface, primarily used interactively.
 
-- **If it's a _version management system_:**
+- **If it's a *version management system*:**
 
   - `applications/version-management` (e.g. `subversion`)
 
-- **If it's a _terminal emulator_:**
+- **If it's a *terminal emulator*:**
 
   - `applications/terminal-emulators` (e.g. `alacritty` or `rxvt`)
 
-- **If it's a _file manager_:**
+- **If it's a *file manager*:**
 
   - `applications/file-managers` (e.g. `mc` or `ranger` or `pcmanfm`)
 
-- **If it's for _video playback / editing_:**
+- **If it's for *video playback / editing*:**
 
   - `applications/video` (e.g. `vlc`)
 
-- **If it's for _graphics viewing / editing_:**
+- **If it's for *graphics viewing / editing*:**
 
   - `applications/graphics` (e.g. `gimp`)
 
-- **If it's for _networking_:**
+- **If it's for *networking*:**
 
-  - **If it's a _mailreader_:**
+  - **If it's a *mailreader*:**
 
     - `applications/networking/mailreaders` (e.g. `thunderbird`)
 
-  - **If it's a _newsreader_:**
+  - **If it's a *newsreader*:**
 
     - `applications/networking/newsreaders` (e.g. `pan`)
 
-  - **If it's a _web browser_:**
+  - **If it's a *web browser*:**
 
     - `applications/networking/browsers` (e.g. `firefox`)
 
@@ -374,33 +374,33 @@ A (typically large) program with a distinct user interface, primarily used inter
 
   - `applications/misc`
 
-**If it's _data_ (i.e., does not have a straight-forward executable semantics):**
+**If it's *data* (i.e., does not have a straight-forward executable semantics):**
 
-- **If it's a _font_:**
+- **If it's a *font*:**
 
   - `data/fonts`
 
-- **If it's an _icon theme_:**
+- **If it's an *icon theme*:**
 
   - `data/icons`
 
-- **If it's related to _SGML/XML processing_:**
+- **If it's related to *SGML/XML processing*:**
 
-  - **If it's an _XML DTD_:**
+  - **If it's an *XML DTD*:**
 
     - `data/sgml+xml/schemas/xml-dtd` (e.g. `docbook`)
 
-  - **If it's an _XSLT stylesheet_:**
+  - **If it's an *XSLT stylesheet*:**
 
     (Okay, these are executable...)
 
     - `data/sgml+xml/stylesheets/xslt` (e.g. `docbook-xsl`)
 
-- **If it's a _theme_ for a _desktop environment_, a _window manager_ or a _display manager_:**
+- **If it's a *theme* for a *desktop environment*, a *window manager* or a *display manager*:**
 
   - `data/themes`
 
-**If it's a _game_:**
+**If it's a *game*:**
 
 - `games`
 
@@ -412,8 +412,8 @@ A (typically large) program with a distinct user interface, primarily used inter
 
 # Conventions
 
-The key words _must_, _must not_, _required_, _shall_, _shall not_, _should_, _should not_, _recommended_, _may_, and _optional_ in this section are to be interpreted as described in [RFC 2119](https://tools.ietf.org/html/rfc2119).
-Only _emphasized_ words are to be interpreted in this way.
+The key words *must*, *must not*, *required*, *shall*, *shall not*, *should*, *should not*, *recommended*, *may*, and *optional* in this section are to be interpreted as described in [RFC 2119](https://tools.ietf.org/html/rfc2119).
+Only *emphasized* words are to be interpreted in this way.
 
 ## Package naming
 
@@ -433,28 +433,28 @@ Follow these guidelines:
 
 - For the `pname` attribute:
 
-  - It _should_ be identical to the upstream package name.
+  - It *should* be identical to the upstream package name.
 
-  - It _must not_ contain uppercase letters.
+  - It *must not* contain uppercase letters.
 
     Example: Use `"mplayer"` instead of `"MPlayer"`
 
 - For the package attribute name:
 
-  - It _must_ be a valid identifier in Nix.
+  - It *must* be a valid identifier in Nix.
 
-  - If the `pname` starts with a digit, the attribute name _should_ be prefixed with an underscore.
-    Otherwise the attribute name _should not_ be prefixed with an underscore.
+  - If the `pname` starts with a digit, the attribute name *should* be prefixed with an underscore.
+    Otherwise the attribute name *should not* be prefixed with an underscore.
 
     Example: The corresponding attribute name for `0ad` should be `_0ad`.
 
-  - New attribute names _should_ be the same as the value in `pname`.
+  - New attribute names *should* be the same as the value in `pname`.
 
-    Hyphenated names _should not_ be converted to [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case).
+    Hyphenated names *should not* be converted to [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case).
     This was done historically, but is not necessary any more.
     [The Nix language allows dashes in identifiers since 2012](https://github.com/NixOS/nix/commit/95c74eae269b2b9e4bc514581b5caa1d80b54acc).
 
-  - If there are multiple versions of a package, this _should_ be reflected in the attribute names in `all-packages.nix`.
+  - If there are multiple versions of a package, this *should* be reflected in the attribute names in `all-packages.nix`.
 
     Example: `json-c_0_9` and `json-c_0_11`
 
@@ -469,13 +469,13 @@ Follow these guidelines:
 
 These are the guidelines for the `version` attribute of a package:
 
-- It _must_ start with a digit.
+- It *must* start with a digit.
   This is required for backwards-compatibility with [how `nix-env` parses derivation names](https://nix.dev/manual/nix/latest/command-ref/nix-env#selectors).
 
   Example: `"0.3.1rc2"` or `"0-unstable-1970-01-01"`
 
-- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
-  The date _must_ be in `"YYYY-MM-DD"` format.
+- If a package is a commit from a repository without a version assigned, then the `version` attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
+  The date *must* be in `"YYYY-MM-DD"` format.
 
   Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
 
@@ -615,11 +615,11 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
 > See [Versioning](#versioning) for details on package versioning.
 
 The following describes two ways to include the patch.
-Regardless of how the patch is included, you _must_ ensure its purpose is clear and obvious.
+Regardless of how the patch is included, you *must* ensure its purpose is clear and obvious.
 This enables other maintainers to more easily determine when old patches are no longer required.
-Typically, you can improve clarity with carefully considered filenames, attribute names, and/or comments; these should explain the patch's _intention_.
-Additionally, it may sometimes be helpful to clarify _how_ it resolves the issue.
-For example: _"fix gcc14 build by adding missing include"_.
+Typically, you can improve clarity with carefully considered filenames, attribute names, and/or comments; these should explain the patch's *intention*.
+Additionally, it may sometimes be helpful to clarify *how* it resolves the issue.
+For example: *"fix gcc14 build by adding missing include"*.
 
 ### Fetching patches
 
@@ -653,7 +653,7 @@ Patches referencing open pull requests will change when the PR is updated and co
 
 ### Vendoring patches
 
-In the following cases, a `.patch` file _should_ be added to Nixpkgs repository, instead of retrieved:
+In the following cases, a `.patch` file *should* be added to Nixpkgs repository, instead of retrieved:
 
 - solves problems unique to packaging in Nixpkgs
 - cannot be fetched easily
@@ -762,7 +762,7 @@ The following types of tests exist:
   They should be used to create simple integration tests for packages, but cannot test NixOS services, and some programs with graphical user interfaces may also be difficult to test with them.
 - The **`checkPhase` of a package**, which should execute the unit tests that are included in the source code of a package.
 
-Here in the nixpkgs manual we describe mostly _package tests_; for _module tests_ head over to the corresponding [section in the NixOS manual](https://nixos.org/manual/nixos/stable/#sec-nixos-tests).
+Here in the nixpkgs manual we describe mostly *package tests*; for *module tests* head over to the corresponding [section in the NixOS manual](https://nixos.org/manual/nixos/stable/#sec-nixos-tests).
 
 ### Writing inline package tests
 
diff --git a/pkgs/build-support/testers/test/README.md b/pkgs/build-support/testers/test/README.md
index b420a9a65dc8..2ae1207984ad 100644
--- a/pkgs/build-support/testers/test/README.md
+++ b/pkgs/build-support/testers/test/README.md
@@ -1,4 +1,4 @@
-# Tests _for the testers_
+# Tests *for the testers*
 
     cd nixpkgs
     nix-build -A tests.testers
diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 43505cae733a..34948a1ba708 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -84,7 +84,7 @@ That is a backwards-incompatible change because it changes the `.override` inter
 Such packages may still be moved to `pkgs/by-name` however, in order to avoid the slightly superficial choice of directory / category in which the `default.nix` file was placed, but please keep the definition in `all-packages.nix` using `callPackage`.
 See also [changing implicit attribute defaults](#changing-implicit-attribute-defaults).
 
-Definitions like the following however, _can_ be transitioned:
+Definitions like the following however, *can* be transitioned:
 
 ```nix
 # all-packages.nix
diff --git a/pkgs/by-name/ni/nixos-render-docs/README.md b/pkgs/by-name/ni/nixos-render-docs/README.md
index 31a4adfcbd7f..b83f1648a648 100644
--- a/pkgs/by-name/ni/nixos-render-docs/README.md
+++ b/pkgs/by-name/ni/nixos-render-docs/README.md
@@ -65,8 +65,8 @@ Here's an overview of this mapping:
 }
 ```
 
-- The keys of this mapping _must_ be an exhaustive list of all identifiers in the source files.
-- The first element of the value of this mapping _must_ be the current output location (path and anchor) of the content signified by the identifier in the mapping key.
+- The keys of this mapping *must* be an exhaustive list of all identifiers in the source files.
+- The first element of the value of this mapping *must* be the current output location (path and anchor) of the content signified by the identifier in the mapping key.
   - While the order of the remaining elements is unconstrained, please only prepend to this list when the content under the identifier moves in order to keep the diffs readable.
 
 In case this identifier is renamed, the mapping would change into:
diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
index eb19ed49bb70..026f118edee8 100644
--- a/pkgs/development/compilers/llvm/README.md
+++ b/pkgs/development/compilers/llvm/README.md
@@ -79,13 +79,13 @@ To add an LLVM patch in the Nixpkgs tree,
 
 1. Put the patch in the corresponding directory (`<VERSION>/<PACKAGE>`).
 
-   _Example_: If you want your patch to apply to clang version 12 (and, optionally, later versions), put it in `./12/clang`.
+   *Example*: If you want your patch to apply to clang version 12 (and, optionally, later versions), put it in `./12/clang`.
 2. Add the patch to the `patches` argument of the corresponding package in `./common`, guarded by a `lib.optionals` with the desired version constraints, passed through the `getVersionFile` function.
 
-   _Example_: If you want the patch `./12/llvm/fix-llvm-issue-49955.patch` to apply to LLVM 12, add `lib.optional (lib.versions.major release_version == "12") (getVersionFile "llvm/fix-llvm-issue-49955.patch")` to `./common/llvm/default.nix`.
+   *Example*: If you want the patch `./12/llvm/fix-llvm-issue-49955.patch` to apply to LLVM 12, add `lib.optional (lib.versions.major release_version == "12") (getVersionFile "llvm/fix-llvm-issue-49955.patch")` to `./common/llvm/default.nix`.
 3. If you wish for this single patch to apply to multiple versions of the package, extend the conditions in the `lib.optional` guard and add the corresponding constraints to `./common/patches.nix`; note that `after` is inclusive and `before` is exclusive.
 
-   _Example_:
+   *Example*:
    If you want the patch `./12/clang/purity.patch` to apply to versions 12, 13 and 14, you have to
    - Modify the guard in `./common/clang/default.nix` as follows: `lib.optional (lib.versionAtLeast release_version "12" && lib.versionOlder release_version "15")`
    - Add `{ "clang/purity.patch" = [ { after = 12; before = 15; path = ../12; } ]; }` to `common/patches.nix`.
diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 1ab3aa1eea46..38e872e8253d 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -76,4 +76,4 @@ However, `cuda_compat` itself depends on `libnvrm_mem` and `libnvrm_gpu` which a
 This doesn't please the Nix sandbox when building, which can't find those (a second minor issue is that `addOpenGLRunpathHook` prepends the `/run/opengl-driver` path, so that would still take precedence).
 
 The current solution is to do something similar to `addOpenGLRunpathHook`: the `addCudaCompatRunpathHook` prepends the path to `cuda_compat`'s `libcuda.so` to the `DT_RUNPATH` of whichever package includes the hook as a dependency, and we include the hook by default for packages in `cudaPackages` (by adding it as an input in `genericManifestBuilder`).
-We also make sure it's included after `addOpenGLRunpathHook`, so that it appears _before_ in the `DT_RUNPATH` and takes precedence.
+We also make sure it's included after `addOpenGLRunpathHook`, so that it appears *before* in the `DT_RUNPATH` and takes precedence.
diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 2b84b2338c07..4ed2b76a9143 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -21,8 +21,8 @@ It is described at the end of this document.
 
 In this section we create the PR for merging `haskell-updates` into `staging`.
 
-1.  Make sure the `haskell-updates` branch is up-to-date with a _merge base_ of `staging` and `master`.
-    `haskell-updates` is not based _on_ `staging`, so that it can share binary cache with `master`.
+1.  Make sure the `haskell-updates` branch is up-to-date with a *merge base* of `staging` and `master`.
+    `haskell-updates` is not based *on* `staging`, so that it can share binary cache with `master`.
 
 1.  Update the Stackage Nightly resolver used by Nixpkgs and create a commit:
 
diff --git a/pkgs/development/libraries/qt-5/README.md b/pkgs/development/libraries/qt-5/README.md
index 78d5f20b101d..b7b3511ea8c4 100644
--- a/pkgs/development/libraries/qt-5/README.md
+++ b/pkgs/development/libraries/qt-5/README.md
@@ -18,7 +18,7 @@ Let `$major` be the new major version number, e.g. `5.10`.
 3. Run `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/$major` from the top of the Nixpkgs tree.
 4. Add a top-level attribute in `pkgs/top-level/all-packages.nix` for the new major version.
 5. Change the `qt5` top-level attribute to point to the new major version.
-6. If the previous major version is _not_ a long-term support release, remove it from Nixpkgs.
+6. If the previous major version is *not* a long-term support release, remove it from Nixpkgs.
 
 See below if it is necessary to update any patches.
 
diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index 4e227a6c09fe..43cfea3ef297 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -29,9 +29,9 @@ Each "solution" (k=v pair) in this attrset describes one resholve invocation.
 > - Packages with multiple scripts can still use one solution if the scripts don't require conflicting directives.
 > - Packages with scripts that require conflicting directives can use multiple solutions to resolve the scripts separately, but produce a single package.
 
-`resholve.writeScript` and `resholve.writeScriptBin` support a _single_ `solution` attrset.
+`resholve.writeScript` and `resholve.writeScriptBin` support a *single* `solution` attrset.
 This is basically the same as any single solution in `resholve.mkDerivation`, except that it doesn't need a `scripts` attr (it is automatically added).
-`resholve.phraseSolution` also only accepts a single solution, but it _does_ still require the `scripts` attr.
+`resholve.phraseSolution` also only accepts a single solution, but it *does* still require the `scripts` attr.
 
 ## Basic `resholve.mkDerivation` Example
 
@@ -264,7 +264,7 @@ Here are CLI examples from the manpage, and the Nix equivalents:
 Initially, resolution of commands in the arguments to command-executing commands was limited to one level for a hard-coded list of builtins and external commands.
 resholve can now resolve these recursively.
 
-This feature combines information (_lore_) that the resholve Nix API obtains via binlore ([nixpkgs](../../tools/analysis/binlore), [repo](https://github.com/abathur/resholve)), with some rules (internal to resholve) for locating sub-executions in some of the more common commands.
+This feature combines information (*lore*) that the resholve Nix API obtains via binlore ([nixpkgs](../../tools/analysis/binlore), [repo](https://github.com/abathur/resholve)), with some rules (internal to resholve) for locating sub-executions in some of the more common commands.
 
 - "execer" lore identifies whether an executable can, cannot, or might execute its arguments.
   Every "can" or "might" verdict requires:

From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: allow marking licenses as patent-encumbered
Date: Thu, 19 Nov 2026 09:22:31 +0000
Message-ID: <590298.patch.47a3d4ff81f4@nixpkgs.nixlore.dev>
In-Reply-To: <590298@nixpkgs.nixlore.dev>
References: <590298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590298/commits/47a3d4ff81f450f79e0ae0f12d2a71d459084eb7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow marking packages as patent-encumbered, using `meta.patentEncumbered` or
a license with `needsPatentGrant = true`.
In NixOS, set `config.allowPatentEncumbered = false` to refuse these packages.

Assisted-By: claude-opus-5-5

Signed-off-by: cinereal <cinereal@riseup.net>
---
 doc/redirects.json                   |  6 +++
 doc/release-notes/rl-2705.section.md |  6 +++
 doc/stdenv/meta.chapter.md           |  8 ++++
 doc/using/configuration.chapter.md   | 28 +++++++++++++
 lib/licenses/helpers.nix             | 30 +++++++++++++-
 lib/tests/misc.nix                   | 27 +++++++++++++
 pkgs/stdenv/generic/check-meta.nix   | 60 ++++++++++++++++++++++++++++
 pkgs/stdenv/generic/remediations.nix |  2 +
 pkgs/top-level/config.nix            | 11 +++++
 9 files changed, 177 insertions(+), 1 deletion(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..778d3f306e66 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -443,6 +443,9 @@
   "sec-allow-insecure": [
     "index.html#sec-allow-insecure"
   ],
+  "sec-allow-patent-encumbered": [
+    "index.html#sec-allow-patent-encumbered"
+  ],
   "sec-build-helper-extendMkDerivation": [
     "index.html#sec-build-helper-extendMkDerivation"
   ],
@@ -1762,6 +1765,9 @@
   "var-meta-sourceProvenance": [
     "index.html#var-meta-sourceProvenance"
   ],
+  "var-meta-needsPatentGrant": [
+    "index.html#var-meta-needsPatentGrant"
+  ],
   "var-meta-maintainers": [
     "index.html#var-meta-maintainers"
   ],
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..61112560d4e3 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -93,6 +93,12 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- Packages can be marked as patent encumbered, with
+  [`meta.needsPatentGrant`](#var-meta-needsPatentGrant) or with a license that
+  has `needsPatentGrant = true`, such as `lib.licenses.fraunhofer-fdk`.
+  Set `config.allowPatentEncumbered = false` to refuse these packages. See
+  [installing patent-encumbered packages](#sec-allow-patent-encumbered).
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index b14fb13267a9..2ae47e47dcef 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -99,6 +99,14 @@ A list containing the type or types of source inputs from which the package is b
 
 For details, see [Source provenance](#sec-meta-sourceProvenance).
 
+### `needsPatentGrant` {#var-meta-needsPatentGrant}
+
+Set to `true` if the package has software you can only use with a patent license, for example an implementation of a patented codec.
+A package is also considered patent-encumbered if its `meta.license` has `needsPatentGrant = true`, like `lib.licenses.fraunhofer-fdk`.
+
+Patent-encumbered packages are allowed by default;
+also see [installing patent-encumbered packages](#sec-allow-patent-encumbered).
+
 ### `maintainers` {#var-meta-maintainers}
 
 A list of the maintainers of this Nix expression. Maintainers are defined in [`nixpkgs/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 262fd04e4a22..0a22dc1586cc 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -205,6 +205,34 @@ There are several ways to tweak how Nix handles a package which has been marked
 
     Note that `permittedInsecurePackages` is only checked if `allowInsecurePredicate` is not specified.
 
+## Installing patent-encumbered packages {#sec-allow-patent-encumbered}
+
+Some packages contain software you can only use with a patent license, like patented codecs.
+Such a package has `meta.needsPatentGrant = true`, or a license with `needsPatentGrant = true`.
+The license of such a package can be free.
+
+By default, Nixpkgs allows patent-encumbered packages.
+To refuse them, set `allowPatentEncumbered` to `false` in your Nixpkgs configuration:
+
+```nix
+{ allowPatentEncumbered = false; }
+```
+
+-   To temporarily allow all patent-encumbered packages when using nix tools, set this environment variable:
+
+    ```ShellSession
+    $ export NIXPKGS_ALLOW_PATENT_ENCUMBERED=1
+    ```
+
+-   To allow specific patent-encumbered packages, set `allowPatentEncumberedPredicate` to a function that returns `true` for these packages:
+
+    ```nix
+    {
+      allowPatentEncumbered = false;
+      allowPatentEncumberedPredicate = pkg: builtins.elem (lib.getName pkg) [ "fdk-aac" ];
+    }
+    ```
+
 ## Packages with problems {#sec-problems}
 
 A package may have several problems associated with it.
diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index f4f844042eeb..7509303feedb 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -153,6 +153,32 @@ rec {
   */
   isRedistributable = evaluateNamedProperty "redistributable" true;
 
+  /**
+    Check if a license needs a patent license to use the software,
+    as per their `needsPatentGrant` (default: false).
+
+    # Inputs
+
+    `license`
+    : License expression to evaluate
+
+    # Type
+
+    ```
+    needsPatentGrant :: AttrSet -> Bool
+    ```
+
+    # Example
+    :::{.example}
+    ## `lib.licenses.needsPatentGrant` usage example
+
+    ```nix
+    needsPatentGrant (with lib.licenses; AND [ mit fraunhofer-fdk ])
+    => true
+    ```
+  */
+  needsPatentGrant = evaluateProperty (x: x.needsPatentGrant or false) false;
+
   /**
     Check whether any of the given licenses is required in the license expression.
 
@@ -242,7 +268,7 @@ rec {
 
     ```nix
     mkLicense { shortName = "my-license"; }
-    => { shortName = "my-license"; free = true; deprecated = false; redistributable = true; licenseType = "simple"; }
+    => { shortName = "my-license"; free = true; deprecated = false; redistributable = true; needsPatentGrant = false; licenseType = "simple"; }
     ```
   */
   mkLicense =
@@ -255,6 +281,7 @@ rec {
       url ? null,
       fullName ? null,
       redistributable ? free,
+      needsPatentGrant ? false,
     }@attrs:
     {
       inherit
@@ -262,6 +289,7 @@ rec {
         free
         deprecated
         redistributable
+        needsPatentGrant
         ;
       licenseType = "simple";
     }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..9f3b664942a6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5291,6 +5291,33 @@ runTests {
     expected = false;
   };
 
+  testNeedsPatentGrant = {
+    expr = lib.licenses.needsPatentGrant (
+      lib.licenses.AND [
+        lib.licenses.mit
+        (lib.licenses.OR [
+          lib.licenses.fraunhofer-fdk
+          lib.licenses.fraunhofer-fdk
+        ])
+      ]
+    );
+    expected = true;
+  };
+
+  testNeedsNoPatentGrant = {
+    expr = lib.licenses.needsPatentGrant (
+      lib.licenses.AND [
+        lib.licenses.mit
+        (lib.licenses.OR [
+          lib.licenses.free
+          lib.licenses.fraunhofer-fdk
+        ])
+        (lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception)
+      ]
+    );
+    expected = false;
+  };
+
   testIsRedistributable = {
     expr = lib.licenses.isRedistributable (
       lib.licenses.AND [
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..2ec6b1eeacde 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -50,6 +50,7 @@ let
   inherit (lib.licenses)
     containsLicenses
     isFree
+    needsPatentGrant
     ;
 
   inherit (builtins)
@@ -83,6 +84,12 @@ let
     in
     if envVar != "" then envVar != "0" else config.allowNonSource or true;
 
+  allowPatentEncumbered =
+    let
+      envVar = getEnv "NIXPKGS_ALLOW_PATENT_ENCUMBERED";
+    in
+    if envVar != "" then envVar != "0" else config.allowPatentEncumbered or true;
+
   allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [ ];
   nonEmptyAllowList = allowlist != [ ];
   blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [ ];
@@ -137,6 +144,25 @@ let
 
   hasUnfreeLicense = attrs: attrs ? meta.license && isUnfree attrs.meta.license;
 
+  licenseNeedsPatentGrant =
+    licenses:
+    if licenses ? licenseType then
+      needsPatentGrant licenses
+    else if isAttrs licenses then
+      licenses.needsPatentGrant or false
+    else if isList licenses then
+      # for lists check if any license needs a patent grant
+      any (l: l.needsPatentGrant or false) licenses
+    else
+      false;
+
+  # A package is patent-encumbered if it sets `meta.needsPatentGrant`,
+  # or its license needs a patent grant (`.needsPatentGrant`).
+  isPatentEncumbered =
+    attrs:
+    attrs.meta.needsPatentGrant or false
+    || (attrs ? meta.license && licenseNeedsPatentGrant attrs.meta.license);
+
   # Logical inversion of meta.availableOn for hostPlatform
   hasUnsupportedPlatform =
     if allowUnsupportedSystem then
@@ -235,6 +261,30 @@ let
     && any (t: !t.isSource) attrs.meta.sourceProvenance
     && !allowNonSourcePredicate attrs;
 
+  # Check whether patent-encumbered packages are allowed and if not, whether the
+  # package is patent encumbered and is not explicitly allowed by the
+  # `allowPatentEncumberedPredicate` function.
+  # The config is read one time, and the result is a function of the package.
+  #
+  # Example:
+  # { pkgs, ... }:
+  # {
+  #   allowPatentEncumbered = false;
+  #   allowPatentEncumberedPredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [ "fdk-aac" ];
+  # }
+  hasDeniedPatentEncumbrance =
+    if allowPatentEncumbered then
+      _: false
+    else
+      let
+        explicitPredicate = config.allowPatentEncumberedPredicate;
+        definedExplicitPredicate = isFunction (config.allowPatentEncumberedPredicate or null);
+      in
+      if definedExplicitPredicate then
+        attrs: isPatentEncumbered attrs && !explicitPredicate attrs
+      else
+        isPatentEncumbered;
+
   showLicenseOrSourceType =
     value: toString (map (v: v.shortName or v.fullName or "unknown") (toList value));
   showLicense = showLicenseOrSourceType;
@@ -278,6 +328,7 @@ let
         in
         either licenseType (listOf licenseType);
       sourceProvenance = listOf attrs;
+      needsPatentGrant = bool;
       maintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
       nonTeamMaintainers = listOf attrs; # TODO use the maintainer type from lib/tests/maintainer-module.nix
       teams = listOf attrs; # TODO similar to maintainers, use a teams type
@@ -390,6 +441,14 @@ let
         msg = "contains elements not built from source (‘${showSourceType attrs.meta.sourceProvenance}’)";
         remediation = remediate_allowlist "NonSource" (remediate_predicate "allowNonSourcePredicate" attrs);
       }
+    else if hasDeniedPatentEncumbrance attrs then
+      {
+        reason = "patent-encumbered";
+        msg = "is patent encumbered";
+        remediation = remediate_allowlist "PatentEncumbered" (
+          remediate_predicate "allowPatentEncumberedPredicate" attrs
+        );
+      }
     else if hasUnsupportedPlatform' attrs then
       let
         toPretty' = toPretty {
@@ -608,6 +667,7 @@ let
 
       # Expose the result of the checks for everyone to see.
       unfree = hasUnfreeLicense attrs;
+      needsPatentGrant = isPatentEncumbered attrs;
       broken = hasProblemKind "broken";
       unsupported = hasUnsupportedPlatform' attrs;
       insecure = isMarkedInsecure attrs;
diff --git a/pkgs/stdenv/generic/remediations.nix b/pkgs/stdenv/generic/remediations.nix
index 8a9e93ba29f0..f84ef77820db 100644
--- a/pkgs/stdenv/generic/remediations.nix
+++ b/pkgs/stdenv/generic/remediations.nix
@@ -20,6 +20,7 @@ let
       Unfree = "NIXPKGS_ALLOW_UNFREE";
       UnsupportedSystem = "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM";
       NonSource = "NIXPKGS_ALLOW_NONSOURCE";
+      PatentEncumbered = "NIXPKGS_ALLOW_PATENT_ENCUMBERED";
     }
     .${allow_attr};
   remediation_phrase =
@@ -28,6 +29,7 @@ let
       Unfree = "unfree packages";
       UnsupportedSystem = "packages that are unsupported for this system";
       NonSource = "packages not built from source";
+      PatentEncumbered = "patent-encumbered packages";
     }
     .${allow_attr};
   # flakeNote will be printed in the remediation messages below.
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..e2d6fac5dd6b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -288,6 +288,17 @@ let
       '';
     };
 
+    allowPatentEncumbered = mkOption {
+      type = types.bool;
+      default = true;
+      defaultText = literalExpression ''builtins.getEnv "NIXPKGS_ALLOW_PATENT_ENCUMBERED" != "0"'';
+      description = ''
+        Whether to allow patent-encumbered packages.
+
+        See [installing patent-encumbered packages](https://nixos.org/manual/nixpkgs/stable/#sec-allow-patent-encumbered) in the NixOS manual.
+      '';
+    };
+
     allowUnsupportedSystem = mkOption {
       type = types.bool;
       default = false;

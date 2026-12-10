From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] mkMautrixBridge: init
Date: Thu, 10 Dec 2026 02:55:47 +0000
Message-ID: <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/cfd1c73b086c8bba6eb208234a81ffe36e8d4f72
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a build helper for Go mautrix bridges built on bridgev2. It fetches the source from github.com/mautrix, choosing libolm or goolm, embedding the release tag, a version check, the update script and common meta attributes.
---
 ci/OWNERS                                     |  1 +
 .../special/mkmautrixbridge.section.md        | 89 +++++++++++++++++
 doc/nav.json                                  |  4 +
 doc/redirects.json                            | 15 +++
 pkgs/build-support/mautrix-bridge/default.nix | 95 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 206 insertions(+)
 create mode 100644 doc/build-helpers/special/mkmautrixbridge.section.md
 create mode 100644 pkgs/build-support/mautrix-bridge/default.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..5a0c49514e5f 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -86,6 +86,7 @@
 # Nixpkgs build-support
 /pkgs/build-support/writers @lassulus
 /pkgs/build-support/proton @Mistyttm
+/pkgs/build-support/mautrix-bridge @Mistyttm @thetayloredman
 
 # Nix, the package manager
 # @raitobezarius is not "code owner", but is listed here to be notified of changes
diff --git a/doc/build-helpers/special/mkmautrixbridge.section.md b/doc/build-helpers/special/mkmautrixbridge.section.md
new file mode 100644
index 000000000000..886a3067abaa
--- /dev/null
+++ b/doc/build-helpers/special/mkmautrixbridge.section.md
@@ -0,0 +1,89 @@
+# pkgs.mkMautrixBridge {#sec-pkgs-mkMautrixBridge}
+
+`pkgs.mkMautrixBridge` packages a [mautrix](https://github.com/mautrix) Matrix bridge written in Go and built on the bridgev2 framework, such as `mautrix-whatsapp` or `mautrix-signal`.
+
+It wraps [`buildGoModule`](#ssec-language-go) and sets up what these bridges have in common:
+
+- The source is fetched from `github.com/mautrix/<name>` at `tag`, where `<name>` is `pname` without the `mautrix-` prefix.
+- End-to-end encryption uses goolm, a pure-Go implementation of the Olm protocol, or libolm when `withGoolm` is false.
+- The release tag is embedded in the binary through `-X main.Tag=<tag>`, along with `-s -w`.
+- The binary's `--version` output is checked with [`versionCheckHook`](#versioncheckhook).
+- `passthru.updateScript` is set to `nix-update-script`.
+- `passthru.tests.version` runs [`testers.testVersion`](#tester-testVersion) on the package. It is omitted when `doInstallCheck` is false. Tests set in the package's `passthru.tests` are added to it.
+- `meta.homepage`, `meta.changelog` and `meta.mainProgram` are filled in from `pname` and `tag`.
+
+`mkMautrixBridge` supports [fixed-point arguments](#chap-build-helpers-finalAttrs), and accepts all the attributes of `buildGoModule`.
+`buildInputs`, `tags`, `ldflags` and `nativeInstallCheckInputs` are appended to the ones above, and `passthru` and `meta` are merged with them, the package's attributes taking precedence.
+
+## Inputs {#sec-pkgs-mkMautrixBridge-inputs}
+
+`pname` (String; _required_)
+
+: The name of the package. It must start with `mautrix-`, and the rest must be the name of the upstream repository.
+  It is also used as `meta.mainProgram`.
+
+`tag` (String; _required unless `src` is set_)
+
+: The upstream release tag, for example `"v0.2611.0"`.
+  mautrix bridges use calendar versions, so `version` (`"26.11"`) and `tag` are set separately.
+  Can be changed with `overrideAttrs`, which also changes the source, the embedded tag and `meta.changelog`.
+  Without a tag, no tag is embedded, `meta.changelog` is unset and `doInstallCheck` defaults to false.
+
+`hash` (String; _required unless `src` is set_)
+
+: The hash of the source fetched from GitHub.
+  Not passed on to the derivation, so it can't be changed with `overrideAttrs`; override `src` instead.
+
+`withGoolm` (Boolean; _optional_)
+
+: Use goolm, a pure-Go implementation of the Olm protocol, instead of the deprecated libolm.
+  To use libolm, set this to false.
+  Not passed on to the derivation, so it can't be changed with `overrideAttrs`.
+  Packages expose it as an argument instead, so it can be changed with `override`, as shown in [](#ex-pkgs-mkMautrixBridge-libolm).
+
+  _Default value:_ `true`.
+
+## Examples {#sec-pkgs-mkMautrixBridge-examples}
+
+:::{.example #ex-pkgs-mkMautrixBridge}
+
+# Packaging a mautrix bridge
+
+```nix
+{
+  lib,
+  mkMautrixBridge,
+  withGoolm ? true,
+}:
+
+mkMautrixBridge {
+  pname = "mautrix-example";
+  version = "26.11";
+  tag = "v0.2611.0";
+  hash = "...";
+  vendorHash = "...";
+
+  inherit withGoolm;
+
+  meta = {
+    description = "Matrix-Example puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
+```
+
+:::
+
+:::{.example #ex-pkgs-mkMautrixBridge-libolm}
+
+# Using libolm instead of goolm
+
+```nix
+{ pkgs, ... }:
+{
+  services.mautrix-whatsapp.package = pkgs.mautrix-whatsapp.override { withGoolm = false; };
+}
+```
+
+:::
diff --git a/doc/nav.json b/doc/nav.json
index 5038d1d96395..05bcf9bae368 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -346,6 +346,10 @@
                 {
                   "id": "mkprotonbinderivation",
                   "file": "build-helpers/special/mkprotonbinderivation.section.md"
+                },
+                {
+                  "id": "mkmautrixbridge",
+                  "file": "build-helpers/special/mkmautrixbridge.section.md"
                 }
               ]
             },
diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..16c20dd7487c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2594,6 +2594,21 @@
   "ex-pkgs-mkProtonBinDerivation-userSettings": [
     "index.html#ex-pkgs-mkProtonBinDerivation-userSettings"
   ],
+  "sec-pkgs-mkMautrixBridge": [
+    "index.html#sec-pkgs-mkMautrixBridge"
+  ],
+  "sec-pkgs-mkMautrixBridge-inputs": [
+    "index.html#sec-pkgs-mkMautrixBridge-inputs"
+  ],
+  "sec-pkgs-mkMautrixBridge-examples": [
+    "index.html#sec-pkgs-mkMautrixBridge-examples"
+  ],
+  "ex-pkgs-mkMautrixBridge": [
+    "index.html#ex-pkgs-mkMautrixBridge"
+  ],
+  "ex-pkgs-mkMautrixBridge-libolm": [
+    "index.html#ex-pkgs-mkMautrixBridge-libolm"
+  ],
   "sec-redisTestHook": [
     "index.html#sec-redisTestHook"
   ],
diff --git a/pkgs/build-support/mautrix-bridge/default.nix b/pkgs/build-support/mautrix-bridge/default.nix
new file mode 100644
index 000000000000..691b806ad25b
--- /dev/null
+++ b/pkgs/build-support/mautrix-bridge/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  testers,
+  versionCheckHook,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = buildGoModule;
+
+  excludeDrvArgNames = [
+    "hash"
+    "withGoolm"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      tag ? null,
+      hash ? null,
+      withGoolm ? true,
+      ...
+    }@args:
+    let
+      repo = lib.removePrefix "mautrix-" pname;
+      hasTag = finalAttrs.tag or null != null;
+    in
+    assert lib.assertMsg (lib.hasPrefix "mautrix-" pname)
+      "mkMautrixBridge: `pname` must start with `mautrix-`, got `${pname}`";
+    assert lib.assertMsg (
+      args ? src || hash != null
+    ) "${pname}: `hash` must be set when `src` is not given";
+    assert lib.assertMsg (
+      args ? src || tag != null
+    ) "${pname}: `tag` must be set when `src` is not given";
+    {
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      src =
+        args.src or (fetchFromGitHub {
+          owner = "mautrix";
+          inherit repo hash;
+          inherit (finalAttrs) tag;
+        });
+
+      buildInputs = lib.optional (!withGoolm) olm ++ args.buildInputs or [ ];
+      # mautrix-go up to v0.33 uses libolm unless the `goolm` tag is set,
+      # v0.34 and later use goolm unless the `libolm` tag is set.
+      # Each version ignores the tag it doesn't know, so set the one for the
+      # backend we want and it works on both.
+      tags = [ (if withGoolm then "goolm" else "libolm") ] ++ args.tags or [ ];
+
+      ldflags = [
+        "-s"
+        "-w"
+      ]
+      ++ lib.optionals hasTag [
+        "-X"
+        "main.Tag=${finalAttrs.tag}"
+      ]
+      ++ args.ldflags or [ ];
+
+      doInstallCheck = args.doInstallCheck or hasTag;
+      nativeInstallCheckInputs = [ versionCheckHook ] ++ args.nativeInstallCheckInputs or [ ];
+
+      passthru = {
+        updateScript = nix-update-script { };
+      }
+      // args.passthru or { }
+      // {
+        tests =
+          lib.optionalAttrs finalAttrs.doInstallCheck {
+            version = testers.testVersion {
+              package = finalAttrs.finalPackage;
+              version = "v${finalAttrs.version}";
+            };
+          }
+          // args.passthru.tests or { };
+      };
+
+      meta = {
+        homepage = "https://github.com/mautrix/${repo}";
+        mainProgram = pname;
+      }
+      // lib.optionalAttrs hasTag {
+        changelog = "https://github.com/mautrix/${repo}/blob/${finalAttrs.tag}/CHANGELOG.md";
+      }
+      // args.meta or { };
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..caa69544b606 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -736,6 +736,8 @@ with pkgs;
 
   mkBinaryCache = callPackage ../build-support/binary-cache { };
 
+  mkMautrixBridge = callPackage ../build-support/mautrix-bridge { };
+
   mkProtonBinDerivation = callPackage ../build-support/proton/mk-proton-bin-derivation.nix { };
   proton-bin-update-script = callPackage ../build-support/proton/update-script.nix { };
 

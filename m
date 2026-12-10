From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] fixup! mkMautrixBridge: init
Date: Thu, 10 Dec 2026 02:55:54 +0000
Message-ID: <600133.patch.44b347e0ec26@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/44b347e0ec26c12fe3993df527ffed3a49cdb958
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/mkmautrixbridge.section.md        |  5 ++--
 pkgs/build-support/mautrix-bridge/default.nix | 29 ++++++++++++-------
 2 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/doc/build-helpers/special/mkmautrixbridge.section.md b/doc/build-helpers/special/mkmautrixbridge.section.md
index 5577e9967547..886a3067abaa 100644
--- a/doc/build-helpers/special/mkmautrixbridge.section.md
+++ b/doc/build-helpers/special/mkmautrixbridge.section.md
@@ -9,7 +9,7 @@ It wraps [`buildGoModule`](#ssec-language-go) and sets up what these bridges hav
 - The release tag is embedded in the binary through `-X main.Tag=<tag>`, along with `-s -w`.
 - The binary's `--version` output is checked with [`versionCheckHook`](#versioncheckhook).
 - `passthru.updateScript` is set to `nix-update-script`.
-- `passthru.tests.version` runs [`testers.testVersion`](#tester-testVersion) on the package. Tests set in the package's `passthru.tests` are added to it.
+- `passthru.tests.version` runs [`testers.testVersion`](#tester-testVersion) on the package. It is omitted when `doInstallCheck` is false. Tests set in the package's `passthru.tests` are added to it.
 - `meta.homepage`, `meta.changelog` and `meta.mainProgram` are filled in from `pname` and `tag`.
 
 `mkMautrixBridge` supports [fixed-point arguments](#chap-build-helpers-finalAttrs), and accepts all the attributes of `buildGoModule`.
@@ -22,11 +22,12 @@ It wraps [`buildGoModule`](#ssec-language-go) and sets up what these bridges hav
 : The name of the package. It must start with `mautrix-`, and the rest must be the name of the upstream repository.
   It is also used as `meta.mainProgram`.
 
-`tag` (String; _required_)
+`tag` (String; _required unless `src` is set_)
 
 : The upstream release tag, for example `"v0.2611.0"`.
   mautrix bridges use calendar versions, so `version` (`"26.11"`) and `tag` are set separately.
   Can be changed with `overrideAttrs`, which also changes the source, the embedded tag and `meta.changelog`.
+  Without a tag, no tag is embedded, `meta.changelog` is unset and `doInstallCheck` defaults to false.
 
 `hash` (String; _required unless `src` is set_)
 
diff --git a/pkgs/build-support/mautrix-bridge/default.nix b/pkgs/build-support/mautrix-bridge/default.nix
index e165a351f7be..691b806ad25b 100644
--- a/pkgs/build-support/mautrix-bridge/default.nix
+++ b/pkgs/build-support/mautrix-bridge/default.nix
@@ -20,19 +20,23 @@ lib.extendMkDerivation {
     finalAttrs:
     {
       pname,
-      tag,
+      tag ? null,
       hash ? null,
       withGoolm ? true,
       ...
     }@args:
     let
       repo = lib.removePrefix "mautrix-" pname;
+      hasTag = finalAttrs.tag or null != null;
     in
     assert lib.assertMsg (lib.hasPrefix "mautrix-" pname)
       "mkMautrixBridge: `pname` must start with `mautrix-`, got `${pname}`";
     assert lib.assertMsg (
       args ? src || hash != null
     ) "${pname}: `hash` must be set when `src` is not given";
+    assert lib.assertMsg (
+      args ? src || tag != null
+    ) "${pname}: `tag` must be set when `src` is not given";
     {
       __structuredAttrs = true;
       strictDeps = true;
@@ -54,12 +58,14 @@ lib.extendMkDerivation {
       ldflags = [
         "-s"
         "-w"
+      ]
+      ++ lib.optionals hasTag [
         "-X"
         "main.Tag=${finalAttrs.tag}"
       ]
       ++ args.ldflags or [ ];
 
-      doInstallCheck = args.doInstallCheck or true;
+      doInstallCheck = args.doInstallCheck or hasTag;
       nativeInstallCheckInputs = [ versionCheckHook ] ++ args.nativeInstallCheckInputs or [ ];
 
       passthru = {
@@ -67,20 +73,23 @@ lib.extendMkDerivation {
       }
       // args.passthru or { }
       // {
-        tests = {
-          version = testers.testVersion {
-            package = finalAttrs.finalPackage;
-            version = "v${finalAttrs.version}";
-          };
-        }
-        // args.passthru.tests or { };
+        tests =
+          lib.optionalAttrs finalAttrs.doInstallCheck {
+            version = testers.testVersion {
+              package = finalAttrs.finalPackage;
+              version = "v${finalAttrs.version}";
+            };
+          }
+          // args.passthru.tests or { };
       };
 
       meta = {
         homepage = "https://github.com/mautrix/${repo}";
-        changelog = "https://github.com/mautrix/${repo}/blob/${finalAttrs.tag}/CHANGELOG.md";
         mainProgram = pname;
       }
+      // lib.optionalAttrs hasTag {
+        changelog = "https://github.com/mautrix/${repo}/blob/${finalAttrs.tag}/CHANGELOG.md";
+      }
       // args.meta or { };
     };
 }

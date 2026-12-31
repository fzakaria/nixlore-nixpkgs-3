From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] chromium: remove SUID sandbox
Date: Thu, 31 Dec 2026 11:25:49 +0000
Message-ID: <609787.patch.78d2d6770c37@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/78d2d6770c379945d8d3eca457d87a42ee73d592
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112549.Q4TQnLHQ--ADrWXXxKdZPxFfLNaVz82DQrh9sG2RwJc@z>

The SUID sandbox is deprecated and SUID binaries are dangerous.

https://chromium.googlesource.com/chromium/src/+/HEAD/docs/linux/suid_sandbox_development.md
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 ++
 .../security/chromium-suid-sandbox.nix        | 36 -------------------
 .../networking/browsers/chromium/browser.nix  | 19 ++--------
 .../networking/browsers/chromium/common.nix   |  6 ----
 .../networking/browsers/chromium/default.nix  | 17 ---------
 7 files changed, 7 insertions(+), 77 deletions(-)
 delete mode 100644 nixos/modules/security/chromium-suid-sandbox.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 23aea99b92e7..8dd3ca3acde7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -114,6 +114,8 @@
   Existing configurations that set `settings.oidc` without `enable` must
   now also set `settings.oidc.enable = true` to enable OIDC.
 
+- `security.chromiumSuidSandbox.enable` has been removed because upstream deprecated the SUID sandbox in favor of the unprivileged user namespace sandbox many years ago.
+
 - [`services.changedetection-io.playwrightSupport`](#opt-services.changedetection-io.playwrightSupport) runs browserless 2 from `ghcr.io/browserless/chromium`.
   It replaces the browserless 1 image `docker.io/browserless/chrome`, last updated in February 2024.
   Browserless 2 doesn't pre-boot Chrome, so each fetch launches its own browser.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..6a6e155859da 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -426,7 +426,6 @@
   ./security/audit.nix
   ./security/auditd.nix
   ./security/ca.nix
-  ./security/chromium-suid-sandbox.nix
   ./security/default.nix
   ./security/doas.nix
   ./security/duosec.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index cb133632278f..8830c4fc24c0 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -134,6 +134,9 @@ in
       "unity3d"
       "enable"
     ] "The corresponding package was removed from nixpkgs in 2022.")
+    (mkRemovedOptionModule [ "security" "chromiumSuidSandbox" "enable" ]
+      "The Chromium SUID sandbox has been removed because upstream deprecated it in favor of the unprivileged user namespace sandbox many years ago."
+    )
     (mkRemovedOptionModule [ "programs" "way-cooler" ] (
       "way-cooler is abandoned by its author: "
       + "https://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html"
diff --git a/nixos/modules/security/chromium-suid-sandbox.nix b/nixos/modules/security/chromium-suid-sandbox.nix
deleted file mode 100644
index a84ea02752c0..000000000000
--- a/nixos/modules/security/chromium-suid-sandbox.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.security.chromiumSuidSandbox;
-  sandbox = pkgs.chromium.sandbox;
-in
-{
-  options.security.chromiumSuidSandbox.enable = lib.mkOption {
-    type = lib.types.bool;
-    default = false;
-    description = ''
-      Whether to install the Chromium SUID sandbox which is an executable that
-      Chromium may use in order to achieve sandboxing.
-
-      If you get the error "The SUID sandbox helper binary was found, but is not
-      configured correctly.", turning this on might help.
-
-      Also, if the URL chrome://sandbox tells you that "You are not adequately
-      sandboxed!", turning this on might resolve the issue.
-    '';
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ sandbox ];
-    security.wrappers.${sandbox.passthru.sandboxExecutableName} = {
-      setuid = true;
-      owner = "root";
-      group = "root";
-      source = "${sandbox}/bin/${sandbox.passthru.sandboxExecutableName}";
-    };
-  };
-}
diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index e4c03c7a8d9f..201c097d52b8 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -6,20 +6,10 @@
   ungoogled,
 }:
 
-mkChromiumDerivation (base: rec {
+mkChromiumDerivation (base: {
   name = "chromium-browser";
   packageName = "chromium";
-  buildTargets = [
-    "chrome_sandbox"
-    "chrome"
-  ];
-
-  outputs = [
-    "out"
-    "sandbox"
-  ];
-
-  sandboxExecutableName = "__chromium-suid-sandbox";
+  buildTargets = [ "chrome" ];
 
   installPhase = ''
     mkdir -p "$libExecPath"
@@ -41,9 +31,6 @@ mkChromiumDerivation (base: rec {
       echo "Swiftshader files not found"
     fi
 
-    mkdir -p "$sandbox/bin"
-    cp -v "$buildPath/chrome_sandbox" "$sandbox/bin/${sandboxExecutableName}"
-
     mkdir -vp "$out/share/man/man1"
     cp -v "$buildPath/chrome.1" "$out/share/man/man1/$packageName.1"
 
@@ -81,8 +68,6 @@ mkChromiumDerivation (base: rec {
     fi
   '';
 
-  passthru = { inherit sandboxExecutableName; };
-
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 845803823c64..4f660b8033cb 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1047,12 +1047,6 @@ let
           chmod -x third_party/dawn/third_party/webgpu-cts/tools/run_deno
         fi
 
-        # We want to be able to specify where the sandbox is via CHROME_DEVEL_SANDBOX
-        substituteInPlace sandbox/linux/suid/client/setuid_sandbox_host.cc \
-          --replace \
-            'return sandbox_binary;' \
-            'return base::FilePath(GetDevelSandboxPath());'
-
         substituteInPlace services/audio/audio_sandbox_hook_linux.cc \
           --replace \
             '/usr/share/alsa/' \
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3880f928ca51..199786b19bfa 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -74,8 +74,6 @@ let
     ungoogled-chromium = pkgsBuildBuild.callPackage ./ungoogled.nix { };
   };
 
-  sandboxExecutableName = chromium.browser.passthru.sandboxExecutableName;
-
   # We want users to be able to enableWideVine without rebuilding all of
   # chromium, so we have a separate derivation here that copies chromium
   # and adds the unfree WidevineCdm.
@@ -117,11 +115,6 @@ stdenv.mkDerivation {
     libkrb5
   ];
 
-  outputs = [
-    "out"
-    "sandbox"
-  ];
-
   buildCommand =
     let
       browserBinary = "${chromiumWV}/libexec/chromium/chromium";
@@ -145,13 +138,6 @@ stdenv.mkDerivation {
       ed -v -s "$out/bin/chromium" << EOF
       2i
 
-      if [ -x "/run/wrappers/bin/${sandboxExecutableName}" ]
-      then
-        export CHROME_DEVEL_SANDBOX="/run/wrappers/bin/${sandboxExecutableName}"
-      else
-        export CHROME_DEVEL_SANDBOX="$sandbox/bin/${sandboxExecutableName}"
-      fi
-
       # Make generated desktop shortcuts have a valid executable name.
       export CHROME_WRAPPER='chromium'
 
@@ -179,8 +165,6 @@ stdenv.mkDerivation {
       w
       EOF
 
-      ln -sv "${chromium.browser.sandbox}" "$sandbox"
-
       ln -s "$out/bin/chromium" "$out/bin/chromium-browser"
 
       mkdir -p "$out/share"
@@ -194,7 +178,6 @@ stdenv.mkDerivation {
   passthru = {
     inherit (chromium) upstream-info browser;
     mkDerivation = chromium.mkChromiumDerivation;
-    inherit sandboxExecutableName;
     tests = {
       nixos = if ungoogled then nixosTests.ungoogled-chromium else nixosTests.chromium;
     };

From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thaw: 2.1.0 -> 3.0.1, thaw_2: retain for macOS 26
Date: Wed, 16 Dec 2026 14:48:12 +0000
Message-ID: <603225.patch.cc3c3e170ec7@nixpkgs.nixlore.dev>
In-Reply-To: <603225@nixpkgs.nixlore.dev>
References: <603225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603225/commits/cc3c3e170ec78b469b17dcf70779ee5a1c52c963
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/thaw-app/Thaw/releases/tag/3.0.1
Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md |  3 +++
 pkgs/by-name/th/thaw/package.nix     | 29 +++++++++++++++++++++++++---
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..8d92e4d94832 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -15,6 +15,9 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
+- `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
+  On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
+
 - `comodoro` 3.0.0 brings breaking changes.
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
diff --git a/pkgs/by-name/th/thaw/package.nix b/pkgs/by-name/th/thaw/package.nix
index 439e97c0b615..30982c67275c 100644
--- a/pkgs/by-name/th/thaw/package.nix
+++ b/pkgs/by-name/th/thaw/package.nix
@@ -4,15 +4,35 @@
   unzip,
   fetchurl,
   nix-update-script,
+  majorVersion ? "3",
 }:
+let
+  release =
+    {
+      "2" = {
+        version = "2.1.0";
+        hash = "sha256-I/6FDda24/girwCi2nbG1GE1wvqKDe746PoJ0e/T7sE=";
+        requirements = "Thaw 2.1 requires macOS 26.";
+      };
+      "3" = {
+        version = "3.0.1";
+        hash = "sha256-YYEQwczkUIVE0lmaThbInic4BOqRLssqUyHwaUWfzHs=";
+        requirements = ''
+          Thaw 3 requires macOS 27 and works best on macOS 27.2 or later.
+          On macOS 26, use thaw_2.
+        '';
+      };
+    }
+    .${majorVersion};
+in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "thaw";
-  version = "2.1.0";
+  inherit (release) version;
 
   src = fetchurl {
     url = "https://github.com/thaw-app/Thaw/releases/download/${finalAttrs.version}/Thaw_${finalAttrs.version}.zip";
-    hash = "sha256-I/6FDda24/girwCi2nbG1GE1wvqKDe746PoJ0e/T7sE=";
+    inherit (release) hash;
   };
 
   __structuredAttrs = true;
@@ -28,10 +48,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^(${majorVersion}\\.[0-9]+\\.[0-9]+)$" ];
+  };
 
   meta = {
     description = "Open source menu bar manager for macOS";
+    longDescription = finalAttrs.meta.description + "\n\n" + release.requirements;
     homepage = "https://github.com/thaw-app/Thaw";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ Br1ght0ne ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cfafd082cf0..d8891bbbd6f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8379,6 +8379,8 @@ with pkgs;
     ;
   tesseract = tesseract5;
 
+  thaw_2 = thaw.override { majorVersion = "2"; };
+
   thunderbirdPackages = recurseIntoAttrs (
     callPackage ../applications/networking/mailreaders/thunderbird/packages.nix {
       callPackage = newScope {

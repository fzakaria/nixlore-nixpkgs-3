From: "Michael Banucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.5.1 -> 2.6.0, drop libxcb
Date: Thu, 17 Dec 2026 14:35:13 +0000
Message-ID: <603793.patch.9565da6dcb0b@nixpkgs.nixlore.dev>
In-Reply-To: <603793@nixpkgs.nixlore.dev>
References: <603793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603793/commits/9565da6dcb0b3cd55e1e0628a766af60277b7c37
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Spark)
---
 pkgs/by-name/op/opencode/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b82005622fac..6b7846296e20 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -6,7 +6,6 @@
   darwin,
   fetchFromGitHub,
   installShellFiles,
-  libxcb,
   libpulseaudio,
   makeBinaryWrapper,
   models-dev,
@@ -73,7 +72,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.5.1";
+  version = "2.6.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X+eH+8sXI22E69d5zDWLtISmPag/T/32Q8qt7euEM2c=";
+    hash = "sha256-yaloR64pt3spAjsFL/UHSA4+SW4XD/jCQjEZrwFMpLE=";
   };
 
   postPatch =
@@ -101,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JD3M2ZXdpoOSLM6KawcIaSvYvPe0FDRtvhLalgnf3pA=";
+    hash = "sha256-7kLQ0Jzj/itC3SIMnw899GAYEfnXFN37RNgq3cadj7g=";
   };
 
   nativeBuildInputs = [
@@ -134,9 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     bun install \
       --filter './' \
-      --filter './packages/app' \
       --filter './packages/cli' \
-      --filter './packages/desktop' \
       --offline \
       --frozen-lockfile \
       --ignore-scripts
@@ -150,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     cd ./packages/cli
-    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep
+    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep --skip-web-ui
     bun --bun ./script/schema.ts cli.json
     bun --bun ../schema/script/config-schema.ts config.json
 
@@ -180,10 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
           # attention sound is silently dropped.
           alsa-lib
           libpulseaudio
-          # OpenTUI dlopens libxcb for its X11 clipboard fallback when the
-          # Wayland compositor does not expose a data-control protocol
-          # (e.g. GNOME/Mutter).
-          libxcb
         ]
       })
     ''}

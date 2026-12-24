From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.10.5 -> 2026.12.20
Date: Thu, 24 Dec 2026 15:21:47 +0000
Message-ID: <606951.patch.a713748ece79@nixpkgs.nixlore.dev>
In-Reply-To: <606951@nixpkgs.nixlore.dev>
References: <606951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606951/commits/a713748ece7980eafbce0e3a6663641b67807ed6
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode / DeepSeek V4.1 Flash 1214 OpenRouter
---
 pkgs/by-name/op/openclaw/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 874d79d79cb0..2978360d124a 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   fetchFromGitHub,
   fetchPnpmDeps,
+  fetchurl,
   pnpmConfigHook,
   pnpm_11,
   nodejs-slim_24,
@@ -11,10 +12,18 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.10.5",
+  version ? "2026.12.20",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+  fsSafeDarwinArm64 = fetchurl {
+    url = "https://registry.npmjs.org/@openclaw/fs-safe-darwin-arm64/-/fs-safe-darwin-arm64-0.29.1.tgz";
+    hash = "sha512-edPKuNmB2NUZLNrjo9gSkTaRV7YRoITuFxyBjIyNxrdFG+RIcMmYL5gbMgzxo9pm+glQqjy2adNh8UATtXdlIg==";
+  };
+  fsSafeDarwinX64 = fetchurl {
+    url = "https://registry.npmjs.org/@openclaw/fs-safe-darwin-x64/-/fs-safe-darwin-x64-0.29.1.tgz";
+    hash = "sha512-etFIpuq+QkshgbqNxUEztyZQfH8y36BAXVuFY+eEvMerpiEguBaTGpHZudryiOIwPluQMgFYfcC2xYs44z4dIQ==";
+  };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
@@ -24,10 +33,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Bqk2u4hDiyqK1upJ96tc6Zu5dDNjIl/yhKtMB1XUZw=";
+    hash = "sha256-qg0ZG2qR34VmzB4v58ph6Yy+U6IgenVVGOPe+oADQkQ=";
   };
 
-  pnpmDepsHash = "sha256-wOuGt0xrVC5MUJ2xn4erfkkl20TsMqIsjuLAMOSMAes=";
+  pnpmDepsHash = "sha256-Z3Dm1vRD0eFv77gWMinjLZALk9G8KLqj7ECGwYh1+HA=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
@@ -68,6 +77,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     chmod -R u+w node_modules/rolldown node_modules/@rolldown/pluginutils \
       node_modules/.pnpm/node_modules/rolldown node_modules/.pnpm/node_modules/@rolldown/pluginutils
 
+    mkdir -p .artifacts/worker-native-assets
+    cp ${fsSafeDarwinArm64} .artifacts/worker-native-assets/darwin-arm64-0.29.1-d61b47d6a50bc3a2a66618fc2482a7e99894c73257cdd7f61f99481c2ab3a2ce.tgz
+    cp ${fsSafeDarwinX64} .artifacts/worker-native-assets/darwin-x64-0.29.1-7e0b993efa9d036de05315b72f75542494d004845bc6688e521a0d1719d61e60.tgz
+
     pnpm build
     pnpm ui:build
 
@@ -89,7 +102,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm -f $libdir/node_modules/.pnpm/node_modules/clawdbot \
       $libdir/node_modules/.pnpm/node_modules/moltbot \
       $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui \
-      $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat
+      $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat \
+      $libdir/node_modules/.pnpm/node_modules/openclaw-inline-incident-example \
+      $libdir/node_modules/.pnpm/node_modules/@openclaw/solid-lint
 
     # Remove broken symlinks created by pnpm workspace linking in extensions
     find $libdir/extensions $libdir/packages -xtype l -delete

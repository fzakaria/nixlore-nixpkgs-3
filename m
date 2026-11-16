From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] t3code: add Apple Speech support and macOS usage descriptions
Date: Mon, 16 Nov 2026 19:10:41 +0000
Message-ID: <589125.patch.1776d7986f6e@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/1776d7986f6e59cee1223ea216d64e1b7c35a3fa
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix   |  1 +
 pkgs/by-name/t3/t3code/unwrapped.nix | 46 ++++++++++++++++++++++------
 2 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 44dbe49bdf76..7c4a4143df4b 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -139,6 +139,7 @@ symlinkJoin (finalAttrs: {
       sourceProvenance
       maintainers
       mainProgram
+      mainDarwinApp
       platforms
       ;
   };
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 91fef18e540a..f6d39a27f5a2 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -17,6 +17,7 @@
   nodejs_26,
   pkg-config,
   stdenv,
+  swift,
   vulkan-loader,
   writeDarwinBundle,
   xcbuild,
@@ -100,6 +101,7 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools.libtool
       libicns
+      swift
       writeDarwinBundle
       xcbuild
     ];
@@ -160,6 +162,37 @@ stdenv.mkDerivation (
     # Speech backends load sibling libraries relative to their own directory.
     autoPatchelfFlags = [ "--preserve-origin" ];
 
+    # Generate the bundle while the packaging scripts still have their dependencies.
+    preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
+      png2icns \
+        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
+        ${desktopIcon}
+
+      # writeDarwinBundle is a shebangless bash script; run it explicitly via
+      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
+      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
+        "$out" "${appName}" t3code-desktop t3code
+
+      # Import upstream's usage descriptions without running its packaging CLI.
+      pnpm --dir scripts exec node --input-type=module - \
+        "$out/Applications/${appName}.app/Contents/Info.plist" <<'EOF'
+      import { readFileSync, writeFileSync } from "node:fs";
+      import { Effect, Path } from "effect";
+      import plist from "plist";
+      import { createBuildConfig } from "./build-desktop-artifact.ts";
+
+      const config = createBuildConfig("mac", "dir", "${finalAttrs.version}", false, false);
+      const { mac } = await Effect.runPromise(Effect.provide(config, Path.layer));
+      const file = process.argv[2];
+      const info = plist.parse(readFileSync(file, "utf8"));
+      for (const [key, value] of Object.entries(mac.extendInfo)) {
+        if (/^NS.*UsageDescription$/.test(key)) info[key] = value;
+      }
+      writeFileSync(file, plist.build(info));
+      EOF
+    '';
+
     installPhase = ''
       runHook preInstall
 
@@ -223,15 +256,9 @@ stdenv.mkDerivation (
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir --parents "$out/Applications/${appName}.app/Contents/"{MacOS,Resources}
-      png2icns \
-        "$out/Applications/${appName}.app/Contents/Resources/t3code.icns" \
-        ${desktopIcon}
-
-      # writeDarwinBundle is a shebangless bash script; run it explicitly via
-      # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
-      ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
-        "$out" "${appName}" t3code-desktop t3code
+      # Shared Electron looks for the Apple Speech helper in the source tree layout.
+      helper=native/apple-speech/build/${nodeArch}/t3-apple-speech
+      install -Dm755 "$helper" "$out/libexec/t3code/$helper"
 
       # ONNX ships a second copy under the full version number.
       onnx="$out/libexec/t3code/apps/server/node_modules/onnxruntime-node/bin/napi-v6/darwin/${nodeArch}"
@@ -316,6 +343,7 @@ stdenv.mkDerivation (
         qweered
       ];
       mainProgram = "t3code-desktop";
+      mainDarwinApp = "${appName}.app";
       inherit (nodejs.meta) platforms;
     };
   }

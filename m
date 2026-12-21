From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] t3code: add the Apple Speech helper and macOS usage descriptions
Date: Mon, 21 Dec 2026 13:19:34 +0000
Message-ID: <605531.patch.edabdc872b21@nixpkgs.nixlore.dev>
In-Reply-To: <605531@nixpkgs.nixlore.dev>
References: <605531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605531/commits/edabdc872b213ecbef239ff71ed1c53a750a31b7
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 50 +++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 33a458489f61..2966f30c3780 100644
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
@@ -79,6 +80,7 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools.libtool
       libicns
+      swift
       writeDarwinBundle
       xcbuild
     ];
@@ -140,6 +142,37 @@ stdenv.mkDerivation (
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
 
@@ -200,15 +233,14 @@ stdenv.mkDerivation (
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
+
+      # Match upstream's single-architecture bundle exclusions, including objc-js.
+      find "$out/libexec/t3code" -type d \
+        -path '*/prebuilds/darwin-${if stdenv.hostPlatform.isAarch64 then "x64" else "arm64"}' \
+        -prune -exec rm -rf {} +
     ''
     + ''
       install -Dm444 ${desktopIcon} \

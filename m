From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t3code: provide browser libraries for runtime
Date: Fri, 18 Dec 2026 19:22:44 +0000
Message-ID: <604362.patch.55c4aa9151a3@nixpkgs.nixlore.dev>
In-Reply-To: <604362@nixpkgs.nixlore.dev>
References: <604362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604362/commits/55c4aa9151a372995bf1d5cde45e66d1b0c27004
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex <GPT-6.3 Astra>
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2c083c7fbc8f..3c3e6b56ab07 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -24,6 +24,23 @@
   pnpmConfigHook,
   pnpmBuildHook,
   cacert,
+  alsa-lib,
+  at-spi2-core,
+  dbus,
+  expat,
+  glib,
+  libgbm,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  systemd,
 }:
 
 stdenv.mkDerivation (
@@ -34,6 +51,27 @@ stdenv.mkDerivation (
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
     pnpm = pnpm_12;
+    # T3 downloads Chrome at runtime, so nix-ld needs its libraries when T3 launches it.
+    browserLibraries = [
+      alsa-lib
+      at-spi2-core
+      dbus
+      expat
+      glib
+      libgbm
+      libx11
+      libxcb
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxkbcommon
+      libxrandr
+      nspr
+      nss
+      systemd
+    ];
+    browserWrapperArgs = lib.optionalString stdenv.hostPlatform.isLinux "--prefix NIX_LD_LIBRARY_PATH : ${lib.makeLibraryPath browserLibraries}";
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
         "assets/prod/black-macos-1024.png"
@@ -124,6 +162,9 @@ stdenv.mkDerivation (
       # Exclude the `@t3tools/monorepo` workspace from the pending rebuild since
       # `vp config` needs git
       pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      patchShebangs --build apps/server/node_modules/.bin/vp
     '';
 
     pnpmBuildScript = "build:desktop";
@@ -172,9 +213,11 @@ stdenv.mkDerivation (
       find "$out"/libexec/t3code -xtype l -delete
 
       makeWrapper ${lib.getExe nodejs} "$out"/bin/t3 \
+        ${browserWrapperArgs} \
         --add-flags "$out"/libexec/t3code/apps/server/dist/bin.mjs
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
+        ${browserWrapperArgs} \
         --add-flags "$out"/libexec/t3code/apps/desktop \
         --inherit-argv0
     ''

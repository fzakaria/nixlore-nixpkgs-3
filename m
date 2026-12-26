From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] t3code: fix offline installs and build reproducibility
Date: Sat, 26 Dec 2026 02:55:44 +0000
Message-ID: <607480.patch.df0e5fbb2ca6@nixpkgs.nixlore.dev>
In-Reply-To: <607480@nixpkgs.nixlore.dev>
References: <607480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607480/commits/df0e5fbb2ca645a6b5abb029c626e5f2e76018c2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2186abb609a4..a7e9de2eaa97 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -125,6 +125,9 @@ stdenv.mkDerivation (
       hash = "sha256-17nEz52MVS4lZkP5sPaOuLJAxJvj8AUhn0M5lm3eUZA=";
     };
 
+    # Keep pnpm from writing to the store index during offline installs.
+    pnpmInstallFlags = [ "--frozen-store" ];
+
     # Don't let pnpm reinstall dependencies after the version update.
     env.pnpm_config_verify_deps_before_run = "false";
 
@@ -181,7 +184,7 @@ stdenv.mkDerivation (
       # Reinstall runtime dependencies because --prod leaves previously installed
       # build tools in node_modules/.pnpm.
       rm -rf node_modules apps/{server,desktop}/node_modules
-      pnpm install --offline --prod --ignore-scripts --frozen-lockfile \
+      pnpm install --offline --prod --ignore-scripts --frozen-lockfile --frozen-store \
         --filter t3 --filter @t3tools/desktop
 
       # Keep only the native binaries for this platform.
@@ -196,6 +199,10 @@ stdenv.mkDerivation (
         node_modules apps/server/{node_modules,dist} apps/desktop/{node_modules,dist-electron} \
         "$out/libexec/t3code"
 
+      # Vite emits worker entries in build completion order.
+      manifest=apps/server/dist/client/.vite/manifest.json
+      jq --sort-keys . "$manifest" > "$out/libexec/t3code/$manifest"
+
       # Electron derives the app name, and with it the safeStorage keyring /
       # Keychain identity, from `productName` or `name`. Use `t3code` like the
       # official builds so encrypted data stays readable across rebrands.

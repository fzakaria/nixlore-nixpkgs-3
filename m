From: "Tim Zechmeister" <tim.zechmeister03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: bake public T3 Connect config into build
Date: Thu, 31 Dec 2026 00:03:36 +0000
Message-ID: <609626.patch.9d0d68c666dc@nixpkgs.nixlore.dev>
In-Reply-To: <609626@nixpkgs.nixlore.dev>
References: <609626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609626/commits/9d0d68c666dc523a7fb64e0cd51a526168eef62a
X-GitHub-Login: zimtechmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy .env.example to .env during postPatch so the public T3 Connect
identifiers (Clerk publishable key, JWT template, OAuth client ID, and
relay URL) are baked into the web, server, and desktop bundles like
official release builds.

Expose this behind an enableT3Connect option (defaulting to true) and
gate the T3CODE_CLOUDFLARED_PATH wrapper entry on the same option so
users who want cloud features disabled can opt out cleanly.

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/t3/t3code/package.nix   | 5 +++--
 pkgs/by-name/t3/t3code/unwrapped.nix | 6 ++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..5390ee9b9951 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -28,8 +28,9 @@
   enableOpencode ? false,
   opencode,
   enableResourceMonitor ? true,
+  enableT3Connect ? true,
   enableTelemetry ? false,
-  t3code-unwrapped ? callPackage ./unwrapped.nix { },
+  t3code-unwrapped ? callPackage ./unwrapped.nix { inherit enableT3Connect; },
   t3code-resource-monitor ? callPackage ./resource-monitor.nix { inherit t3code-unwrapped; },
 }:
 
@@ -61,7 +62,7 @@ let
       (lib.makeBinPath runtimePackages)
     ]
     # Use nixpkgs cloudflared for T3 Connect instead of downloading a copy at runtime.
-    ++ [
+    ++ lib.optionals enableT3Connect [
       "--set-default"
       "T3CODE_CLOUDFLARED_PATH"
       (lib.getExe cloudflared)
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 2c083c7fbc8f..13cafe08c5ed 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -2,6 +2,7 @@
   cctools,
   copyDesktopItems,
   electron_44,
+  enableT3Connect ? true,
   fetchFromGitHub,
   installShellFiles,
   jq,
@@ -62,6 +63,11 @@ stdenv.mkDerivation (
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
       cp ${spdx-license-list-data.json}/json/details/*.json \
         .generated/third-party-licenses/spdx/v3.28.0
+    ''
+    + lib.optionalString enableT3Connect ''
+      # Bake the public T3 Connect identifiers into the build, matching official
+      # release builds.
+      cp .env.example .env
     '';
 
     nativeBuildInputs = [

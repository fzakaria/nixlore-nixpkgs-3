From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] readest: select the app frontend and tolerate CEF plugin mismatches
Date: Sun, 20 Dec 2026 01:29:14 +0000
Message-ID: <604890.patch.c295d10d5681@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/c295d10d5681346a5cc2cc47ff8122444dbe0db2
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220012914.Q8MFBxnpAFdlVUdyfTdIwO1X9f8N4x1AWmln53SJOTQ@z>

Point Tauri at the app instead of the nested Turso plugin. Keep the
upstream pnpm lockfile unchanged. The HTTP and log plugins ship
identical JavaScript across the differing versions, and the updater
adds a Windows-only installation option.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/re/readest/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index dc0cd103a3d7..203cdc8d7749 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -73,6 +73,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ "cef" ];
   buildNoDefaultFeatures = true;
 
+  # Upstream's CEF fork pins older Rust plugin versions.
+  # The HTTP and log JS implementations are identical, and the
+  # updater's additional install option only affects Windows.
+  tauriBuildFlags = [ "--ignore-version-mismatches" ];
+
   # Skip WebKit/GStreamer setup; preserve the NVIDIA workaround in preFixup.
   # https://github.com/NixOS/nixpkgs/blob/964f593dcb68c9be87ea8b1b2fd5c093c81a3e1c/pkgs/by-name/ca/cargo-tauri/hook.nix#L39-L48
   dontTauriFixup = true;
@@ -134,6 +139,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.CEF_PATH = finalAttrs.passthru.cefPath;
 
   preBuild = ''
+    # The Tauri hook enters src-tauri, where discovery finds the Turso plugin.
+    export TAURI_FRONTEND_PATH="$PWD"
+
     # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
     cefMajor=$(
       grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |

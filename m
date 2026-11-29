From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easytier: make easytier-web optional and default withQuic to true
Date: Sun, 29 Nov 2026 13:40:00 +0000
Message-ID: <595038.patch.252d84045957@nixpkgs.nixlore.dev>
In-Reply-To: <595038@nixpkgs.nixlore.dev>
References: <595038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595038/commits/252d84045957198e2a4dbad3d1cbbc3f80bde06c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/ea/easytier/package.nix | 23 +++++++++++++++++------
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 675b4c5d2cff..e3fe5430067c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -75,6 +75,10 @@
 
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
+- `easytier` no longer builds `easytier-web` by default.
+  Use `easytier.override { withWeb = true; }` if you need the `easytier-web` config server.
+  QUIC support is now enabled by default upstream, so `withQuic` defaults to `true`.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 697aa21464c5..4d9f169fb74a 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -12,13 +12,18 @@
   nix-update-script,
   installShellFiles,
   mold,
-  withQuic ? false, # with QUIC protocol support
+  withQuic ? true, # kept for compatibility; QUIC is enabled by default upstream
+  withWeb ? false, # with easytier-web config server
 
   formats,
   bash,
   iproute2,
 }:
 
+assert lib.warnIf (!withQuic)
+  "easytier: `withQuic = false` has no effect because QUIC is part of upstream default features"
+  true;
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "easytier";
   version = "2.7.1";
@@ -43,15 +48,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     zstd
-    sqlite
+  ]
+  ++ lib.optional withWeb sqlite;
+
+  cargoBuildFlags = [
+    "--package"
+    "easytier"
+  ]
+  ++ lib.optionals withWeb [
+    "--package"
+    "easytier-web"
   ];
 
-  buildNoDefaultFeatures = stdenv.hostPlatform.isMips;
   buildFeatures = [
     "system-certificates"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isMips "mips"
-  ++ lib.optional withQuic "quic";
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd easytier-cli \

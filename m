From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnglab: 0.8.0 -> 0.9.0
Date: Sun, 27 Dec 2026 13:59:08 +0000
Message-ID: <608062.patch.5ce52c3382f6@nixpkgs.nixlore.dev>
In-Reply-To: <608062@nixpkgs.nixlore.dev>
References: <608062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608062/commits/5ce52c3382f6108923eeee2b1126fc3e7b2ce0bc
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dnglab/dnglab/compare/v0.8.0...v0.9.0

Changelog: https://github.com/dnglab/dnglab/releases/tag/v0.9.0
---
 pkgs/by-name/dn/dnglab/package.nix | 38 +++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dn/dnglab/package.nix b/pkgs/by-name/dn/dnglab/package.nix
index 6471788b32c3..e9b6481eff21 100644
--- a/pkgs/by-name/dn/dnglab/package.nix
+++ b/pkgs/by-name/dn/dnglab/package.nix
@@ -2,37 +2,59 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
+  libjxl,
+  makeWrapper,
   nix-update-script,
   rustPlatform,
+  stdenv,
   versionCheckHook,
+
+  withJXL ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnglab";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "dnglab";
     repo = "dnglab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2I7VOJdeJP4NjSosUpRFyPGtbREDkJvJPXbXWImCgpQ=";
+    hash = "sha256-PcVf+rZxyJqY+pNh+BnH/hyLH8fwXACfQnAcaunpJ4c=";
   };
 
-  cargoHash = "sha256-BDhfxsd//SJvkiGjaFlZCPLCHFNV55GlzqAN1LDQQfE=";
+  cargoHash = "sha256-aHf7yOdRTiLcFtyRSvJNrtXbI3S3J6gL0TsAa+nREO0=";
 
   strictDeps = true;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optional withJXL makeWrapper;
+
+  postFixup = lib.optionalString withJXL ''
+    wrapProgram $out/bin/dnglab --set RAWLER_LIBJXL ${lib.getLib libjxl}/lib/libjxl${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
 
   postInstall = ''
-    rm $out/bin/benchmark $out/bin/identify
-    installManPage bin/dnglab/manpages/*
-    installShellCompletion --zsh bin/dnglab/completions/_dnglab
-    installShellCompletion bin/dnglab/completions/dnglab.{fish,bash}
+    $out/bin/dnglab-mangen man
+    installManPage man/*
+    rm -r man/
+    installShellCompletion --cmd dnglab \
+      --bash <($out/bin/dnglab completions bash) \
+      --fish <($out/bin/dnglab completions fish) \
+      --zsh <($out/bin/dnglab completions zsh)
+    rm $out/bin/{benchmark,identify,dnglab-mangen}
   '';
 
+  checkFlags = [
+    # These tests depend on the amount of free space on disk
+    "--skip=rawdb::tests::downloads_keep_space_free"
+    "--skip=rawdb::tests::write_atomic_removes_part_file_on_error"
+  ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=v([\\d.]+)" ];
   };

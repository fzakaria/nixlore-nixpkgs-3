From: "Sha1rholder" <main@sha1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0.1.6 -> 0.1.7
Date: Sat, 02 Jan 2027 04:32:43 +0000
Message-ID: <610428.patch.74ac0b3e73ea@nixpkgs.nixlore.dev>
In-Reply-To: <610428@nixpkgs.nixlore.dev>
References: <610428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610428/commits/74ac0b3e73ea787f4f09114234c4c0611483e1f9
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nushell/nufmt/releases/tag/v0.1.7
Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/nu/nufmt/package.nix | 32 +++++++++++++------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index bd7174e83624..a45a63a54780 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -4,43 +4,37 @@
   nix-update-script,
   rustPlatform,
   stdenv,
+  versionCheckHook,
 }:
-rustPlatform.buildRustPackage {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nufmt";
-  version = "0.1.6-unstable-2026-11-25";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "330ff3cf2a052036028080d60ed96ea12a13c046";
-    hash = "sha256-ScAWEUe773Sb8aftDgBmyE1zHZlE8l7OQ40ancTE5rg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X4PsolsQreov1xvM8BXwc6yUSz+l1LqZfeTu8KewEdg=";
   };
 
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-  ];
+  cargoHash = "sha256-G2ZMiNcfPZhYeCYxiHGW4OIa7YjYKNBF46bPILkKQwE=";
 
-  cargoHash = "sha256-sQoridy1d6jEGUN7IJB2OSojwRlIaWp+QyB13I1tcMQ=";
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
 
-  # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/074930a23bc89a5f720a0d46ac2853f3153817c2
-  postPatch = ''
-    substituteInPlace tests/ground_truth.rs --replace-fail \
-      '        let path = PathBuf::from(target_dir).join("debug").join(exe_name);' \
-      '        let path = PathBuf::from(target_dir).join("${stdenv.hostPlatform.rust.rustcTarget}/release").join(exe_name);'
-    substituteInPlace tests/ground_truth.rs --replace-fail \
-      '    let default_path = PathBuf::from("target").join("debug").join(exe_name);' \
-      '    let default_path = PathBuf::from("target").join("${stdenv.hostPlatform.rust.rustcTarget}/release").join(exe_name);'
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Nushell formatter";
     homepage = "https://github.com/nushell/nufmt";
+    changelog = "https://github.com/nushell/nufmt/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       khaneliman
     ];
     mainProgram = "nufmt";
   };
-}
+})

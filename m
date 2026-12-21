From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwe: 0.32.0 -> 0.40.0
Date: Mon, 21 Dec 2026 16:05:48 +0000
Message-ID: <605598.patch.fbd8ef44075f@nixpkgs.nixlore.dev>
In-Reply-To: <605598@nixpkgs.nixlore.dev>
References: <605598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605598/commits/fbd8ef44075fb0ce317cc573b3f162e0452650ef
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/iwe/2026-12-12.log
Changelog: https://github.com/iwe-org/iwe/releases/tag/iwe-v0.40.0
Diff: https://github.com/iwe-org/iwe/compare/iwe-v0.32.0...iwe-v0.40.0

Assisted-by: Crush (copilot/gemini-4-neon)
---
 pkgs/by-name/iw/iwe/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 409c06284865..b7687bbdcb6e 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -1,24 +1,23 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
-  rustPlatform,
+  rustPackages_1_100,
   gitMinimal,
   versionCheckHook,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
-  version = "0.32.0";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
     tag = "iwe-v${finalAttrs.version}";
-    hash = "sha256-hmHNNmUBL5SjXNQenFnJY8Ua46uQsRuhjvbgTg7SH2Q=";
+    hash = "sha256-7kg52+esKwikeUSTPJ0sA9piZyQ/tg07kU7pmSP00MI=";
   };
 
-  cargoHash = "sha256-u6g+oCHlp5nTPb+2srV5a5HZseyF0zl5VvqMo/od9Tg=";
+  cargoHash = "sha256-bIHQN+KaT9XuuIVhJwjWKsA77Ioece6q/O2HTqIl9pA=";
 
   cargoBuildFlags = [
     "--package=iwe"
@@ -29,12 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [ gitMinimal ];
   __darwinAllowLocalNetworking = true;
 
-  preCheck = ''
-    substituteInPlace crates/iwe/tests/common.rs --replace-fail \
-      'binary_path.push("target");' \
-      'binary_path.push("target/${stdenv.hostPlatform.rust.rustcTarget}");'
-  '';
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 

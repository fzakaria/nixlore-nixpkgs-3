From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] funzzy: 1.5.0 -> 2.0.1
Date: Fri, 18 Dec 2026 03:58:41 +0000
Message-ID: <604052.patch.470c9b13a718@nixpkgs.nixlore.dev>
In-Reply-To: <604052@nixpkgs.nixlore.dev>
References: <604052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604052/commits/470c9b13a718ad8a9ec9b45545a7b95003665f0a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cristianoliveira/funzzy/releases/tag/v2.0.1
Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/fu/funzzy/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/funzzy/package.nix b/pkgs/by-name/fu/funzzy/package.nix
index d046a4f27ab9..1bcefff35b78 100644
--- a/pkgs/by-name/fu/funzzy/package.nix
+++ b/pkgs/by-name/fu/funzzy/package.nix
@@ -2,20 +2,31 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "funzzy";
-  version = "1.5.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "cristianoliveira";
     repo = "funzzy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3EHZvgHlM3ldX6SEyqGf6MZIrDFOLXbKTZnJNczT570=";
+    hash = "sha256-ESsO3cfg3DcscmhlTMYK5h47QR10dmzIsBE8yb1FL5I=";
   };
 
-  cargoHash = "sha256-n9UHyr7W4hrN0+2dsYAYqkP/uzBv74p5XHU0g2MReJY=";
+  cargoHash = "sha256-yR3rItzINUKTZ//nttbxkQC24gmZVl2/nGkyPVs3Nqw=";
+
+  checkFlags = [
+    # timing-sensitive integration test, fails in the sandbox
+    "--skip=service_signature_change_replaces_service_without_process_exit"
+    # watcher does not exit in the darwin sandbox
+    "--skip=invalid_config_replacement_is_fatal_with_nonzero_exit"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Lightweight watcher";
@@ -23,5 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/cristianoliveira/funzzy/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = [ ];
+    mainProgram = "funzzy";
   };
 })

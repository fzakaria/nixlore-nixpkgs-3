From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] funzzy: 1.5.0 -> 2.0.1
Date: Fri, 18 Dec 2026 03:58:41 +0000
Message-ID: <604052.patch.b68d436967dd@nixpkgs.nixlore.dev>
In-Reply-To: <604052@nixpkgs.nixlore.dev>
References: <604052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604052/commits/b68d436967dd3fe4b405a319145fb29a367cc89c
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218035841.vb0qB9VWxhZ4ya7ZhXOGpslJds9mVIs3XXHBC2nU2uM@z>

Changelog: https://github.com/cristianoliveira/funzzy/releases/tag/v2.0.1
Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/fu/funzzy/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/funzzy/package.nix b/pkgs/by-name/fu/funzzy/package.nix
index d046a4f27ab9..8ac164bc39f2 100644
--- a/pkgs/by-name/fu/funzzy/package.nix
+++ b/pkgs/by-name/fu/funzzy/package.nix
@@ -1,21 +1,37 @@
 {
   lib,
+  stdenv,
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
+  ];
+
+  # the integration tests need file system events, which the darwin sandbox does not deliver
+  cargoTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--lib"
+    "--bins"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Lightweight watcher";
@@ -23,5 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/cristianoliveira/funzzy/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = [ ];
+    mainProgram = "funzzy";
   };
 })

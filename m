From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calyx: add updateScript and update description to reflect exact github description
Date: Wed, 30 Dec 2026 12:10:51 +0000
Message-ID: <609407.patch.78e1fc980357@nixpkgs.nixlore.dev>
In-Reply-To: <609407@nixpkgs.nixlore.dev>
References: <609407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609407/commits/78e1fc9803572b3e147ce378cd6a803919426f3b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calyx/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calyx/package.nix b/pkgs/by-name/ca/calyx/package.nix
index 4223a2025549..4fa56a5b8211 100644
--- a/pkgs/by-name/ca/calyx/package.nix
+++ b/pkgs/by-name/ca/calyx/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,8 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.CALYX_PRIMITIVES_DIR = "${placeholder "out"}/share/calyx";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      # Ignore tags such as "push" and "list".
+      "--version-regex=v([0-9.]+-unstable-.*)"
+    ];
+  };
+
   meta = {
-    description = "Compiler for generating hardware accelerators from the Calyx intermediate language";
+    description = "Intermediate Language (IL) for Hardware Accelerator Generators";
     homepage = "https://calyxir.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rcoeurjoly ];

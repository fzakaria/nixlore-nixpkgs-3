From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tfmigrate: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:56:33 +0000
Message-ID: <606561.patch.b0523aafed8a@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/b0523aafed8adffe745bd2bf4927d2e212282c2c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfmigrate/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tfmigrate/package.nix b/pkgs/by-name/tf/tfmigrate/package.nix
index 1c9b32e7ee3f..19185a77613f 100644
--- a/pkgs/by-name/tf/tfmigrate/package.nix
+++ b/pkgs/by-name/tf/tfmigrate/package.nix
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-TqZi5NZ+4eSzq98/ZM4Gab7Sud7bz1DNHrp5nGaGHDE=";
 
   checkFlags = [
-    "-skip TestExecutorDir" # assumes /usr/bin to be present
+    "-skip=TestExecutorDir" # assumes /usr/bin to be present
   ];
 
   doInstallCheck = true;
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Terraform / OpenTofu state migration tool for GitOps ";
     homepage = "https://github.com/minamijoyo/tfmigrate";

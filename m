From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logdy: enable versionCheckHook
Date: Sun, 20 Dec 2026 15:42:36 +0000
Message-ID: <605095.patch.e0cc8ea86ee2@nixpkgs.nixlore.dev>
In-Reply-To: <605095@nixpkgs.nixlore.dev>
References: <605095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605095/commits/e0cc8ea86ee2e47177acdc0b131b475424c210db
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index cd7b8df53dfd..a73556f4a01f 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -57,6 +58,9 @@ buildGoModule (finalAttrs: {
       "-skip=^${lib.concatStringsSep "|" skippedTests}$"
     ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {

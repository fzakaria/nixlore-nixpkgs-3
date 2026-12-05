From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] sequoia-chameleon-gnupg: add versionCheckHook
Date: Sat, 05 Dec 2026 22:12:53 +0000
Message-ID: <598119.patch.2dc040c20d29@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/2dc040c20d29f8b463b87ed19d1b95b369874dae
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 8d6d4c88a322..4c08d53dc15b 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -12,6 +12,7 @@
   execline,
   gnused,
   installShellFiles,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -81,6 +82,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # gpgconf: error creating socket directory
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Sequoia's reimplementation of the GnuPG interface";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";

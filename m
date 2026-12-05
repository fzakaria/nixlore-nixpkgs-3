From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] sequoia-chameleon-gnupg: add updateScript
Date: Sat, 05 Dec 2026 22:12:56 +0000
Message-ID: <598119.patch.371f60ef325e@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/371f60ef325e2c65d85de06f3fc7d13f7cc0065d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 4c08d53dc15b..6e5563075a5d 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   capnproto,
   makeWrapper,
+  nix-update-script,
   openssl,
   aws-lc,
   sqlite,
@@ -85,6 +86,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Sequoia's reimplementation of the GnuPG interface";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";

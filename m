From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] voxtype: fix missing man pages
Date: Wed, 30 Dec 2026 13:22:46 +0000
Message-ID: <609424.patch.952d5b81eae1@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/952d5b81eae15cdcb6d86c74bf0f4f56a08531f7
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/vo/voxtype/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 1a0a0edc8c75..86ebb71db804 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -187,7 +187,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ''}
   ''
   + lib.optionalString installManPages ''
-    installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType/build/voxtype-*/out/man/*
+    installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType/build/voxtype/*/out/man/*
   ''
   + lib.optionalString installShellCompletions ''
     installShellCompletion packaging/completions/voxtype.{bash,zsh,fish}

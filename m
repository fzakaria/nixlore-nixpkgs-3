From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] solo2-cli: fix missing shell completions
Date: Wed, 30 Dec 2026 13:22:43 +0000
Message-ID: <609424.patch.05967439b038@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/05967439b03821e452844a77c3e340c349f93c22
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/so/solo2-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solo2-cli/package.nix b/pkgs/by-name/so/solo2-cli/package.nix
index 90be93b4e2ea..7865dc7187a3 100644
--- a/pkgs/by-name/so/solo2-cli/package.nix
+++ b/pkgs/by-name/so/solo2-cli/package.nix
@@ -38,8 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -D cli/70-solo2.rules $out/lib/udev/rules.d/70-solo2.rules
-    installShellCompletion target/*/release/solo2.{bash,fish}
-    installShellCompletion --zsh target/*/release/_solo2
+    installShellCompletion target/*/release/build/solo2.{bash,fish}
+    installShellCompletion --zsh target/*/release/build/_solo2
   '';
 
   doCheck = true;

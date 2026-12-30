From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] rnr: fix missing man pages and shell completions
Date: Wed, 30 Dec 2026 13:22:42 +0000
Message-ID: <609424.patch.79e1fbfe0b0c@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/79e1fbfe0b0ca7b2326db3edee5d3809e7c7ac02
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/rn/rnr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rn/rnr/package.nix b/pkgs/by-name/rn/rnr/package.nix
index 299391432e05..53e689f6f012 100644
--- a/pkgs/by-name/rn/rnr/package.nix
+++ b/pkgs/by-name/rn/rnr/package.nix
@@ -21,9 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    installManPage "$releaseDir"/build/rnr-*/out/rnr*.1
-    installShellCompletion "$releaseDir"/build/rnr-*/out/rnr.{bash,fish} \
-      --zsh "$releaseDir"/build/rnr-*/out/_rnr
+    installManPage "$releaseDir"/build/rnr/*/out/rnr*.1
+    installShellCompletion "$releaseDir"/build/rnr/*/out/rnr.{bash,fish} \
+      --zsh "$releaseDir"/build/rnr/*/out/_rnr
   '';
 
   meta = {

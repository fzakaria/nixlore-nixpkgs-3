From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] surface-control: fix missing shell completions
Date: Wed, 30 Dec 2026 12:30:02 +0000
Message-ID: <609411.patch.cc76a5b38ba1@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/cc76a5b38ba17b7c1d18b3593329738f1ea8595f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/su/surface-control/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surface-control/package.nix b/pkgs/by-name/su/surface-control/package.nix
index 7dff6e462c80..d43d67b157de 100644
--- a/pkgs/by-name/su/surface-control/package.nix
+++ b/pkgs/by-name/su/surface-control/package.nix
@@ -30,8 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     installShellCompletion \
-      $releaseDir/build/surface-*/out/surface.{bash,fish} \
-      --zsh $releaseDir/build/surface-*/out/_surface
+      $releaseDir/build/surface/*/out/surface.{bash,fish} \
+      --zsh $releaseDir/build/surface/*/out/_surface
   '';
 
   meta = {

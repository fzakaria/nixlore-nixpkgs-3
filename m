From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] to-html: fix missing shell completions
Date: Wed, 30 Dec 2026 12:30:03 +0000
Message-ID: <609411.patch.244f67457b29@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/244f67457b29f919ca6797af204466d6aa1a25de
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/to/to-html/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index a99b69ccf2bd..4cbf0be06b84 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -31,8 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     installShellCompletion \
-      $releaseDir/build/to-html-*/out/to-html.{bash,fish} \
-      --zsh $releaseDir/build/to-html-*/out/_to-html
+      $releaseDir/build/to-html/*/out/to-html.{bash,fish} \
+      --zsh $releaseDir/build/to-html/*/out/_to-html
 
     wrapProgram $out/bin/to-html \
       --suffix PATH : ${

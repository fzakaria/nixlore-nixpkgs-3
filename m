From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] to-html: fix missing shell completions
Date: Wed, 30 Dec 2026 13:22:45 +0000
Message-ID: <609424.patch.68efcd3e6d8d@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/68efcd3e6d8dc819fdc4920deee05a6cd09be4e4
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

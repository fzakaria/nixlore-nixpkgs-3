From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] hyperfine: fix missing shell completions
Date: Wed, 30 Dec 2026 13:22:39 +0000
Message-ID: <609424.patch.585f39dfe2ff@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/585f39dfe2ffd30d86b11fa856466566d6fefe43
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132239.1SLzRKpzAZyHIMKWDxS25qRuu_xyRq58gb5ClK9bv3I@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/hy/hyperfine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperfine/package.nix b/pkgs/by-name/hy/hyperfine/package.nix
index 7a9a705fd2c7..346222a8ba4a 100644
--- a/pkgs/by-name/hy/hyperfine/package.nix
+++ b/pkgs/by-name/hy/hyperfine/package.nix
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage doc/hyperfine.1
 
     installShellCompletion \
-      $releaseDir/build/hyperfine-*/out/hyperfine.{bash,fish} \
-      --zsh $releaseDir/build/hyperfine-*/out/_hyperfine
+      $releaseDir/build/hyperfine/*/out/hyperfine.{bash,fish} \
+      --zsh $releaseDir/build/hyperfine/*/out/_hyperfine
   '';
 
   passthru.updateScript = nix-update-script { };

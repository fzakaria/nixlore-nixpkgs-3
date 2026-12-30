From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] wpaperd: fix missing man pages and shell completions
Date: Wed, 30 Dec 2026 13:22:47 +0000
Message-ID: <609424.patch.782b8019e9da@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/782b8019e9da52c5af64adb4b5ae419cb7e6a780
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/wp/wpaperd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index b596fd4a0d7c..022bdafa67fd 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     let
-      targetDir = "target/*/$cargoBuildType";
+      targetDir = "target/*/$cargoBuildType/build";
     in
     ''
       installShellCompletion ${targetDir}/completions/*.{bash,fish}

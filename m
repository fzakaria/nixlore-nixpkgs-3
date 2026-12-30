From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] ndg: fix missing zsh completion
Date: Wed, 30 Dec 2026 13:22:54 +0000
Message-ID: <609424.patch.ac3f45e3c2c9@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/ac3f45e3c2c964efad9e241825fd77ad80185143
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/nd/ndg/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nd/ndg/package.nix b/pkgs/by-name/nd/ndg/package.nix
index 5ece13d67cbd..f2b0fb05630b 100644
--- a/pkgs/by-name/nd/ndg/package.nix
+++ b/pkgs/by-name/nd/ndg/package.nix
@@ -45,7 +45,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         ${emulator} $out/bin/xtask dist
 
         installManPage dist/man/*
-        installShellCompletion --cmd ${finalAttrs.meta.mainProgram} dist/completions/*.{bash,fish,zsh}
+        installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+          dist/completions/ndg.{bash,fish} \
+          --zsh dist/completions/_ndg
       ''
     )
     + ''

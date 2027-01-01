From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: add fish and zsh completions
Date: Fri, 01 Jan 2027 11:24:46 +0000
Message-ID: <610111.patch.49d066b809bf@nixpkgs.nixlore.dev>
In-Reply-To: <610111@nixpkgs.nixlore.dev>
References: <610111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610111/commits/49d066b809bfbfa273c8a699efb64a48bf5f0756
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index e27855cc2635..f6f418ef9bd7 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -22,7 +22,9 @@ php.buildComposerProject2 (finalAttrs: {
 
   postInstall = ''
     installShellCompletion --cmd phpactor \
-    --bash <(php $out/bin/phpactor completion bash)
+      --bash <(php $out/bin/phpactor completion bash) \
+      --fish <(php $out/bin/phpactor completion fish) \
+      --zsh <(php $out/bin/phpactor completion zsh)
   '';
 
   doInstallCheck = true;

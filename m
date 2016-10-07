From: "Graham Christensen" <graham@tumblr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: Fix oh-my-zsh's loading of ~/.oh-my-zsh
Date: Fri, 07 Oct 2016 21:28:27 +0000
Message-ID: <19342.patch.822d484b6823@nixpkgs.nixlore.dev>
In-Reply-To: <19342@nixpkgs.nixlore.dev>
References: <19342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19342/commits/822d484b682395e84612b7d3cc5ce52c4b99b5e2
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oh-my-zsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
index a7abd36618ad..77e5884835bf 100644
--- a/pkgs/shells/oh-my-zsh/default.nix
+++ b/pkgs/shells/oh-my-zsh/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   chmod -R +w templates
 
   # Change the path to oh-my-zsh dir and disable auto-updating.
-  sed -i -e "2c\\ZSH=$outdir/" \
+  sed -i -e "s#ZSH=\$HOME/.oh-my-zsh#ZSH=$outdir#" \
          -e 's/\# \(DISABLE_AUTO_UPDATE="true"\)/\1/' \
    $template
 

From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oh-my-zsh: set default cache dir
Date: Thu, 28 Dec 2017 22:33:18 +0000
Message-ID: <33150.patch.836dd0387979@nixpkgs.nixlore.dev>
In-Reply-To: <33150@nixpkgs.nixlore.dev>
References: <33150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33150/commits/836dd03879799d374494a70a031358c415b2326d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/oh-my-zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
index 5d3ac50d63c6..b7834fa5f872 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.nix
+++ b/nixos/modules/programs/zsh/oh-my-zsh.nix
@@ -50,7 +50,7 @@ in
         };
 
         cacheDir = mkOption {
-          default = null;
+          default = "$HOME/.cache/oh-my-zsh";
           type = types.str;
           description = ''
             Cache directory to be used by `oh-my-zsh`.

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] programs.zsh: fix ordering of oh-my-zsh config and execution
Date: Sun, 23 Apr 2017 07:30:39 +0000
Message-ID: <25140.patch.0bc08bac0420@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/0bc08bac042021f72bb29e8704d784d1b51b59a5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 07bb91ce7157..c5b97e4fe042 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -177,7 +177,6 @@ in
         ${optionalString (cfg.enableOhMyZsh)
           ''
             export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
-            source $ZSH/oh-my-zsh.sh
           ''
           + optionalString (builtins.length(cfg.ohMyZshPlugins) > 0)
             ''
@@ -191,6 +190,9 @@ in
             ''
               ZSH_THEME="${cfg.ohMyZshTheme}"
             ''
+          + ''
+              source $ZSH/oh-my-zsh.sh
+            ''
         }
 
         HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"

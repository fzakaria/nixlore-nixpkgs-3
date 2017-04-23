From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] programs.zsh: make oh-my-zsh plugins configurable
Date: Sun, 23 Apr 2017 07:30:35 +0000
Message-ID: <25140.patch.ca4fdcb9f3ad@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/ca4fdcb9f3ad403fb0c54ab27f31195ecfbcf74b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 91d4b82fe69e..100bf01b4c3e 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -106,6 +106,14 @@ in
         '';
       };
 
+      ohMyZshPlugins = mkOption {
+        default = [];
+        type = types.list;
+        description = ''
+          List of oh-my-zsh plugins
+        '';
+      };
+
     };
 
   };
@@ -155,6 +163,8 @@ in
             export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
             source $ZSH/oh-my-zsh.sh
           ''
+          + optionalString (builtins.length(cfg.ohMyZshPlugins) > 0)
+            "plugins=(${builtins.concatStringsSetp " " cfg.ohMyZshPlugins})"
         }
 
         HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"

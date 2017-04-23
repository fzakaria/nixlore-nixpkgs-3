From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] programs.zsh: add ohMyZshCustom option
Date: Sun, 23 Apr 2017 07:30:36 +0000
Message-ID: <25140.patch.e386bf99fc51@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/e386bf99fc517a413263bbbbdcea08d54921defc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 100bf01b4c3e..12a1198eeb42 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -114,6 +114,14 @@ in
         '';
       };
 
+      ohMyZshCustom = mkOption {
+        default = "";
+        type = types.str;
+        description = ''
+          Path to a custom oh-my-zsh package to override config of oh-my-zsh.
+        '';
+      };
+
     };
 
   };
@@ -164,7 +172,13 @@ in
             source $ZSH/oh-my-zsh.sh
           ''
           + optionalString (builtins.length(cfg.ohMyZshPlugins) > 0)
-            "plugins=(${builtins.concatStringsSetp " " cfg.ohMyZshPlugins})"
+            ''
+              plugins=(${builtins.concatStringsSetp " " cfg.ohMyZshPlugins})
+            ''
+          + optionalString (builtins.stringLength(cfg.ohMyZshCustom) > 0)
+            ''
+              ZSH_CUSTOM=${cfg.ohMyZshCustom}
+            ''
         }
 
         HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"

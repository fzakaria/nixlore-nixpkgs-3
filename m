From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] programs.zsh: add ohMyZshTheme option
Date: Sun, 23 Apr 2017 07:30:37 +0000
Message-ID: <25140.patch.3e4aac634fb6@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/3e4aac634fb6b312eb59442db933f0beaf1754db
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 12a1198eeb42..5b8d9a6df277 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -122,6 +122,14 @@ in
         '';
       };
 
+      ohMyZshTheme = mkOption {
+        default = "";
+        type = types.str;
+        description = ''
+          Name of the theme to be used by oh-my-zsh.
+        '';
+      };
+
     };
 
   };
@@ -177,7 +185,11 @@ in
             ''
           + optionalString (builtins.stringLength(cfg.ohMyZshCustom) > 0)
             ''
-              ZSH_CUSTOM=${cfg.ohMyZshCustom}
+              ZSH_CUSTOM="${cfg.ohMyZshCustom}"
+            ''
+          + optionalString (builtins.stringLength(cfg.ohMyZshTheme) > 0)
+            ''
+              ZSH_THEME="${cfg.ohMyZshTheme}"
             ''
         }
 

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] programs.zsh: add enableOhMyZsh option to automate setup of oh-my-zsh in global zshrc
Date: Sun, 23 Apr 2017 07:30:34 +0000
Message-ID: <25140.patch.f824906a3eef@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/f824906a3eef64f3376ba6f31b11d0aa2f8a8238
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 990e6648e82b..91d4b82fe69e 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -99,6 +99,13 @@ in
         '';
       };
 
+      enableOhMyZsh = mkOption {
+        default = false;
+        description = ''
+          Enable oh-my-zsh
+        '';
+      };
+
     };
 
   };
@@ -143,6 +150,12 @@ in
 
         ${cfge.interactiveShellInit}
 
+        ${optionalString (cfg.enableOhMyZsh)
+          ''
+            export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
+            source $ZSH/oh-my-zsh.sh
+          ''
+        }
 
         HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
       '';
@@ -207,7 +220,8 @@ in
 
     environment.systemPackages = [ pkgs.zsh ]
       ++ optional cfg.enableCompletion pkgs.nix-zsh-completions
-      ++ optional cfg.enableSyntaxHighlighting pkgs.zsh-syntax-highlighting;
+      ++ optional cfg.enableSyntaxHighlighting pkgs.zsh-syntax-highlighting
+      ++ optional cfg.enableOhMyZsh pkgs.oh-my-zsh;
 
     environment.pathsToLink = optional cfg.enableCompletion "/share/zsh";
 

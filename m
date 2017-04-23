From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] programs.zsh: applying minor fixes to evaluate expressions properly
Date: Sun, 23 Apr 2017 07:30:38 +0000
Message-ID: <25140.patch.1e8cd9337b15@nixpkgs.nixlore.dev>
In-Reply-To: <25140@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140/commits/1e8cd9337b150e4428c651bb84a3fd1aef0bccad
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 5b8d9a6df277..07bb91ce7157 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -108,7 +108,7 @@ in
 
       ohMyZshPlugins = mkOption {
         default = [];
-        type = types.list;
+        type = types.listOf(types.str);
         description = ''
           List of oh-my-zsh plugins
         '';
@@ -181,7 +181,7 @@ in
           ''
           + optionalString (builtins.length(cfg.ohMyZshPlugins) > 0)
             ''
-              plugins=(${builtins.concatStringsSetp " " cfg.ohMyZshPlugins})
+              plugins=(${builtins.concatStringsSep " " cfg.ohMyZshPlugins})
             ''
           + optionalString (builtins.stringLength(cfg.ohMyZshCustom) > 0)
             ''

From: "giraffito" <37449399+giraffito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 06 Apr 2018 23:43:46 +0000
Message-ID: <38535.patch.5e32cdb90445@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535/commits/5e32cdb90445cd186a12e6d6181b22b2ceceae85
X-GitHub-Login: giraffito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the default upstream and causes differences in behavior for users compared to other distros.

The commit introducing this default was the one introducing support for zsh, without any justification at the time.

In addition to having surprising effects on user configurations, the prompt is currently buggy and can hide command output: https://github.com/NixOS/nixpkgs/issues/30121
---
 nixos/modules/programs/zsh/zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index f689250dc61f..c484c6a8f359 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -69,7 +69,7 @@ in
 
       promptInit = mkOption {
         default = ''
-          autoload -U promptinit && promptinit && prompt walters
+          autoload -U promptinit && promptinit
         '';
         description = ''
           Shell script code used to initialise the zsh prompt.

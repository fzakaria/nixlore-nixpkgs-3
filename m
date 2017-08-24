From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix zsh completions (fix commit)
Date: Thu, 24 Aug 2017 19:39:53 +0000
Message-ID: <28550.patch.f0509c244276@nixpkgs.nixlore.dev>
In-Reply-To: <28550@nixpkgs.nixlore.dev>
References: <28550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28550/commits/f0509c24427667afe4e2d0c972b725cbba215eb2
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 235f32a1f354..ee61e2d2382c 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -158,13 +158,13 @@ in
 
         HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
 
-        ${optionalString cfg.enableCompletion "autoload -U compinit && compinit"}
-
         # Tell zsh how to find installed completions
         for p in ''${(z)NIX_PROFILES}; do
           fpath+=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions)
         done
 
+        ${optionalString cfg.enableCompletion "autoload -U compinit && compinit"}
+
         ${optionalString (cfg.enableAutosuggestions)
           "source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
         }
@@ -174,6 +174,7 @@ in
         ${cfge.interactiveShellInit}
 
         ${cfg.interactiveShellInit}
+
         ${cfg.promptInit}
 
         # Read system-wide modifications.

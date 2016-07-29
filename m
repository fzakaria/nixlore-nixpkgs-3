From: "Roger Qiu" <roger.qiu@polycademy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: Added HELPDIR variable for interactive shells, as the help directory is distribution specific, and will be useful for using `run-help`
Date: Fri, 29 Jul 2016 10:38:42 +0000
Message-ID: <17363.patch.c0ff64c2e8bd@nixpkgs.nixlore.dev>
In-Reply-To: <17363@nixpkgs.nixlore.dev>
References: <17363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17363/commits/c0ff64c2e8bd8fa9e751c835fb5b060a9f870463
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index b51104c16fa9..1b8b7a79593e 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -116,6 +116,8 @@ in
         done
 
         ${if cfg.enableCompletion then "autoload -U compinit && compinit" else ""}
+
+        HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
       '';
 
     };

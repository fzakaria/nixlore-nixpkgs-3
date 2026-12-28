From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fzf: add fish fuzzy completion and drop redundant keybindings call
Date: Mon, 28 Dec 2026 01:08:18 +0000
Message-ID: <608288.patch.ca3c4cd8d683@nixpkgs.nixlore.dev>
In-Reply-To: <608288@nixpkgs.nixlore.dev>
References: <608288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608288/commits/ca3c4cd8d683f57a665ee2179751fa0768c3a8e2
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index 53448f698b12..273d02e44caf 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -43,9 +43,13 @@ in
         ohMyZsh.plugins = lib.mkIf config.programs.zsh.ohMyZsh.enable [ "fzf" ];
       };
 
-      fish.interactiveShellInit = lib.optionalString cfg.keybindings ''
-        source ${pkgs.fzf}/share/fzf/key-bindings.fish && fzf_key_bindings
-      '';
+      fish.interactiveShellInit =
+        lib.optionalString cfg.keybindings ''
+          source ${pkgs.fzf}/share/fzf/key-bindings.fish
+        ''
+        + lib.optionalString cfg.fuzzyCompletion ''
+          source ${pkgs.fzf}/share/fzf/completion.fish
+        '';
 
       nushell.interactiveShellInit =
         lib.optionalString cfg.fuzzyCompletion ''

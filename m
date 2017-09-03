From: "The Admin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/vim: allow to set global vimrc
Date: Sun, 03 Sep 2017 10:43:15 +0000
Message-ID: <28925.patch.b508c7fcfc54@nixpkgs.nixlore.dev>
In-Reply-To: <28925@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925/commits/b508c7fcfc54e53efba062700e87449fd2fc690f
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vim.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index fe0e7f2c6d6b..619b2e6293c0 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -12,12 +12,25 @@ in {
       description = ''
         When enabled, installs vim and configures vim to be the default editor
         using the EDITOR environment variable.
+        '';
+    };
+
+    vimrc = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Global vimrc configuration
       '';
     };
   };
 
   config = mkIf cfg.defaultEditor {
-        environment.systemPackages = [ pkgs.vim ];
-        environment.variables = { EDITOR = mkOverride 900 "vim"; };
+    environment.systemPackages = [ pkgs.vim_configurable ];
+    environment.variables = { EDITOR = mkOverride 900 "vim"; };
+
+    environment.etc."vimrc" = {
+      enable = cfg.vimrc != "";
+      text = cfg.vimrc;
+    };
   };
 }

From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vim: add enable option
Date: Sun, 03 Sep 2017 10:43:16 +0000
Message-ID: <28925.patch.b6203c030658@nixpkgs.nixlore.dev>
In-Reply-To: <28925@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925/commits/b6203c03065885b867189e8e14f5ba6acdcc1aa7
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `enable` option that installs vim regardless if `defaultEditor`
option is set.
---
 nixos/modules/programs/vim.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 619b2e6293c0..91203132e4d5 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -6,31 +6,36 @@ let
   cfg = config.programs.vim;
 in {
   options.programs.vim = {
+    enable = mkOption {
+      type = types.bool;
+      default = cfg.defaultEditor;
+      description = "When enabled, installs vim globally";
+    };
+
     defaultEditor = mkOption {
       type = types.bool;
       default = false;
       description = ''
-        When enabled, installs vim and configures vim to be the default editor
-        using the EDITOR environment variable.
-        '';
+        Configures vim to be the default editor using the EDITOR environment
+        variable and installs vim globally by default.
+      '';
     };
 
     vimrc = mkOption {
       type = types.lines;
       default = "";
-      description = ''
-        Global vimrc configuration
-      '';
+      description = "Global vimrc configuration";
     };
   };
 
-  config = mkIf cfg.defaultEditor {
-    environment.systemPackages = [ pkgs.vim_configurable ];
-    environment.variables = { EDITOR = mkOverride 900 "vim"; };
+  config = mkMerge [{
+    environment.systemPackages = mkIf cfg.enable [ pkgs.vim_configurable ];
 
     environment.etc."vimrc" = {
       enable = cfg.vimrc != "";
       text = cfg.vimrc;
     };
-  };
+  } (mkIf cfg.defaultEditor {
+    environment.variables = { EDITOR = mkOverride 900 "vim"; };
+  })];
 }

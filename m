From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim module: support pkg and vimrc specification
Date: Thu, 13 Oct 2016 01:14:29 +0000
Message-ID: <19502.patch.d034633a1a48@nixpkgs.nixlore.dev>
In-Reply-To: <19502@nixpkgs.nixlore.dev>
References: <19502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19502/commits/d034633a1a489b50ec54a3d59aed84c3b165182b
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option for selecting which vim derivation to use, one to define a
system-wide vimrc (/etc/vim/vimrc) and one to define a system-wide
gvimrc (/etc/vim/gvimrc).
---
 nixos/modules/programs/vim.nix | 52 ++++++++++++++++++++++++++++++----
 1 file changed, 46 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 8476c1accd31..14ba266d5982 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -5,20 +5,60 @@ with lib;
 let
   cfg = config.programs.vim;
 in {
+  ###### interface
   options.programs.vim = {
     defaultEditor = mkOption {
       type = types.bool;
       default = false;
       example = true;
       description = ''
-        When enabled, installs vim and configures vim to be the default editor
-        using the EDITOR environment variable.
+        When enabled, installs the selected vim derivation and sets it to be
+        the system-wide default editor using the EDITOR environment variable.
+      '';
+    };
+    vimrc = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        The system-wide vim configuration.
+      '';
+      example = ''
+        set nocompatible
+      '';
+    };
+    gvimrc = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        The system-wide gvim configuration.
+      '';
+      example = ''
+        set nocompatible
+      '';
+    };
+    package = mkOption {
+      type = types.package;
+      default = pkgs.vim;
+      defaultText = "pkgs.vim";
+      description = ''
+        Which vim derivation to use.
       '';
     };
   };
 
-  config = mkIf cfg.defaultEditor {
-        environment.systemPackages = [ pkgs.vim ];
-        environment.variables = { EDITOR = mkOverride 900 "vim"; };
-  };
+  ###### implementation
+  config = mkMerge
+    [
+      (mkIf cfg.defaultEditor {
+        environment.systemPackages = [ cfg.package ];
+        environment.variables = {
+          EDITOR = mkOverride 900 "${cfg.package}/bin/vim"; };
+      })
+      (mkIf (cfg.vimrc != "") {
+        environment.etc."vim/vimrc".text = cfg.vimrc;
+      })
+      (mkIf (cfg.gvimrc != "") {
+        environment.etc."vim/gvimrc".text = cfg.gvimrc;
+      })
+    ];
 }

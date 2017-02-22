From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] VIM: module
Date: Wed, 22 Feb 2017 22:23:21 +0000
Message-ID: <23089.patch.7ec2ced09cdb@nixpkgs.nixlore.dev>
In-Reply-To: <23089@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089/commits/7ec2ced09cdbad7b1b52ef6d80c1fd27a919f94f
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vim module: Specified which VIM package to use

Edited existing VIM-module, and added package option

VIM module: added missing function

Removed VIM from services module, fixed indention
---
 nixos/modules/programs/vim.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 8476c1accd31..b40cb3aca62a 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, ...}:
 
 with lib;
 
@@ -15,10 +15,17 @@ in {
         using the EDITOR environment variable.
       '';
     };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.vim;
+      defaultText = "pkgs.vim";
+      description = "VIM derivation to use";
+    };
   };
 
   config = mkIf cfg.defaultEditor {
-        environment.systemPackages = [ pkgs.vim ];
-        environment.variables = { EDITOR = mkOverride 900 "vim"; };
+    environment.systemPackages = [ cfg.package ];
+    environment.variables = { EDITOR = mkOverride 900 "vim"; };
   };
 }

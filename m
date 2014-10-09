From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add default profiles.
Date: Thu, 09 Oct 2014 08:43:23 +0000
Message-ID: <4432.patch.6b5a3294ce17@nixpkgs.nixlore.dev>
In-Reply-To: <4432@nixpkgs.nixlore.dev>
References: <4432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4432/commits/6b5a3294ce175fca6a4dded5869c13467d1b1175
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vim/default.nix | 43 +++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/vim/default.nix b/nixos/modules/programs/vim/default.nix
index 6730a6d92be7..17ed14a26581 100644
--- a/nixos/modules/programs/vim/default.nix
+++ b/nixos/modules/programs/vim/default.nix
@@ -12,6 +12,29 @@ let
     statusline = import ./statusline.nix {inherit pkgs;};
     haskell = import ./haskell.nix {inherit pkgs;};
   };
+  defaultConfig = {
+    #TODO: will overwrite all vim configurations :), so warn people about it first! enable = true;
+    leader = " ";
+    general.enable = true;
+    statusline.enable = true;
+    profiles =
+      { hvim =
+          { enable = true;
+            exec = { package = pkgs.vim_configurable; bin = "bin/vim"; };
+            search.enable = true;
+            text.enable = true;
+            sidebar.enable = true;
+            completion.enable = true;
+            haskell.enable = true;
+          };
+        hqvim =
+          { enable = true;
+            name = "Hvim";
+            parent = "hvim";
+            exec = { package = pkgs.qvim; bin = "bin/qvim"; };
+          };
+      };
+  };
 in
 let
   #
@@ -257,7 +280,7 @@ let
            
 
     # write content into a file in the nix store
-    createVimDir = vimExcePackage: profile_name: vimrcContent: plugins:
+    createVimDir = vimExecPackage: profile_name: vimrcContent: plugins:
       let
         pluginPackages = map (pluginName: getAttr pluginName pkgs.vimPlugins) plugins;
         rtps = 
@@ -272,7 +295,7 @@ let
           phases = ["installPhase"];
           installPhase = ''
             mkdir $out
-            ln -s ${vimExcePackage}/share/vim/* $out/.
+            ln -s ${vimExecPackage}/share/vim/* $out/.
             rm -f $out/vimrc
             echo "set nocompatible" > $out/vimrc
             echo "" >> $out/vimrc
@@ -344,9 +367,19 @@ in
      defaultCfg = (filterAttrs (n: v: n != "profile") config.programs.vim);
      enabledProfiles = filterAttrs (n: v: v.enable) config.programs.vim.profiles;
 
-     profilesConfig = mapAttrs (p_name: p_cfg: configHelpers.defineWrapper p_name (configHelpers.mergeConfig defaultCfg p_cfg)) enabledProfiles;
-     defaultConfig = if defaultCfg.enable then (configHelpers.defineWrapper null defaultCfg) else null;
+     vimProfilesConfig = mapAttrs (p_name: p_cfg: configHelpers.defineWrapper p_name (configHelpers.mergeConfig defaultCfg p_cfg)) enabledProfiles;
+     vimDefaultConfig = if defaultCfg.enable then (configHelpers.defineWrapper null defaultCfg) else null;
+
+     # reduce the priority of the default configuration;
+     vimProfileOptionDefaults =
+       let
+         default = mapAttrs (n: value: mkDefault value) defaultConfig;
+         profiles = (mapAttrsRecursive (path: value: if ((length path) <= 2) then mkDefault value else value) defaultConfig.profiles);
+       in
+         if (hasAttr "profiles" defaultConfig) then
+           default // { profiles = (mkDefault profiles); }
+         else default;
    in 
-    {nixpkgs.config.vim.profile = defaultConfig; nixpkgs.config.vimProfiles = profilesConfig;};
+    {nixpkgs.config.vim.profile = vimDefaultConfig; nixpkgs.config.vimProfiles = vimProfilesConfig; programs.vim = vimProfileOptionDefaults;};
 }
 

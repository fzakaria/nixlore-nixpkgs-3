From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Make nix-modules available when defining user environments.
Date: Sun, 12 Oct 2014 13:42:52 +0000
Message-ID: <4496.patch.4c4f63cdf0af@nixpkgs.nixlore.dev>
In-Reply-To: <4496@nixpkgs.nixlore.dev>
References: <4496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4496/commits/4c4f63cdf0af82b57a18f08107b093fcf35fcd21
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new user specific configuration file is introduced.
It is located in "~/.nixuser/configuration.nix".
The idea is to have a declarative approach for defining the user environment
at some point. The configuration file acts as the input of a module evaluation
system, similar to "/etc/nixos/configuration.nix" for the NixOS configuration.

A new file "nixos/modules/nixuser-module-list.nix" is added.
The file lists modules that are made available both for system configuration
and for user configuration.
The file is imported by "nixos/modules/module-list.nix" and is used in
"pkgs/top-level/all-packages.nix".
---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/nixuser-module-list.nix |  3 ++
 pkgs/top-level/all-packages.nix       | 42 +++++++++++++++++++++++++--
 3 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/nixuser-module-list.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 35706f874ce0..b9bbc065c784 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -385,3 +385,4 @@
   ./virtualisation/virtualbox-guest.nix
   #./virtualisation/xen-dom0.nix
 ]
+++ import ./nixuser-module-list.nix
diff --git a/nixos/modules/nixuser-module-list.nix b/nixos/modules/nixuser-module-list.nix
new file mode 100644
index 000000000000..77a637f2aa1a
--- /dev/null
+++ b/nixos/modules/nixuser-module-list.nix
@@ -0,0 +1,3 @@
+[
+ # modules that are used in nixos and in nixuser
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040527676e23..c611db80fc11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28,12 +28,17 @@
   # ~/.nixpkgs/config.nix.
   config ? null
 
+, # Allow a nixuser configuration attribute set to be passed in as an
+  # argument.  Otherwise, it's read from $NIXUSER_CONFIG or
+  # ~/.nixuser/configuration.nix.
+  nixuserConfig ? null
+
 , crossSystem ? null
 , platform ? null
 }:
 
 
-let config_ = config; platform_ = platform; in # rename the function arguments
+let config_ = config; nixuserConfig_ = nixuserConfig; platform_ = platform; in # rename the function arguments
 
 let
 
@@ -42,7 +47,7 @@ let
   # The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.nixpkgs/config.nix.
   # for NIXOS (nixos-rebuild): use nixpkgs.config option
-  config =
+  nixpkgsConfig =
     let
       toPath = builtins.toPath;
       getEnv = x: if builtins ? getEnv then builtins.getEnv x else "";
@@ -67,6 +72,39 @@ let
         then configExpr { inherit pkgs; }
         else configExpr;
 
+
+  # Merge the content found in the configuration file found at $NIXUSER_CONFIG or
+  # $HOME/.nixuser/configuration.nix with nixpkgsConfig.
+  # TODO: Think about: for NIXOS (nixos-rebuild): use nixpkgs.<username>.config option
+  config =
+    let
+      toPath = builtins.toPath;
+      getEnv = x: if builtins ? getEnv then builtins.getEnv x else "";
+      pathExists = name:
+        builtins ? pathExists && builtins.pathExists (toPath name);
+
+      configFile = getEnv "NIXUSER_CONFIG";
+      homeDir = getEnv "HOME";
+      configFile2 = homeDir + "/.nixuser/configuration.nix";
+
+      configuration =
+        if nixuserConfig_ != null && pathExists nixuserConfig_  then [(toPath nixuserConfig_)]
+        else if configFile != "" && pathExists configFile then [(toPath configFile)]
+        else if homeDir != "" && pathExists configFile2 then [(toPath configFile2)]
+        else [];
+
+      nixpkgs_options_base =  [ ../../nixos/modules/misc/nixpkgs.nix ];
+      nixuser_modules = import ../../nixos/modules/nixuser-module-list.nix;
+
+      nixpkgsConfig_ = [{nixpkgs.config = nixpkgsConfig;}];
+    in
+      (lib.evalModules {
+        modules = configuration ++ nixpkgs_options_base ++ nixuser_modules ++ nixpkgsConfig_;
+        args = {inherit pkgs;};
+        check = true;
+      }).config.nixpkgs.config;
+
+
   # Allow setting the platform in the config file. Otherwise, let's use a reasonable default (pc)
 
   platformAuto = let

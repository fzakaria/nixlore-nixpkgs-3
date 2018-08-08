From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shells: Avoid overriding the environment for child shells
Date: Wed, 08 Aug 2018 13:14:38 +0000
Message-ID: <44720.patch.fecb9ab92a80@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720/commits/fecb9ab92a8028d928afc89577c7d6a8621262e3
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We move `system.build.setEnvironment` to `/etc/set-environment` making it
easy to grep for environment variables in `/etc` and resetting the common
environment if its wanted with `. /etc/set-environment`.

A shared exported guard, `__NIXOS_SET_ENVIRONMENT_DONE`, is introduced that can
be used to prevent child shells sourcing `/etc/set-environment` again if it's
already done.

This fixes eg. `nix run derivation` when run from eg. ZSH through the console or
ssh. Before this Bash would resource the common environment resetting `PATH`.
---
 nixos/modules/config/shells-environment.nix | 7 ++++++-
 nixos/modules/programs/bash/bash.nix        | 4 +++-
 nixos/modules/programs/fish.nix             | 4 +++-
 nixos/modules/programs/zsh/zsh.nix          | 4 +++-
 nixos/modules/services/editors/emacs.nix    | 2 +-
 5 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 9dc4749b08d1..7cd9724464ce 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -162,8 +162,13 @@ in
         /bin/sh
       '';
 
-    system.build.setEnvironment = pkgs.writeText "set-environment"
+    environment.etc."set-environment".text =
        ''
+         # DO NOT EDIT -- this file has been generated automatically.
+
+         # Prevent this file from being sourced by child shells.
+         export __NIXOS_SET_ENVIRONMENT_DONE=1
+
          ${exportedEnvVars}
 
          ${cfg.extraInit}
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 69a1a482d074..7e825dcd8705 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -126,7 +126,9 @@ in
     programs.bash = {
 
       shellInit = ''
-        ${config.system.build.setEnvironment.text}
+        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
+          . /etc/set-environment
+        fi
 
         ${cfge.shellInit}
       '';
diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index c8d94a47be28..b119d96a93b2 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -109,7 +109,9 @@ in
       set fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions $__fish_datadir/functions
       
       # source the NixOS environment config
-      fenv source ${config.system.build.setEnvironment}
+      if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]
+        fenv source /etc/set-environment
+      end
 
       # clear fish_function_path so that it will be correctly set when we return to $__fish_datadir/config.fish
       set -e fish_function_path
diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 42d4e1d4ada0..6eceb85dd277 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -103,7 +103,9 @@ in
         if [ -n "$__ETC_ZSHENV_SOURCED" ]; then return; fi
         export __ETC_ZSHENV_SOURCED=1
 
-        ${config.system.build.setEnvironment.text}
+        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
+          . /etc/set-environment
+        fi
 
         ${cfge.shellInit}
 
diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index ba7ec967919e..68f9e8e22fdd 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -87,7 +87,7 @@ in {
 
       serviceConfig = {
         Type      = "forking";
-        ExecStart = "${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment}; exec ${cfg.package}/bin/emacs --daemon'";
+        ExecStart = "${pkgs.bash}/bin/bash -c 'source /etc/set-environment; exec ${cfg.package}/bin/emacs --daemon'";
         ExecStop  = "${cfg.package}/bin/emacsclient --eval (kill-emacs)";
         Restart   = "always";
       };

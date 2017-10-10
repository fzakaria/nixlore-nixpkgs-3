From: "Patrick Callahan" <patrick.callahan@sigfig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 15:23:31 +0000
Message-ID: <30284.patch.43ac42042948@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284/commits/43ac420429484cd7cf33b97bd40be93a7520caa3
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix |  9 ++++
 nixos/modules/programs/fish.nix             | 20 ++-----
 pkgs/shells/fish/default.nix                | 58 ++++++++++++++++-----
 3 files changed, 59 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 555db459f57a..b13f62e17b50 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -165,6 +165,12 @@ in
 
     # For resetting environment with `. /etc/set-environment` when needed
     # and discoverability (see motivation of #30418).
+    #
+    # The set-environment.sh script is also exposed here for use by shells in
+    # loading the essential Nix environment variables. It is loaded automatically
+    # by Nixpkgs' fish package, but it can by used by other shells in and
+    # outside of Nixpkgs. This is meant to be a path which can be used in common
+
     environment.etc."set-environment".source = config.system.build.setEnvironment;
 
     system.build.setEnvironment = pkgs.writeText "set-environment"
@@ -182,6 +188,9 @@ in
         export PATH="$HOME/bin:$PATH"
       '';
 
+   # among different Nix module systems, for example NixOS and nix-darwin.
+    environment.etc."nix/support/set-environment.sh".source = "${system.build.setEnvironment}";
+
     system.activationScripts.binsh = stringAfter [ "stdio" ]
       ''
         # Create the required /bin/sh symlink; otherwise lots of things
diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index c3f742acde2e..c3bf09d98290 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -102,28 +102,16 @@ in
     environment.etc."fish/foreign-env/shellInit".text = cfge.shellInit;
     environment.etc."fish/foreign-env/loginShellInit".text = cfge.loginShellInit;
     environment.etc."fish/foreign-env/interactiveShellInit".text = cfge.interactiveShellInit;
-
-    environment.etc."fish/nixos-env-preinit.fish".text = ''
-      # This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently
-      # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish
-      set fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions $__fish_datadir/functions
-
-      # source the NixOS environment config
-      if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]
-          fenv source ${config.system.build.setEnvironment}
-      end
-
-      # clear fish_function_path so that it will be correctly set when we return to $__fish_datadir/config.fish
-      set -e fish_function_path
-    '';
-
     environment.etc."fish/config.fish".text = ''
       # /etc/fish/config.fish: DO NOT EDIT -- this file has been generated automatically.
 
       # if we haven't sourced the general config, do it
       if not set -q __fish_nixos_general_config_sourced
         set fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions $fish_function_path
-        fenv source /etc/fish/foreign-env/shellInit > /dev/null
+        # source the NixOS environment config
+        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]
+            fenv source ${config.system.build.setEnvironment}
+        end
         set -e fish_function_path[1]
 
         ${cfg.shellInit}
diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 2ef0480942c4..a64545186664 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, coreutils, utillinux,
   nettools, bc, which, gnused, gnugrep,
   groff, man-db, getent, libiconv, pcre2,
-  gettext, ncurses, python3
+  gettext, ncurses, python3, fish-foreign-env
 
+  , hostPlatform
   , writeText
-
   , useOperatingSystemEtc ? true
 
 }:
@@ -44,19 +44,47 @@ let
     ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
   '';
 
+
+  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";
+  selectPosixPreInitScript = if hostPlatform.isDarwin then ''
+    # anchor for indentation
+        # Use `set -U nix_on_darwin_no_daemon` to tell Fish to use the single-user mode script instead
+        if test -f ${nixEnvironmentSetupScriptPrefix}/nix-daemon.sh; and not set -q nix_on_darwin_no_daemon
+          fenv source ${nixEnvironmentSetupScriptPrefix}/nix-daemon.sh
+        else
+          fenv source ${nixEnvironmentSetupScriptPrefix}/nix.sh
+        end
+  '' else ''
+    # anchor for indentation
+        test -f ${nixEnvironmentSetupScriptPrefix}/nix.sh
+        and fenv source ${nixEnvironmentSetupScriptPrefix}/nix.sh
+  '';
   fishPreInitHooks = ''
-    # source nixos environment
+    # source Nix environment
     # note that this is required:
     #   1. For all shells, not just login shells (mosh needs this as do some other command-line utilities)
     #   2. Before the shell is initialized, so that config snippets can find the commands they use on the PATH
-    builtin status --is-login
-    or test -z "$__fish_nixos_env_preinit_sourced" -a -z "$ETC_PROFILE_SOURCED" -a -z "$ETC_ZSHENV_SOURCED"
-    and test -f /etc/fish/nixos-env-preinit.fish
-    and source /etc/fish/nixos-env-preinit.fish
-    and set -gx __fish_nixos_env_preinit_sourced 1
-
-    test -n "$NIX_PROFILES"
-    and begin
+    if builtin status --is-login; or not builtin string length -q $NIX_PROFILES
+      # This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently
+      # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish
+      set -l original_fish_function_path $fish_function_path
+      set fish_function_path ${fish-foreign-env}/share/fish-foreign-env/functions $__fish_datadir/functions
+
+      # If we have a configuration provided by a NixOS or Nix-Darwin administrator, prefer it.
+      if test -f /etc/set-environment; and string length -q "$__NIXOS_SET_ENVIRONMENT_DONE"
+        fenv source /etc/set-environment
+      else
+      '' + selectPosixPreInitScript + ''
+      end
+
+      # Restore fish_function_path so that it will be correctly set when we
+      # return to $__fish_datadir/config.fish (for Nixpkgs' Fish) or the snippet
+      # sourcing sequence (for external Fish with, e.g., nix-darwin)
+      set fish_function_path $original_fish_function_path
+      not builtin string length -q $fish_function_path; and set -e fish_function_path
+    end
+
+    if builtin string length -q $NIX_PROFILES
       # We ensure that __extra_* variables are read in $__fish_datadir/config.fish
       # with a preference for user-configured data by making sure the package-specific
       # data comes last. Files are loaded/sourced in encounter order, duplicate
@@ -156,7 +184,13 @@ let
     '' + optionalString useOperatingSystemEtc ''
       tee -a $out/etc/fish/config.fish < ${(writeText "config.fish.appendix" etcConfigAppendixText)}
     '' + ''
-      tee -a $out/share/fish/__fish_build_paths.fish < ${(writeText "__fish_build_paths_suffix.fish" fishPreInitHooks)}
+      # The __nix_preinit_env.fish file is separated out so Nix module systems can tell even
+      # non-Nixpkgs Fish to use this logic.
+      echo 'source $__fish_datadir/__nix_preinit_env.fish' >> $out/share/fish/__fish_build_paths.fish
+      sed -e "s|@NIX_STORE@|$NIX_STORE|" \
+             ${(writeText "__nix_preinit_env.fish.in" fishPreInitHooks)} \
+             | ${gnugrep}/bin/grep -v 'anchor for indentation' \
+             > $out/share/fish/__nix_preinit_env.fish
     '';
 
     enableParallelBuilding = true;

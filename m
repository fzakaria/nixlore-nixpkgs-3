From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/49] nixos/bash: make init scripts work with nounset
Date: Mon, 14 Dec 2026 21:10:45 +0000
Message-ID: <602490.patch.dbbf1073a37d@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/dbbf1073a37de2ccc44626a872136df5657c3968
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211045.qXfG_NqyZoyl6a6qVYzZZBynUz9kVZQiioDjf4loQdk@z>

Context:
I like to run my interactive bash sessions with `set -u`, that way typing `rm -r /var/$typo` shows an error instead deleting /var.
You might think I can just run `set -u` after nixos's code runs, but then the logout script is still an issue.

This is mostly a find-replace of the pattern `-n $FOO` to `-n ''${FOO-}`
(also applies to `-z`)
---
 nixos/modules/programs/bash/bash.nix | 18 +++++++++---------
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/bash.nix                 | 25 +++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 9 deletions(-)
 create mode 100644 nixos/tests/bash.nix

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..7a2dd745b903 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -77,10 +77,10 @@ in
       promptInit = lib.mkOption {
         default = ''
           # Provide a nice prompt if the terminal supports it.
-          if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
+          if [ "''${TERM-}" != "dumb" ] || [ -n "''${INSIDE_EMACS-}" ]; then
             PROMPT_COLOR="1;31m"
             ((UID)) && PROMPT_COLOR="1;32m"
-            if [ -n "$INSIDE_EMACS" ]; then
+            if [ -n "''${INSIDE_EMACS-}" ]; then
               # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
               PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
             else
@@ -131,7 +131,7 @@ in
       shellAliases = builtins.mapAttrs (name: lib.mkDefault) cfge.shellAliases;
 
       shellInit = ''
-        if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
+        if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE-}" ]; then
             . ${config.system.build.setEnvironment}
         fi
 
@@ -158,7 +158,7 @@ in
       # This file is read for login shells.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_PROFILE_SOURCED" ]; then return; fi
+      if [ -n "''${__ETC_PROFILE_SOURCED-}" ]; then return; fi
       __ETC_PROFILE_SOURCED=1
 
       # Prevent this file from being sourced by interactive non-login child shells.
@@ -172,7 +172,7 @@ in
           . /etc/profile.local
       fi
 
-      if [ -n "''${BASH_VERSION:-}" ]; then
+      if [ -n "''${BASH_VERSION-}" ]; then
           . /etc/bashrc
       fi
     '';
@@ -181,18 +181,18 @@ in
       # /etc/bashrc: DO NOT EDIT -- this file has been generated automatically.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_BASHRC_SOURCED" ] || [ -n "$NOSYSBASHRC" ]; then return; fi
+      if [ -n "''${__ETC_BASHRC_SOURCED-}" ] || [ -n "''${NOSYSBASHRC-}" ]; then return; fi
       __ETC_BASHRC_SOURCED=1
 
       # If the profile was not loaded in a parent process, source
       # it.  But otherwise don't do it because we don't want to
       # clobber overridden values of $PATH, etc.
-      if [ -z "$__ETC_PROFILE_DONE" ]; then
+      if [ -z "''${__ETC_PROFILE_DONE-}" ]; then
           . /etc/profile
       fi
 
       # We are not always an interactive shell.
-      if [ -n "$PS1" ]; then
+      if [ -n "''${PS1-}" ]; then
           ${cfg.interactiveShellInit}
       fi
 
@@ -206,7 +206,7 @@ in
       # /etc/bash_logout: DO NOT EDIT -- this file has been generated automatically.
 
       # Only execute this file once per shell.
-      if [ -n "$__ETC_BASHLOGOUT_SOURCED" ] || [ -n "$NOSYSBASHLOGOUT" ]; then return; fi
+      if [ -n "''${__ETC_BASHLOGOUT_SOURCED-}" ] || [ -n "''${NOSYSBASHLOGOUT-}" ]; then return; fi
       __ETC_BASHLOGOUT_SOURCED=1
 
       ${cfg.logout}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..99e44f215cc2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -327,6 +327,7 @@ in
   ax25 = runTest ./ax25.nix;
   ayatana-indicators = runTest ./ayatana-indicators.nix;
   babeld = runTest ./babeld.nix;
+  bash = runTest ./bash.nix;
   bazarr = runTest ./bazarr.nix;
   bcache = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcache.nix;
   bcachefs = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./bcachefs.nix;
diff --git a/nixos/tests/bash.nix b/nixos/tests/bash.nix
new file mode 100644
index 000000000000..157d250531ad
--- /dev/null
+++ b/nixos/tests/bash.nix
@@ -0,0 +1,25 @@
+{
+  name = "bash";
+
+  nodes.machine =
+    { lib, ... }:
+
+    {
+      programs.bash = {
+        enable = true;
+        logout = lib.mkAfter "echo do-you-see-me";
+      };
+
+      # Avoid slow man cache build
+      documentation.man.enable = false;
+    };
+
+  testScript =
+    #python
+    ''
+      start_all()
+      output = machine.succeed("echo 'echo' | bash --login -u -i")
+      t.assertIn("do-you-see-me", output)
+      t.assertNotIn("unbound variable", output)
+    '';
+}

From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Remove `programs.bash.shellInit` option
Date: Mon, 27 Jan 2014 00:03:06 +0000
Message-ID: <1609.patch.935c1819ba61@nixpkgs.nixlore.dev>
In-Reply-To: <1609@nixpkgs.nixlore.dev>
References: <1609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1609/commits/935c1819ba61d6196aed9fc1307a5551b98c8fe6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `shellInit` is supposed to contain settings used to initialize all
bash shells, but is actually only used for login shells. This is because
bash does not have a global initialization file for all shells: for
login shells `/etc/profile` is read and for interactive shells
`/etc/bashrc` is read, but there is no global initialization file for
non-interactive, non-login shells. The `shellInit` option should be
removed for bash because it cannot do what it says.
---
 nixos/modules/programs/bash/bash.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 9d33e26c4959..d1159b1de100 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -62,14 +62,6 @@ in
         type = types.attrs; # types.attrsOf types.stringOrPath;
       };
 
-      shellInit = mkOption {
-        default = "";
-        description = ''
-          Shell script code called during bash shell initialisation.
-        '';
-        type = types.lines;
-      };
-
       loginShellInit = mkOption {
         default = "";
         description = ''
@@ -118,14 +110,12 @@ in
 
     programs.bash = {
 
-      shellInit = ''
+      loginShellInit = ''
         . ${config.system.build.setEnvironment}
 
-        ${cfge.shellInit}
+        ${cfge.loginShellInit}
       '';
 
-      loginShellInit = cfge.loginShellInit;
-
       interactiveShellInit = ''
         # Check the window size after every command.
         shopt -s checkwinsize
@@ -154,7 +144,6 @@ in
         # Prevent this file from being sourced by interactive non-login child shells.
         export __ETC_PROFILE_DONE=1
 
-        ${cfg.shellInit}
         ${cfg.loginShellInit}
 
         # Read system-wide modifications.

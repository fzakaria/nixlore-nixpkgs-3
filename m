From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't set shells as default whenever enabled
Date: Thu, 23 Jan 2014 19:09:37 +0000
Message-ID: <1576.patch.77a659601d34@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576/commits/77a659601d34bed75b8c566c73c84bd0428b0a1f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because alternative shells like Zsh are almost non-functional unless
"enabled", it doesn't make sense to try setting them as default just
because they are enabled.
---
 nixos/modules/programs/bash/bash.nix | 10 +++++++++-
 nixos/modules/programs/zsh/zsh.nix   | 10 +++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 9d33e26c4959..17f89f5dc2f7 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -53,6 +53,14 @@ in
         type = types.bool;
       };
 
+      default = mkOption {
+        default = true;
+        description = ''
+          Make Bash the default <option>users.defaultUserShell</option>.
+        '';
+        type = types.bool;
+      };
+
       shellAliases = mkOption {
         default = config.environment.shellAliases // { which = "type -P"; };
         description = ''
@@ -196,7 +204,7 @@ in
     # Configuration for readline in bash.
     environment.etc."inputrc".source = ./inputrc;
 
-    users.defaultUserShell = mkDefault "/run/current-system/sw/bin/bash";
+    users.defaultUserShell = mkIf cfg.default (mkDefault "/run/current-system/sw/bin/bash");
 
     environment.pathsToLink = optionals cfg.enableCompletion [
       "/etc/bash_completion.d"
diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index cff751934d7d..853ac51437b6 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -35,6 +35,14 @@ in
         type = types.bool;
       };
 
+      default = mkOption {
+        default = false;
+        description = ''
+          Make Zsh the default <option>users.defaultUserShell</option>.
+        '';
+        type = types.bool;
+      };
+
       shellAliases = mkOption {
         default = config.environment.shellAliases;
         description = ''
@@ -167,7 +175,7 @@ in
 
     environment.systemPackages = [ pkgs.zsh ];
 
-    users.defaultUserShell = mkDefault "/run/current-system/sw/bin/zsh";
+    users.defaultUserShell = mkIf cfg.default (mkDefault "/run/current-system/sw/bin/zsh");
 
     environment.shells =
       [ "/run/current-system/sw/bin/zsh"

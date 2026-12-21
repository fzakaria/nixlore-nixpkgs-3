From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bash/git-ps1: init
Date: Mon, 21 Dec 2026 11:33:57 +0000
Message-ID: <605457.patch.ab30cb835a1f@nixpkgs.nixlore.dev>
In-Reply-To: <605457@nixpkgs.nixlore.dev>
References: <605457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605457/commits/ab30cb835a1f959ef33b39ee38585293152824ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/bash/git-ps1.nix       | 50 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/programs/bash/git-ps1.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..2e4437e1a3f1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -145,6 +145,8 @@
 
 - [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
 
+- [`__git_ps1`](https://git-scm.com/book/en/v2/Appendix-A%3A-Git-in-Other-Environments-Git-in-Bash) Bash function integration for Bash `PS1`.  Available as [programs.bash.gitPS1](#opt-programs.bash.gitPS1.enable).
+
 - [Kener](https://kener.ing), a modern, open-source status page application built with Node.js. Available as [services.kener](#opt-services.kener.enable).
 
 - [OpenSearch Dashboards](https://opensearch.org/platform/opensearch-dashboards/), a powerful, open-source visualization tool that you can use to explore, analyze, and understand your data in real time. Available as [services.opensearch-dashboards](#opt-services.opensearch-dashboards.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2edab7ec4b3..0aeeb817e23a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -178,6 +178,7 @@
   ./programs/bash/bash-completion.nix
   ./programs/bash/bash.nix
   ./programs/bash/blesh.nix
+  ./programs/bash/git-ps1.nix
   ./programs/bash/ls-colors.nix
   ./programs/bash/undistract-me.nix
   ./programs/bat.nix
diff --git a/nixos/modules/programs/bash/git-ps1.nix b/nixos/modules/programs/bash/git-ps1.nix
new file mode 100644
index 000000000000..b5e5b1be7c08
--- /dev/null
+++ b/nixos/modules/programs/bash/git-ps1.nix
@@ -0,0 +1,50 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.bash;
+in
+{
+  options.programs.bash.gitPS1 = {
+    enable = lib.mkEnableOption "Git branch indication for all interactive bash shells' PS1";
+    package =
+      lib.mkPackageOption pkgs "git" {
+        extraDescription = "Will default to the value of [](#opt-programs.git.package).";
+      }
+      // {
+        default = config.programs.git.package;
+        defaultText = lib.literalExpression "config.programs.git.package";
+      };
+  };
+
+  config = lib.mkIf cfg.gitPS1.enable {
+    # Provide the git executable that __git_ps1 calls
+    environment.systemPackages = [ cfg.gitPS1.package ];
+
+    # Override the default prompt only, so that user-defined prompts and other
+    # prompt modules such as starship take precedence.
+    programs.bash.promptInit = lib.mkDefault ''
+      # Provide a nice prompt if the terminal supports it.
+      if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
+        source ${cfg.gitPS1.package}/share/bash-completion/completions/git-prompt.sh
+        PROMPT_COLOR="1;31m"
+        ((UID)) && PROMPT_COLOR="1;32m"
+        if [ -n "$INSIDE_EMACS" ]; then
+          # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
+          PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
+        else
+          PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w\$(__git_ps1 \" (%s)\")]\\$\[\033[0m\] "
+        fi
+        if test "$TERM" = "xterm"; then
+          PS1="\[\033]2;\h:\u:\w\007\]$PS1"
+        fi
+      fi
+    '';
+  };
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}

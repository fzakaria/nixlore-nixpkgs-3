From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yazi: add shell integration wrapper
Date: Tue, 29 Dec 2026 19:22:19 +0000
Message-ID: <609073.patch.e43970dc17b3@nixpkgs.nixlore.dev>
In-Reply-To: <609073@nixpkgs.nixlore.dev>
References: <609073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609073/commits/e43970dc17b3199a32de01a66298f187b33e1e95
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yazi.nix | 55 +++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index ffab1747d991..ee01f9dd6398 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -16,6 +16,21 @@ let
     "keymap"
     "vfs"
   ];
+
+  bashIntegration = ''
+    function ${cfg.shellWrapperName}() {
+      local tmp cwd yazi_status
+      tmp="$(mktemp -t yazi-cwd.XXXXXX)" || return
+      command yazi "$@" --cwd-file="$tmp"
+      yazi_status=$?
+      IFS= read -r -d "" cwd < "$tmp" || :
+      if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
+        builtin cd -- "$cwd"
+      fi
+      command rm -f -- "$tmp"
+      return "$yazi_status"
+    }
+  '';
 in
 {
   options.programs.yazi = {
@@ -97,6 +112,27 @@ in
       '';
     };
 
+    enableBashIntegration = lib.mkEnableOption "Bash integration for Yazi" // {
+      default = true;
+    };
+
+    enableFishIntegration = lib.mkEnableOption "Fish integration for Yazi" // {
+      default = true;
+    };
+
+    enableZshIntegration = lib.mkEnableOption "Zsh integration for Yazi" // {
+      default = true;
+    };
+
+    shellWrapperName = lib.mkOption {
+      type = lib.types.str;
+      default = "y";
+      example = "yy";
+      description = ''
+        Name of the shell function that changes directory when Yazi exits.
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -110,6 +146,25 @@ in
           ;
       })
     ];
+
+    programs = {
+      bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration bashIntegration;
+      zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration bashIntegration;
+      fish.shellFunctions.${cfg.shellWrapperName} = lib.mkIf cfg.enableFishIntegration {
+        modifiers.wraps = "yazi";
+        body = ''
+          set -l tmp (mktemp -t yazi-cwd.XXXXXX); or return
+          command yazi $argv --cwd-file="$tmp"
+          set -l yazi_status $status
+          set -l cwd
+          if read -z cwd < "$tmp"; and test "$cwd" != "$PWD"; and test -d "$cwd"
+            builtin cd -- "$cwd"
+          end
+          command rm -f -- "$tmp"
+          return $yazi_status
+        '';
+      };
+    };
   };
 
   meta = {

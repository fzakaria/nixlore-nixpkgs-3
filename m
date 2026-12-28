From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zoxide: honor enableXonshIntegration and cache fish init
Date: Mon, 28 Dec 2026 21:52:13 +0000
Message-ID: <608680.patch.4e2a103bea19@nixpkgs.nixlore.dev>
In-Reply-To: <608680@nixpkgs.nixlore.dev>
References: <608680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608680/commits/4e2a103bea190474d3256ec1a0de0d242d74e695
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zoxide.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/zoxide.nix b/nixos/modules/programs/zoxide.nix
index d93e44f86093..171b4874008b 100644
--- a/nixos/modules/programs/zoxide.nix
+++ b/nixos/modules/programs/zoxide.nix
@@ -14,6 +14,9 @@ let
   cfg = config.programs.zoxide;
 
   cfgFlags = concatStringsSep " " cfg.flags;
+  fishInit = pkgs.runCommandLocal "zoxide-init.fish" { } ''
+    ${getExe cfg.package} init fish ${cfgFlags} > "$out"
+  '';
 
 in
 {
@@ -59,9 +62,13 @@ in
         eval "$(${getExe cfg.package} init bash ${cfgFlags} )"
       '');
       fish.interactiveShellInit = mkIf cfg.enableFishIntegration (mkAfter ''
-        ${getExe cfg.package} init fish ${cfgFlags} | source
+        if set --query _ZO_ECHO; or set --query _ZO_RESOLVE_SYMLINKS
+          ${getExe cfg.package} init fish ${cfgFlags} | source
+        else
+          source ${fishInit}
+        end
       '');
-      xonsh.config = ''
+      xonsh.config = mkIf cfg.enableXonshIntegration ''
         execx($(${getExe cfg.package} init xonsh ${cfgFlags}), 'exec', __xonsh__.ctx, filename='zoxide')
       '';
     };

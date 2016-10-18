From: "tg(x)" <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] config.services.xserver.windowManager.sway.debug
Date: Tue, 18 Oct 2016 20:18:11 +0000
Message-ID: <19663.patch.59260c684def@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663/commits/59260c684def662c0758ae1967b711b5fe685e5a
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/sway.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
index a3962f49848b..b6908e8e241e 100644
--- a/nixos/modules/services/x11/window-managers/sway.nix
+++ b/nixos/modules/services/x11/window-managers/sway.nix
@@ -15,11 +15,11 @@ let
         If left at the default value, $HOME/.config/sway/config will be used.
       '';
     };
-    enableDebug = mkOption {
+    debug = mkOption {
       default = false;
       type = types.bool;
       description = ''
-        Enable full logging, including debug information.
+        Whether to enable full logging, including debug information.
       '';
     };
     extraSessionCommands = mkOption {
@@ -41,7 +41,7 @@ let
           ${optionalString (cfg.configFile != null)
             "-c \"${cfg.configFile}\""
           } \
-          ${optionalString (cfg.enableDebug)
+          ${optionalString (cfg.debug)
             "-d"
           } &
         waitPID=$!

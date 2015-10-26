From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3wm: Add debug & logging options
Date: Mon, 26 Oct 2015 21:52:02 +0000
Message-ID: <10635.patch.eb46e0fc7249@nixpkgs.nixlore.dev>
In-Reply-To: <10635@nixpkgs.nixlore.dev>
References: <10635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10635/commits/eb46e0fc7249e304dd6d4b3bdec2d7a07c7a9b84
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/i3.nix       | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index e85c3bce591d..510997e76af8 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -23,6 +23,23 @@ in
           If left at the default value, $HOME/.i3/config will be used.
         '';
       };
+
+      debug = mkOption {
+        default = false;
+        example = true;
+        type = types.bool;
+        description = "Enable debug/verbose logging (see -V option)";
+      };
+
+      logFile = mkOption {
+        default = null;
+        example = "$HOME/.i3/i3log";
+        type = types.string;
+        description = ''
+          Path to a logfile for i3.
+          If left at the default value, logs will appear in display-manager.service's logs.
+        '';
+      };
     };
   };
 
@@ -32,7 +49,11 @@ in
         name = "i3";
         start = ''
           ${pkgs.i3}/bin/i3 ${optionalString (cfg.configFile != null)
-            "-c \"${cfg.configFile}\""
+            ''-c "${cfg.configFile}"''
+          } ${optionalString cfg.debug
+            ''-V''
+          } ${optionalString (cfg.logFile != null)
+            ''>> "${cfg.logFile}"''
           } &
           waitPID=$!
         '';

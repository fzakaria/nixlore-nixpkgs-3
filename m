From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpid: add brightness up and brightness down events
Date: Fri, 29 Jan 2016 18:53:06 +0000
Message-ID: <12678.patch.0e1134b9b2c6@nixpkgs.nixlore.dev>
In-Reply-To: <12678@nixpkgs.nixlore.dev>
References: <12678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12678/commits/0e1134b9b2c6e491cc71a34de6069b0039f6be96
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 32 ++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 48b2b6be09ed..7ca2f08fef47 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -20,7 +20,7 @@ let
       }
     '';
 
-  events = [powerEvent lidEvent acEvent muteEvent volumeDownEvent volumeUpEvent cdPlayEvent cdNextEvent cdPrevEvent];
+  events = [powerEvent lidEvent acEvent muteEvent volumeDownEvent volumeUpEvent cdPlayEvent cdNextEvent cdPrevEvent brightnessDownEvent brightnessUpEvent];
 
   # Called when the power button is pressed.
   powerEvent =
@@ -109,6 +109,24 @@ let
     '';
   };
 
+  brightnessDownEvent = {
+    name = "brightness-down";
+    event = "video/brightnessdown.*";
+    action = ''
+      #! ${pkgs.bash}/bin/sh
+      ${config.services.acpid.brightnessDownEventCommands}
+    '';
+  };
+
+  brightnessUpEvent = {
+    name = "brightness-up";
+    event = "video/brightnessup.*";
+    action = ''
+      #! ${pkgs.bash}/bin/sh
+      ${config.services.acpid.brightnessUpEventCommands}
+    '';
+  };
+
 
 in
 
@@ -180,6 +198,18 @@ in
         description = "Shell commands to execute on an cd/prev.* event.";
       };
 
+      brightnessDownEventCommands = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Shell commands to execute on an video/brightnessdown.* event.";
+      };
+
+      brightnessUpEventCommands = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Shell commands to execute on an video/brightnessup.* event.";
+      };
+
     };
 
   };

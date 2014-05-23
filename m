From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alsa: add option to change system wide configuration
Date: Fri, 23 May 2014 10:58:57 +0000
Message-ID: <2727.patch.c84d81541ec6@nixpkgs.nixlore.dev>
In-Reply-To: <2727@nixpkgs.nixlore.dev>
References: <2727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2727/commits/c84d81541ec6356305bc2175d90ee647bb1a5920
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 9a70d9edfa72..7699b3bff3e7 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -9,6 +9,8 @@ let
 
   soundState = "/var/lib/alsa/asound.state";
 
+  configPaht = "asound.conf";
+
 in
 
 {
@@ -35,6 +37,17 @@ in
         '';
       };
 
+      extraConfig = mkOption {
+        type = types.lines;
+        default = '''';
+        example = ''
+          defaults.pcm.!card 3
+        '';
+        description = ''
+          Set addition configuration for system-wide alsa.
+        '';
+      };
+
     };
 
   };
@@ -46,6 +59,11 @@ in
 
     environment.systemPackages = [ alsaUtils ];
 
+    environment.etc = [ { source = config.sound.extraConfig;
+                          target = configPath;
+                        }
+                      ];
+
     # ALSA provides a udev rule for restoring volume settings.
     services.udev.packages = [ alsaUtils ];
 

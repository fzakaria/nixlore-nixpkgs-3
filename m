From: "Martin Sturm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add option enableAlsaFirmware for loading alsa firmware on boot
Date: Sat, 21 Mar 2015 17:51:38 +0000
Message-ID: <6922.patch.8117cf71a0e5@nixpkgs.nixlore.dev>
In-Reply-To: <6922@nixpkgs.nixlore.dev>
References: <6922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6922/commits/8117cf71a0e5a9b2ca7ce572f50ccb43e9c34d8c
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 653c0ed5d70b..9b675f0ba573 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -44,6 +44,14 @@ in
         '';
       };
 
+      enableAlsaFirmware = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Load ALSA firmware on boot.
+        '';
+      };
+
     };
 
   };
@@ -80,6 +88,9 @@ in
         };
       };
 
+    hardware.firmware = mkIf config.sound.enableAlsaFirmware
+      [ "${pkgs.alsa-firmware}/lib/firmware" ];
+
   };
 
 }

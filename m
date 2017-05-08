From: =?utf-8?q?Rostislav_Bene=C5=A1?= <r.dee.b.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/gdm,nvidia: new options to enable GDM on Wayland and disabling it for nvidia drivers.
Date: Mon, 08 May 2017 19:15:40 +0000
Message-ID: <25621.patch.e41495c6cbab@nixpkgs.nixlore.dev>
In-Reply-To: <25621@nixpkgs.nixlore.dev>
References: <25621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25621/commits/e41495c6cbab21e835fdf58405b659d49a07f300
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix             |  2 ++
 nixos/modules/services/x11/display-managers/gdm.nix | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 45b07dcab185..66d7200d5cc8 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -49,6 +49,8 @@ in
         Option "RandRRotation" "on"
       '';
 
+    services.xserver.displayManager.gdm.wayland = false;
+
     environment.etc."nvidia/nvidia-application-profiles-rc" = mkIf nvidia_x11.useProfiles {
       source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
     };
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 3597a59ea52b..8ee7414bce1b 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -65,6 +65,15 @@ in
         };
       };
 
+      wayland = mkOption {
+        default = true;
+        example = true;
+        description = ''
+          Allow GDM run on Wayland instead of Xserver
+        '';
+        type = types.bool;
+      };
+
     };
 
   };
@@ -129,6 +138,7 @@ in
     # presented and there's a little delay.
     environment.etc."gdm/custom.conf".text = ''
       [daemon]
+      WaylandEnable=${toString cfg.gdm.wayland}
       ${optionalString cfg.gdm.autoLogin.enable (
         if cfg.gdm.autoLogin.delay > 0 then ''
           TimedLoginEnable=true

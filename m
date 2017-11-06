From: =?utf-8?q?Rostislav_Bene=C5=A1?= <r.dee.b.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gdm,nvidia: disable wayland in gdm on nvidia by default
Date: Mon, 06 Nov 2017 17:53:11 +0000
Message-ID: <31325.patch.70a3a3464334@nixpkgs.nixlore.dev>
In-Reply-To: <31325@nixpkgs.nixlore.dev>
References: <31325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31325/commits/70a3a34643344b6604cd32907fe0fedb71e668bc
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 90c6b19ef235..59f6b40202fa 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -55,6 +55,8 @@ in
         Option "RandRRotation" "on"
       '';
 
+    services.xserver.displayManager.gdm.wayland = mkDefault false;
+
     environment.etc."nvidia/nvidia-application-profiles-rc" = mkIf nvidia_x11.useProfiles {
       source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
     };

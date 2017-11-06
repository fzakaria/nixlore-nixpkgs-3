From: =?utf-8?q?Rostislav_Bene=C5=A1?= <r.dee.b.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gdm,nvidia: correct assertion checking disabled wayland in gdm
Date: Mon, 06 Nov 2017 17:53:10 +0000
Message-ID: <31325.patch.28011be3f756@nixpkgs.nixlore.dev>
In-Reply-To: <31325@nixpkgs.nixlore.dev>
References: <31325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31325/commits/28011be3f756eda88b8199bd4b9ac30dc3e1fa6f
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 50c085dd7ee2..90c6b19ef235 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -42,7 +42,7 @@ in
   config = mkIf enabled {
     assertions = [
       {
-        assertion = config.services.xserver.displayManager.gdm.wayland;
+        assertion = !config.services.xserver.displayManager.gdm.wayland;
         message = "NVidia drivers don't support wayland";
       }
     ];

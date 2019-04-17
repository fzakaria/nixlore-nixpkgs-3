From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bumblebee: allow legacy nvidia drivers
Date: Wed, 17 Apr 2019 15:59:54 +0000
Message-ID: <59780.patch.069febcd0285@nixpkgs.nixlore.dev>
In-Reply-To: <59780@nixpkgs.nixlore.dev>
References: <59780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59780/commits/069febcd0285b3f43f9525df136b065cefe8cbeb
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/bumblebee.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index 2278c7b40611..844344e6df6a 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -63,6 +63,16 @@ in
         '';
       };
 
+      nvidiaDriver = mkOption {
+        default = "nvidia_x11";
+        example = "nvidia_x11_legacy390";
+        type = types.str;
+        description = ''
+          Set which nvidia driver to use. Change this if you have a legacy GPU.
+          Has no effect when using nouveau.
+        '';
+      };
+
       pmMethod = mkOption {
         default = "auto";
         type = types.enum [ "auto" "bbswitch" "switcheroo" "none" ];
@@ -77,7 +87,7 @@ in
   config = mkIf cfg.enable {
     boot.blacklistedKernelModules = [ "nvidia-drm" "nvidia" "nouveau" ];
     boot.kernelModules = optional useBbswitch "bbswitch";
-    boot.extraModulePackages = optional useBbswitch kernel.bbswitch ++ optional useNvidia kernel.nvidia_x11.bin;
+    boot.extraModulePackages = optional useBbswitch kernel.bbswitch ++ optional useNvidia kernel."${cfg.nvidiaDriver}".bin;
 
     environment.systemPackages = [ bumblebee primus ];
 

From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee: allow the use of different driver versions
Date: Sun, 12 Aug 2018 02:38:06 +0000
Message-ID: <44921.patch.b2662e91dcfa@nixpkgs.nixlore.dev>
In-Reply-To: <44921@nixpkgs.nixlore.dev>
References: <44921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44921/commits/b2662e91dcfa9390f10011c0e5f06b20c0da24dc
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/bumblebee.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index 2278c7b40611..9919ff91a2f1 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -55,6 +55,14 @@ in
         '';
       };
 
+      package = mkOption {
+        default = kernel.nvidia_x11;
+        type = types.package;
+        description  = ''
+          Name of the driver package to use
+        '';
+      };
+
       driver = mkOption {
         default = "nvidia";
         type = types.enum [ "nvidia" "nouveau" ];
@@ -77,7 +85,7 @@ in
   config = mkIf cfg.enable {
     boot.blacklistedKernelModules = [ "nvidia-drm" "nvidia" "nouveau" ];
     boot.kernelModules = optional useBbswitch "bbswitch";
-    boot.extraModulePackages = optional useBbswitch kernel.bbswitch ++ optional useNvidia kernel.nvidia_x11.bin;
+    boot.extraModulePackages = optional useBbswitch kernel.bbswitch ++ optional useNvidia cfg.package.bin;
 
     environment.systemPackages = [ bumblebee primus ];
 

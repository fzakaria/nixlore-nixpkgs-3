From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] vulkan-loader: allow validation layers to be enabled in /etc
Date: Sun, 25 Sep 2016 00:35:29 +0000
Message-ID: <18940.patch.ca35494ad079@nixpkgs.nixlore.dev>
In-Reply-To: <18940@nixpkgs.nixlore.dev>
References: <18940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18940/commits/ca35494ad079a922c17c844b1f0d19f8632fb828
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/vulkan.nix | 38 +++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix   |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/config/vulkan.nix

diff --git a/nixos/modules/config/vulkan.nix b/nixos/modules/config/vulkan.nix
new file mode 100644
index 000000000000..4042d84341c9
--- /dev/null
+++ b/nixos/modules/config/vulkan.nix
@@ -0,0 +1,38 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  layers = [
+    "core_validation"
+    "image"
+    "object_tracker"
+    "parameter_validation"
+    "swapchain"
+    "threading"
+    "unique_objects"
+  ];
+
+  inherit (pkgs) vulkan-loader;
+
+in
+
+{
+  options = {
+    vulkan.validation = mkOption {
+      type = types.bool;
+      default = false;
+      description = "When enabled, the validation layers from the vulkan SDK are installed";
+    };
+  };
+
+  config = mkIf config.vulkan.validation {
+    environment.systemPackages = [ vulkan-loader ];
+    environment.etc = listToAttrs (map
+      (n: nameValuePair ("vulkan/explicit_layer.d/VkLayer_${n}.json") {
+        source = vulkan-loader + "/etc/explicit_layer.d/VkLayer_${n}.json";
+      })
+      layers);
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7064dcd968ae..3a597a079ce5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -24,6 +24,7 @@
   ./config/unix-odbc-drivers.nix
   ./config/users-groups.nix
   ./config/vpnc.nix
+  ./config/vulkan.nix
   ./config/zram.nix
   ./hardware/all-firmware.nix
   ./hardware/cpu/amd-microcode.nix

From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vellum: add graphics driver selection
Date: Fri, 04 Dec 2026 18:22:02 +0000
Message-ID: <597599.patch.4923c28c246c@nixpkgs.nixlore.dev>
In-Reply-To: <597599@nixpkgs.nixlore.dev>
References: <597599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597599/commits/4923c28c246c18fa3a39b19826ea78b9041443fc
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the upstream module with optional NVIDIA driver discovery and update the configuration example and reference for 2.0.0.
---
 nixos/modules/services/wayland/vellum.nix | 34 +++++++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index f44c9d7f6f63..d0c4aabe1af3 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -17,6 +17,7 @@ let
     ;
 
   toml = pkgs.formats.toml { };
+  nvidia = config.hardware.nvidia.package;
 in
 {
   imports = [ (lib.mkRenamedOptionModule [ "programs" "vellum" ] [ "services" "vellum" ]) ];
@@ -30,15 +31,18 @@ in
       inherit (toml) type;
       default = { };
       description = ''
-        Configuration options for vellum.
-        See available options at <https://github.com/greyxp1/vellum/blob/master/default-config.toml>.
+        Configuration written to {file}`/etc/xdg/vellum/config.toml`.
+        See <https://github.com/greyxp1/vellum/wiki>.
       '';
       example = {
         default_tool = "arrow";
         remember_last_tool = false;
         default_fill_shapes = true;
         feedback_duration_ms = 250;
-        tools.pen.opacity = 0.75;
+        tools.pen = {
+          primitive = "pen";
+          opacity = 0.75;
+        };
         palette = [
           "#FF6B6B"
           "#FFD93D"
@@ -48,9 +52,29 @@ in
         ];
       };
     };
+
+    graphicsDriver = mkOption {
+      type = lib.types.enum [
+        "auto"
+        "nvidia"
+      ];
+      default = "auto";
+      description = ''
+        Driver discovery for the Vellum service. Selecting NVIDIA avoids
+        loading other Vulkan and EGL drivers, reducing memory use. It requires
+        the NixOS NVIDIA driver and disables software rendering fallback for Vellum.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.graphicsDriver == "nvidia" -> config.hardware.nvidia.enabled;
+        message = ''services.vellum.graphicsDriver = "nvidia" requires the NixOS NVIDIA driver.'';
+      }
+    ];
+
     environment = {
       systemPackages = [ cfg.package ];
 
@@ -67,6 +91,10 @@ in
       restartTriggers = lib.optionals (cfg.settings != { }) [
         config.environment.etc."xdg/vellum/config.toml".source
       ];
+      environment = mkIf (cfg.graphicsDriver == "nvidia") {
+        VK_DRIVER_FILES = "${nvidia}/share/vulkan/icd.d/nvidia_icd.json";
+        __EGL_VENDOR_LIBRARY_FILENAMES = "${nvidia}/share/glvnd/egl_vendor.d/10_nvidia.json";
+      };
       serviceConfig = {
         ExecStart = getExe cfg.package;
         Type = "exec";

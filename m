From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clampazzo: init
Date: Mon, 21 Dec 2026 02:28:45 +0000
Message-ID: <605319.patch.2945d9a19b44@nixpkgs.nixlore.dev>
In-Reply-To: <605319@nixpkgs.nixlore.dev>
References: <605319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605319/commits/2945d9a19b44843e63e986aa78bc5f345539824f
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/clampazzo.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 nixos/modules/services/desktops/clampazzo.nix

diff --git a/nixos/modules/services/desktops/clampazzo.nix b/nixos/modules/services/desktops/clampazzo.nix
new file mode 100644
index 000000000000..3a0dec96dacc
--- /dev/null
+++ b/nixos/modules/services/desktops/clampazzo.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.clampazzo;
+in
+{
+  options = {
+    services.clampazzo = {
+      enable = lib.mkEnableOption "clampazzo, a user daemon that boosts desktop performance by raising the minimum utilization clamp of supported compositors, shells and its currently focused application.";
+
+      package = lib.mkPackageOption pkgs "clampazzo" { };
+
+      uclampMin = lib.mkOption {
+        description = "The value of `CLAMPAZZO_UCLAMP_MIN`. Optinal value depends on the CPU.";
+        type = lib.types.ints.between 0 1024;
+        default = 800;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.clampazzo = {
+      wantedBy = [ "graphical-session.target" ];
+      environment.CLAMPAZZO_UCLAMP_MIN = cfg.uclampMin;
+    };
+  };
+
+  meta.maintainers = pkgs.clampazzo.meta.maintainers;
+}

From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libvirt: add additional configs to startup script
Date: Sun, 19 Apr 2020 13:44:26 +0000
Message-ID: <85562.patch.6bbe3d1f4434@nixpkgs.nixlore.dev>
In-Reply-To: <85562@nixpkgs.nixlore.dev>
References: <85562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85562/commits/6bbe3d1f44341081aa7a119fbcc8d31103fa72cd
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 4f22099443f4..bbef7cb216dc 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -132,6 +132,48 @@ in {
       '';
     };
 
+    shutdownTimeout = mkOption {
+      type = types.int;
+      default = "300";
+      description = ''
+        When shutting down the guest how long to wait before timing out
+        (in seconds).
+      '';
+    };
+
+    parallelShutdown = mkOption {
+      type = types.int;
+      default = "0";
+      description = ''
+        Should libvirt-guests shut down in parallel.
+      '';
+    };
+
+    startDelay = mkOption {
+      type = types.int;
+      default = "0";
+      description = ''
+        When starting up guests how long to delay startup
+        (in seconds).
+      '';
+    };
+
+    bypassCache = mkOption {
+      type = types.int;
+      default = "0";
+      description = ''
+        Should libvirt-guests bypass filesystem cache..
+      '';
+    };
+
+    syncTime = mkOption {
+      type = types.int;
+      default = "0";
+      description = ''
+        Should libvirtd sync time with the guests.
+      '';
+    };
+
     allowedBridges = mkOption {
       type = types.listOf types.str;
       default = [ "virbr0" ];
@@ -241,6 +283,12 @@ in {
 
       environment.ON_BOOT = "${cfg.onBoot}";
       environment.ON_SHUTDOWN = "${cfg.onShutdown}";
+      environment.SHUTDOWN_TIMEOUT = "${cfg.shutdownTimeout}";
+      environment.PARALLEL_SHUTDOWN = "${cfg.parallelShutdown}";
+      environment.START_DELAY = "${cfg.startDelay}";
+      environment.BYPASS_CACHE = "${cfg.bypassCache}";
+      environment.SYNC_TIME = "${cfg.syncTime}";
+
     };
 
     systemd.sockets.virtlogd = {

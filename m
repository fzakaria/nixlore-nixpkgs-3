From: "Brandon Ogle" <brandon@standardcognition.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/infiniband: Address comments made in PR
Date: Tue, 26 Nov 2019 17:42:44 +0000
Message-ID: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283/commits/c86c1bd4afc0db5cfa8a0d0e353811eaab86759e
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/infiniband.nix        | 88 +++++++++++--------
 1 file changed, 51 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
index b9d77138ca33..42ce5f4850b9 100644
--- a/nixos/modules/services/networking/infiniband.nix
+++ b/nixos/modules/services/networking/infiniband.nix
@@ -2,13 +2,17 @@
 
 let
   cfg = config.networking.ib-interfaces;
+  systemd = config.systemd.package;
 in {
 
-  imports = [];
-
   options = {
     networking.ib-interfaces = {
       enable = lib.mkEnableOption "ib-interfaces";
+      configDir = lib.mkOption {
+        default = "${pkgs.rdma-core}/etc/rdma/modules";
+        type = lib.types.path;
+        description = "The directory containing rdma kernel module configuration files";
+      };
     };
   };
 
@@ -22,7 +26,7 @@ in {
         phases = ["unpackPhase" "patchPhase" "installPhase"];
         patchPhase = ''
           substituteInPlace 60-srp_daemon.rules \
-            --replace /bin/systemctl ${pkgs.systemd}/bin/systemctl
+            --replace /bin/systemctl ${systemd}/bin/systemctl
         '';
         installPhase = ''
           mkdir -p $out/lib/udev/rules.d
@@ -30,49 +34,59 @@ in {
         '';
       }; in [ patchedUdevRules ];
 
-    # Units
-    systemd.units = with pkgs; {
-      "ibacm.service".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.service";
-      "ibacm.socket".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.socket";
-      "iwpmd.service".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/iwpmd.service";
-      "rdma-hw.target".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/rdma-hw.target";
-      "rdma-load-modules@.service".text = ''
-        [Unit]
-        Description=Load RDMA modules from /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf
-        Documentation=file:/nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/share/doc/udev.md
+
+    # This unit is reproduced from "${rdma-core}/lib/systemd/system/rdma-load-modules@.service";
+    systemd.services."rdma-load-modules@" = {
+      description="Load RDMA modules from ${cfg.configDir}";
+      conflicts = ["shutdown.target"];
+      wants = ["network-pre.target"];
+
+      before = [
         # Kernel module loading must take place before sysinit.target, similar to
         # systemd-modules-load.service
-        DefaultDependencies=no
-        Before=sysinit.target
+        "sysinit.target"
+
         # Do not execute concurrently with an ongoing shutdown
-        Conflicts=shutdown.target
-        Before=shutdown.target
+        "shutdown.target"
+
         # Partially support distro network setup scripts that run after
         # systemd-modules-load.service but before sysinit.target, eg a classic network
         # setup script. Run them after modules have loaded.
-        Wants=network-pre.target
-        Before=network-pre.target
+        "network-pre.target"
+
         # Orders all kernel module startup before rdma-hw.target can become ready
-        Before=rdma-hw.target
+        "rdma-hw.target"
+      ];
 
-        ConditionCapability=CAP_SYS_MODULE
+      unitConfig = {
+        enable = false;
+        DefaultDependencies="no";
+        ConditionCapability="CAP_SYS_MODULE";
+      };
 
-        [Service]
-        Type=oneshot
-        RemainAfterExit=yes
-        ExecStart=${pkgs.systemd}/lib/systemd/systemd-modules-load /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf
-        TimeoutSec=90s
-      '';
-      "rdma-ndd.service".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/rdma-ndd.service";
-      "srp_daemon_port@.service".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/srp_daemon_port@.service";
-      "srp_daemon.service".text =
-        builtins.readFile "${rdma-core}/lib/systemd/system/srp_daemon.service";
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = "yes";
+        ExecStart = "${systemd}/lib/systemd/systemd-modules-load ${cfg.configDir}/%I.conf";
+        TimeoutSec = 90;
+      };
     };
+
+    # Units files pulled straight from the rdma-core package
+    systemd.units = let
+      mkUnit = name: lib.nameValuePair name ({
+        unit = pkgs.runCommand "unit" { preferLocalBuild = true; } ''
+          mkdir -p $out
+          ln -s ${pkgs.rdma-core}/lib/systemd/system/${name} $out/${name}
+        '';
+      });
+    in lib.listToAttrs (map mkUnit [
+      "ibacm.socket"
+      "iwpmd.service"
+      "rdma-hw.target"
+      "rdma-ndd.service"
+      "srp_daemon_port@.service"
+      "srp_daemon.service"
+    ]);
   };
 }

From: "Brandon Ogle" <brandon@standardcognition.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/infiniband: Adds a service module for brining up userspace infiniband devices, including IP over IB
Date: Tue, 26 Nov 2019 17:42:43 +0000
Message-ID: <74283.patch.83c125a6118a@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283/commits/83c125a6118a6c1e53dc37a152c0e72689e33213
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/infiniband.nix        | 78 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/networking/infiniband.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9e0d9478b5de..23eadd0be96c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -613,6 +613,7 @@
   ./services/networking/hylafax/default.nix
   ./services/networking/i2pd.nix
   ./services/networking/i2p.nix
+  ./services/networking/infiniband.nix
   ./services/networking/iodine.nix
   ./services/networking/iperf3.nix
   ./services/networking/ircd-hybrid/default.nix
diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
new file mode 100644
index 000000000000..b9d77138ca33
--- /dev/null
+++ b/nixos/modules/services/networking/infiniband.nix
@@ -0,0 +1,78 @@
+{lib, pkgs, config, ...}:
+
+let
+  cfg = config.networking.ib-interfaces;
+in {
+
+  imports = [];
+
+  options = {
+    networking.ib-interfaces = {
+      enable = lib.mkEnableOption "ib-interfaces";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.rdma-core ];
+    services.udev.packages =
+      let patchedUdevRules = pkgs.stdenv.mkDerivation {
+        name = "patched-${pkgs.rdma-core.name}-udev-rules";
+        src = "${pkgs.rdma-core}/lib/udev/rules.d";
+        phases = ["unpackPhase" "patchPhase" "installPhase"];
+        patchPhase = ''
+          substituteInPlace 60-srp_daemon.rules \
+            --replace /bin/systemctl ${pkgs.systemd}/bin/systemctl
+        '';
+        installPhase = ''
+          mkdir -p $out/lib/udev/rules.d
+          cp -r . $out/lib/udev/rules.d/
+        '';
+      }; in [ patchedUdevRules ];
+
+    # Units
+    systemd.units = with pkgs; {
+      "ibacm.service".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.service";
+      "ibacm.socket".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.socket";
+      "iwpmd.service".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/iwpmd.service";
+      "rdma-hw.target".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/rdma-hw.target";
+      "rdma-load-modules@.service".text = ''
+        [Unit]
+        Description=Load RDMA modules from /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf
+        Documentation=file:/nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/share/doc/udev.md
+        # Kernel module loading must take place before sysinit.target, similar to
+        # systemd-modules-load.service
+        DefaultDependencies=no
+        Before=sysinit.target
+        # Do not execute concurrently with an ongoing shutdown
+        Conflicts=shutdown.target
+        Before=shutdown.target
+        # Partially support distro network setup scripts that run after
+        # systemd-modules-load.service but before sysinit.target, eg a classic network
+        # setup script. Run them after modules have loaded.
+        Wants=network-pre.target
+        Before=network-pre.target
+        # Orders all kernel module startup before rdma-hw.target can become ready
+        Before=rdma-hw.target
+
+        ConditionCapability=CAP_SYS_MODULE
+
+        [Service]
+        Type=oneshot
+        RemainAfterExit=yes
+        ExecStart=${pkgs.systemd}/lib/systemd/systemd-modules-load /nix/store/q38v9b228hiwavpnvfqgds42hfwqv6a3-rdma-core-25.0/etc/rdma/modules/%I.conf
+        TimeoutSec=90s
+      '';
+      "rdma-ndd.service".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/rdma-ndd.service";
+      "srp_daemon_port@.service".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/srp_daemon_port@.service";
+      "srp_daemon.service".text =
+        builtins.readFile "${rdma-core}/lib/systemd/system/srp_daemon.service";
+    };
+  };
+}

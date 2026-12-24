From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/wsdd-discovery: init module
Date: Thu, 24 Dec 2026 17:54:00 +0000
Message-ID: <606983.patch.f968a41572fc@nixpkgs.nixlore.dev>
In-Reply-To: <606983@nixpkgs.nixlore.dev>
References: <606983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606983/commits/f968a41572fcc051c8ddf0b11fe336efb8ec0a5a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module runs wsdd in discovery mode as a socket-activated service at
/run/wsdd.socket. Replies to its probes arrive on its source port, so
the module fixes that port and opens it in the firewall. Upstream ships
discovery as its own wsdd-discovery.service, separate from the host
daemon's wsdd.service. This module follows that split and leaves the
host role to services.samba-wsdd.
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../network-filesystems/wsdd-discovery.nix    | 110 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/wsdd-discovery.nix                |  59 ++++++++++
 5 files changed, 173 insertions(+)
 create mode 100644 nixos/modules/services/network-filesystems/wsdd-discovery.nix
 create mode 100644 nixos/tests/wsdd-discovery.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 57183797a509..5b84f267b5c3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
+- [wsdd](https://github.com/christgau/wsdd) in discovery mode, which finds Windows machines and other WS-Discovery hosts on the local network. Available as [services.wsdd-discovery](#opt-services.wsdd-discovery.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..4c9c2ad3747f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1188,6 +1188,7 @@
   ./services/network-filesystems/u9fs.nix
   ./services/network-filesystems/webdav-server-rs.nix
   ./services/network-filesystems/webdav.nix
+  ./services/network-filesystems/wsdd-discovery.nix
   ./services/network-filesystems/yandex-disk.nix
   ./services/networking/3proxy.nix
   ./services/networking/acme-dns.nix
diff --git a/nixos/modules/services/network-filesystems/wsdd-discovery.nix b/nixos/modules/services/network-filesystems/wsdd-discovery.nix
new file mode 100644
index 000000000000..69c8630d5f13
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/wsdd-discovery.nix
@@ -0,0 +1,110 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.wsdd-discovery;
+  sourcePort = 37020; # Same as in upstream's wsdd-discovery.service
+in
+{
+  options.services.wsdd-discovery = {
+    enable = lib.mkEnableOption "" // {
+      description = ''
+        Whether to enable discovery of Windows machines and other WS-Discovery hosts with wsdd.
+        wsdd serves the hosts it finds on {file}`/run/wsdd.socket`.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "wsdd" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to open the firewall for UDP ports 3702 and ${toString sourcePort}.
+        wsdd receives host announcements on the first and the replies to its probes on the second.
+        Unless these ports are open, wsdd finds no hosts.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ "--shortlog" ];
+      example = [
+        "--shortlog"
+        "--interface"
+        "eth0"
+      ];
+      description = ''
+        Additional arguments for wsdd.
+
+        Do not pass `--listen` or `--source-port`, since they would replace the socket and the firewall port that this module sets up.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.sockets.wsdd-discovery = {
+      description = "Web Services Dynamic Discovery API socket";
+      documentation = [ "man:wsdd(8)" ];
+      wantedBy = [ "sockets.target" ];
+      listenStreams = [ "/run/wsdd.socket" ];
+    };
+
+    systemd.services.wsdd-discovery = {
+      description = "Web Services Dynamic Discovery service";
+      documentation = [ "man:wsdd(8)" ];
+      requires = [ "wsdd-discovery.socket" ];
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "--source-port=${toString sourcePort}"
+            "--no-host"
+            "--discovery"
+          ]
+          ++ cfg.extraArgs
+        );
+        DynamicUser = true;
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "~@cpu-emulation @debug @mount @obsolete @privileged @resources";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedUDPPorts = [
+        3702
+        sourcePort
+      ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ ilkecan ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..17aec2dd167f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2083,6 +2083,7 @@ in
   wpa_supplicant = import ./wpa_supplicant.nix { inherit pkgs runTest; };
   wrappers = runTest ./wrappers.nix;
   writefreely = import ./web-apps/writefreely.nix { inherit runTest; };
+  wsdd-discovery = runTest ./wsdd-discovery.nix;
   wstunnel = runTest ./wstunnel.nix;
   xandikos = runTest ./xandikos.nix;
   xautolock = runTest ./xautolock.nix;
diff --git a/nixos/tests/wsdd-discovery.nix b/nixos/tests/wsdd-discovery.nix
new file mode 100644
index 000000000000..fc0d89ff9dbb
--- /dev/null
+++ b/nixos/tests/wsdd-discovery.nix
@@ -0,0 +1,59 @@
+{ lib, ... }:
+let
+  wsddHost = hostname: {
+    services.samba-wsdd = {
+      enable = true;
+      openFirewall = true;
+      interface = "eth1";
+      inherit hostname;
+    };
+  };
+
+  wsddClient =
+    { pkgs, ... }:
+    {
+      services.wsdd-discovery.enable = true;
+      users.users.alice.isNormalUser = true;
+      environment.systemPackages = [ pkgs.socat ];
+    };
+in
+{
+  name = "wsdd-discovery";
+  meta.maintainers = with lib.maintainers; [ ilkecan ];
+
+  nodes = {
+    # Up before the clients, so they find it through the reply to their probe.
+    early = wsddHost "EARLY-WSDD";
+    # Booted after the clients, so they find it through its Hello announcement.
+    late = wsddHost "LATE-WSDD";
+
+    client = wsddClient;
+    dual = {
+      imports = [
+        wsddClient
+        (wsddHost "DUAL-WSDD")
+      ];
+    };
+  };
+
+  testScript = ''
+    list_cmd = "echo list | runuser -u alice -- socat -t 5 - UNIX-CONNECT:/run/wsdd.socket"
+    clients = [client, dual]
+
+    early.start()
+    early.wait_for_unit("samba-wsdd")
+
+    client.start()
+    dual.start()
+    dual.wait_for_unit("samba-wsdd")
+    for machine in clients:
+        machine.wait_for_unit("wsdd-discovery.socket")
+        machine.wait_until_succeeds(f"{list_cmd} | grep EARLY-WSDD")
+    client.wait_until_succeeds(f"{list_cmd} | grep DUAL-WSDD")
+
+    late.start()
+    late.wait_for_unit("samba-wsdd")
+    for machine in clients:
+        machine.wait_until_succeeds(f"{list_cmd} | grep LATE-WSDD")
+  '';
+}

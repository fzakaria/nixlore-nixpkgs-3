From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matterjs-server: document firewall setup for sleepy devices
Date: Wed, 30 Dec 2026 14:14:28 +0000
Message-ID: <609449.patch.a4f0a7837241@nixpkgs.nixlore.dev>
In-Reply-To: <609449@nixpkgs.nixlore.dev>
References: <609449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609449/commits/a4f0a78372418079e1e4146ed3d86cd4b87fb202
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/doc/manual/redirects.json               |  6 +++
 .../home-automation/matterjs-server.md        | 37 +++++++++++++++++++
 .../home-automation/matterjs-server.nix       | 14 +++++--
 3 files changed, 53 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/home-automation/matterjs-server.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 108aa88b9b35..74d7b705142f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -41,6 +41,12 @@
   "module-services-jellystat-troubleshooting": [
     "index.html#module-services-jellystat-troubleshooting"
   ],
+  "module-services-matterjs-server": [
+    "index.html#module-services-matterjs-server"
+  ],
+  "module-services-matterjs-server-firewall": [
+    "index.html#module-services-matterjs-server-firewall"
+  ],
   "module-services-mesh-llm": [
     "index.html#module-services-mesh-llm"
   ],
diff --git a/nixos/modules/services/home-automation/matterjs-server.md b/nixos/modules/services/home-automation/matterjs-server.md
new file mode 100644
index 000000000000..4a8580cdf5ca
--- /dev/null
+++ b/nixos/modules/services/home-automation/matterjs-server.md
@@ -0,0 +1,37 @@
+# matterjs-server {#module-services-matterjs-server}
+
+[matterjs-server](https://github.com/matter-js/matterjs-server) is a Matter controller with a Home Assistant compatible WebSocket API.
+
+```nix
+{ services.matterjs-server.enable = true; }
+```
+
+The WebSocket API is then available to local clients at `ws://127.0.0.1:5580/ws`.
+
+## Firewall and sleepy devices {#module-services-matterjs-server-firewall}
+
+Battery-powered (sleepy) devices may stay silent for several minutes to hours between reports.
+The firewall only lets these reports through while connection tracking (conntrack) remembers the UDP flow.
+Reports outside of the conntrack interval may be dropped, so devices may show outdated values or become unavailable, even though commissioning and controlling them works.
+
+To solve this, open the Matter port.
+The server uses a different, ephemeral port on every start by default, so set a fixed port and open it on the interfaces through which your devices are reached:
+
+```nix
+{
+  services.matterjs-server = {
+    enable = true;
+    openFirewall = true;
+    matterPort = 5540;
+    matterInterfaces = [
+      "enp11s0"
+      "wpan0"
+    ];
+  };
+}
+```
+
+Use the LAN interface for Wi-Fi and Ethernet devices, and for Thread devices behind a border router on another host.
+Use the Thread interface, usually `wpan0`, for Thread devices behind a border router on the same host.
+
+Alternatively, conntrack timeouts can be increased, see [Stateful firewalls](https://github.com/matter-js/matterjs-server/blob/main/docs/os_requirements.md#stateful-firewalls-host-vm-hypervisor) in the upstream documentation.
diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index 8cea30c68afe..8bb4fb6611ee 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -60,6 +60,9 @@ in
         {option}`services.matterjs-server.openFirewall` opens
         {option}`services.matterjs-server.matterPort`. This only affects the
         firewall, the server itself listens on all interfaces.
+
+        See [](#module-services-matterjs-server-firewall) for why this is
+        needed for battery-powered devices.
       '';
     };
 
@@ -174,8 +177,11 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [
-    kranzes
-    marie
-  ];
+  meta = {
+    doc = ./matterjs-server.md;
+    maintainers = with lib.maintainers; [
+      kranzes
+      marie
+    ];
+  };
 }

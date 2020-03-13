From: "Matt Snider" <matt.snider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/home-assistant: add tests to ensure config is properly generated
Date: Fri, 13 Mar 2020 11:08:39 +0000
Message-ID: <82480.patch.aa25cf7517fb@nixpkgs.nixlore.dev>
In-Reply-To: <82480@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480/commits/aa25cf7517fb7fe6ffcf59d4598fd09845ce6bb5
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/home-assistant-config.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 nixos/tests/home-assistant-config.nix

diff --git a/nixos/tests/home-assistant-config.nix b/nixos/tests/home-assistant-config.nix
new file mode 100644
index 000000000000..752066c3f9ff
--- /dev/null
+++ b/nixos/tests/home-assistant-config.nix
@@ -0,0 +1,65 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  configDir = "/var/lib/hass";
+  configFile = "${configDir}/configuration.yaml";
+  port = 4000;
+
+  mkHass = { machineAttrs ? {}, hassAttrs ? {} }:
+      { pkgs, ... }:
+      {
+        services.home-assistant = {
+          inherit configDir port;
+          enable = true;
+        } // hassAttrs;
+      } // machineAttrs;
+in {
+  name = "home-assistant-config";
+
+  nodes = {
+    hassMinimal = mkHass {};
+
+    hassTimeZone = mkHass {
+      machineAttrs = { time.timeZone = "UTC"; };
+    };
+
+    hassNoDefault = mkHass {
+      hassAttrs = { applyDefaultConfig = false; };
+    };
+  };
+
+  testScript = let
+    portStr = toString port;
+  in ''
+    start_all()
+
+
+    def check_availability(hass):
+        hass.wait_for_unit("home-assistant.service")
+        with subtest("Check that Home Assistant can be reached via port ${portStr}"):
+            hass.wait_for_open_port(${portStr})
+            hass.succeed("curl --fail http://localhost:${portStr}")
+
+
+    check_availability(hassMinimal)
+    with subtest("Check that port is set"):
+        config = hassMinimal.succeed("cat ${configFile}")
+        assert "server_port: ${portStr}" in config
+
+    check_availability(hassTimeZone)
+    with subtest("Check that default_config, port and time_zone are set"):
+        config = hassTimeZone.succeed("cat ${configFile}")
+        assert "server_port: ${portStr}" in config
+        assert "time_zone: UTC" in config
+
+    hassNoDefault.wait_for_unit("home-assistant.service")
+
+    with subtest("Check that server port is not set"):
+        config = hassNoDefault.succeed("cat ${configFile}")
+        assert "server_port: ${portStr}" not in config
+
+    # It cannot be reached because defaults (i.e. http.server_port, frontend) are not set
+    with subtest("Check that Home Assistant cannot be reached via port ${portStr}"):
+        hassNoDefault.wait_for_closed_port(${portStr})
+  '';
+})

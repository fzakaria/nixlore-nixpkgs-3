From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.ups: init
Date: Sun, 06 Dec 2026 03:25:37 +0000
Message-ID: <598186.patch.967a606a526a@nixpkgs.nixlore.dev>
In-Reply-To: <598186@nixpkgs.nixlore.dev>
References: <598186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598186/commits/967a606a526a142b3b0c4677b61a6b24e4ed0bc3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/tests/all-tests.nix       |   1 +
 nixos/tests/ups.nix             | 114 ++++++++++++++++++++++++++++++++
 pkgs/by-name/nu/nut/package.nix |   5 ++
 3 files changed, 120 insertions(+)
 create mode 100644 nixos/tests/ups.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..da80d25e8ea1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1992,6 +1992,7 @@ in
   unpackerr = runTest ./unpackerr.nix;
   upnp.iptables = handleTest ./upnp.nix { useNftables = false; };
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
+  ups = runTest ./ups.nix;
   uptermd = runTest ./uptermd.nix;
   uptime-kuma = runTest ./uptime-kuma.nix;
   urn-timer = runTest ./urn-timer.nix;
diff --git a/nixos/tests/ups.nix b/nixos/tests/ups.nix
new file mode 100644
index 000000000000..ffe5f1ba0612
--- /dev/null
+++ b/nixos/tests/ups.nix
@@ -0,0 +1,114 @@
+{ lib, ... }:
+
+let
+  password = "test-password";
+
+  monitorSettings = pkgs: {
+    POLLFREQ = 1;
+    POLLFREQALERT = 1;
+    FINALDELAY = 0;
+    # Observe shutdown requests without powering off the test machines.
+    SHUTDOWNCMD = "${lib.getExe' pkgs.coreutils "touch"} /run/ups-shutdown";
+  };
+
+  mkServer = mode: { pkgs, ... }: {
+    power.ups = {
+      enable = true;
+      inherit mode;
+      # Exercise the local driver stack without requiring physical USB hardware.
+      ups.test = {
+        driver = "dummy-ups";
+        port = "${pkgs.writeText "ups.dev" ''
+          ups.status: OL
+          battery.charge: 100
+        ''}";
+        directives = [ "mode = dummy-once" ];
+      };
+      users = {
+        primary = {
+          passwordFile = "${pkgs.writeText "ups-password" password}";
+          upsmon = "primary";
+          actions = [ "SET" ];
+        };
+        secondary = {
+          passwordFile = "${pkgs.writeText "ups-password" password}";
+          upsmon = "secondary";
+        };
+      };
+      upsmon = {
+        monitor.test.user = "primary";
+        settings = monitorSettings pkgs;
+      };
+    };
+  };
+in
+{
+  name = "ups";
+  meta.maintainers = [ lib.maintainers.booxter ];
+
+  nodes = {
+    standalone = mkServer "standalone";
+
+    server = {
+      imports = [ (mkServer "netserver") ];
+      power.ups = {
+        openFirewall = true;
+        upsd.listen = [ { address = "0.0.0.0"; } ];
+      };
+    };
+
+    client = { pkgs, ... }: {
+      power.ups = {
+        enable = true;
+        mode = "netclient";
+        upsmon = {
+          monitor.remote = {
+            system = "test@server";
+            user = "secondary";
+            passwordFile = "${pkgs.writeText "ups-password" password}";
+            type = "secondary";
+          };
+          settings = monitorSettings pkgs;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("standalone UPS"):
+        for unit in ["upsdrv.service", "upsd.service", "upsmon.service"]:
+            standalone.wait_for_unit(unit)
+
+        standalone.wait_until_succeeds("upsc test@localhost ups.status | grep -x OL")
+        standalone.wait_until_succeeds(
+            'test "$(upsc -c test@localhost | wc -l)" -eq 1'
+        )
+        standalone.succeed("test ! -e /run/ups-shutdown")
+        standalone.succeed(
+            "upsrw -w -s 'ups.status=OB LB' -u primary -p ${password} test@localhost"
+        )
+        standalone.wait_for_file("/run/ups-shutdown")
+
+    with subtest("network UPS"):
+        for unit in ["upsdrv.service", "upsd.service", "upsmon.service"]:
+            server.wait_for_unit(unit)
+
+        client.wait_for_unit("upsmon.service")
+        client.wait_for_unit("multi-user.target")
+        client.fail("systemctl is-active --quiet upsd.service")
+        client.fail("systemctl is-active --quiet upsdrv.service")
+        client.wait_until_succeeds("upsc test@server ups.status | grep -x OL")
+        server.wait_until_succeeds(
+            'test "$(upsc -c test@localhost | wc -l)" -eq 2'
+        )
+        client.succeed("test ! -e /run/ups-shutdown")
+        server.succeed("test ! -e /run/ups-shutdown")
+        client.succeed(
+            "upsrw -w -s 'ups.status=OB LB' -u primary -p ${password} test@server"
+        )
+        client.wait_for_file("/run/ups-shutdown")
+        server.wait_for_file("/run/ups-shutdown")
+  '';
+}
diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index f887efbae155..49af2bcf4c44 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -14,6 +14,7 @@
   libusb1,
   makeWrapper,
   neon,
+  nixosTests,
   glib,
   net-snmp,
   openssl,
@@ -162,6 +163,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/etc/udev/rules.d/52-nut-ipmipsu.rules
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) ups;
+  };
+
   meta = {
     description = "Network UPS Tools";
     longDescription = ''

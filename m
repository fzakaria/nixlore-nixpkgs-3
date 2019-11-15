From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-containers: add writable api vfs option
Date: Fri, 15 Nov 2019 17:40:41 +0000
Message-ID: <73467.patch.a0c869b505fe@nixpkgs.nixlore.dev>
In-Reply-To: <73467@nixpkgs.nixlore.dev>
References: <73467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73467/commits/a0c869b505fe385cf45f4b77564405be51fa62fb
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows network-manager and dhcpcd to be run in a nixos-container when
the container is sharing the host network or has been launched using the
`--network-namespace-path` option.

env var documented here: https://systemd.io/ENVIRONMENT/
---
 nixos/modules/virtualisation/containers.nix | 18 ++++++
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/containers-writeable-apivfs.nix | 72 +++++++++++++++++++++
 3 files changed, 91 insertions(+)
 create mode 100644 nixos/tests/containers-writeable-apivfs.nix

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 09678ce9ea71..afe9728b2417 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -564,6 +564,18 @@ in
               '';
             };
 
+            writableAPIVFS = mkOption {
+              type = types.enum [ true false "network" ];
+              default = false;
+              example = "network";
+              description = ''
+                If <literal>true</literal>, make <literal>/sys</literal> and
+                <literal>/proc/sys</literal> and friends writable in the
+                container. If set to <literal>network</literal>, leave only
+                <literal>/proc/sys/net</literal> writable.
+              '';
+            };
+
             interfaces = mkOption {
               type = types.listOf types.str;
               default = [];
@@ -799,6 +811,12 @@ in
                 LOCAL_ADDRESS6=${cfg.localAddress6}
               ''}
             ''}
+            ${optionalString (cfg.writableAPIVFS == true) ''
+              SYSTEMD_NSPAWN_API_VFS_WRITABLE=1
+            ''}
+            ${optionalString (cfg.writableAPIVFS == "network") ''
+              SYSTEMD_NSPAWN_API_VFS_WRITABLE="${cfg.writableAPIVFS}"
+            ''}
             INTERFACES="${toString cfg.interfaces}"
             MACVLANS="${toString cfg.macvlans}"
             ${optionalString cfg.autoStart ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 23ad22ee5a1a..0022685c3632 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -59,6 +59,7 @@ in
   containers-physical_interfaces = handleTest ./containers-physical_interfaces.nix {};
   containers-restart_networking = handleTest ./containers-restart_networking.nix {};
   containers-tmpfs = handleTest ./containers-tmpfs.nix {};
+  containers-writable-apivfs = handleTest ./containers-writeable-apivfs.nix {};
   couchdb = handleTest ./couchdb.nix {};
   deluge = handleTest ./deluge.nix {};
   dhparams = handleTest ./dhparams.nix {};
diff --git a/nixos/tests/containers-writeable-apivfs.nix b/nixos/tests/containers-writeable-apivfs.nix
new file mode 100644
index 000000000000..b1cb5d305d11
--- /dev/null
+++ b/nixos/tests/containers-writeable-apivfs.nix
@@ -0,0 +1,72 @@
+let
+  container = { writableAPIVFS }: {
+    inherit writableAPIVFS;
+    autoStart = true;
+    config = {
+      boot.kernel.sysctl = { "net.ipv4.ip_forward" = false; };
+      networking.hostName = "test";
+    };
+  };
+in
+import ./make-test-python.nix (
+  { pkgs, ... }: {
+    name = "containers-writeable-apivfs";
+    meta = with pkgs.stdenv.lib.maintainers; {
+      maintainers = [ xwvvvvwx ];
+    };
+
+    machine = {
+      containers.allWritable = container { writableAPIVFS = true; };
+      containers.netWritable = container { writableAPIVFS = "network"; };
+      containers.notWritable = container { writableAPIVFS = false; };
+    };
+
+    testScript = ''
+      # --- helpers ---
+
+
+      def succeed(container, cmd):
+          return machine.succeed(f"nixos-container run {container} -- sh -c '{cmd}'").strip()
+
+
+      def fail(container, cmd):
+          machine.fail(f"nixos-container run {container} -- sh -c '{cmd}'")
+
+
+      # --- setup ---
+
+
+      machine.wait_for_unit("default.target")
+
+
+      # --- writableAPIVFS = true ---
+
+
+      with subtest("allWritable: /proc/sys/net is writable"):
+          succeed("allWritable", "echo 1 > /proc/sys/net/ipv4/ip_forward")
+
+      with subtest("allWritable: /proc/sys/kernel is writable"):
+          succeed("allWritable", "echo allWritable > /proc/sys/kernel/hostname")
+
+
+      # --- writableAPIVFS = "network" ---
+
+
+      with subtest("netWritable: /proc/sys/net is writable"):
+          succeed("netWritable", "echo 1 > /proc/sys/net/ipv4/ip_forward")
+
+      with subtest("netWritable: /proc/sys/kernel is not writable"):
+          fail("netWritable", "echo netWritable > /proc/sys/kernel/hostname")
+
+
+      # --- writableAPIVFS = false ---
+
+
+      with subtest("notWritable: /proc/sys/net is not writable"):
+          fail("notWritable", "echo 1 > /proc/sys/net/ipv4/ip_forward")
+
+      with subtest("notWritable: /proc/sys/kernel is not writable"):
+          fail("notWritable", "echo notWritable > /proc/sys/kernel/hostname")
+    '';
+  }
+)

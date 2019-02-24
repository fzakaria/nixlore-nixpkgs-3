From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/btpd: add test
Date: Sun, 24 Feb 2019 06:54:20 +0000
Message-ID: <56279.patch.5d1376f8671b@nixpkgs.nixlore.dev>
In-Reply-To: <56279@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279/commits/5d1376f8671bd0e4e0d466c94dcc760d915a7e46
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/btpd.nix      | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 nixos/tests/btpd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 444580bc0bed..c1ddba4cfeeb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -43,6 +43,7 @@ in
   boot = handleTestOn ["x86_64-linux"] ./boot.nix {}; # syslinux is unsupported on aarch64
   boot-stage1 = handleTest ./boot-stage1.nix {};
   borgbackup = handleTest ./borgbackup.nix {};
+  btpd = handleTest ./btpd.nix {};
   buildbot = handleTest ./buildbot.nix {};
   buildkite-agents = handleTest ./buildkite-agents.nix {};
   caddy = handleTest ./caddy.nix {};
diff --git a/nixos/tests/btpd.nix b/nixos/tests/btpd.nix
new file mode 100644
index 000000000000..cd1f748f418d
--- /dev/null
+++ b/nixos/tests/btpd.nix
@@ -0,0 +1,16 @@
+import ./make-test.nix ({ lib, ... }: {
+  name = "btpd";
+
+  meta.maintainers = with lib.maintainers; [ tadeokondrak ];
+
+  machine = { ... }: {
+    services.btpd.enable = true;
+  };
+
+  testScript = ''
+    $machine->start;
+    $machine->waitForUnit("btpd.service");
+    $machine->waitForOpenPort("6681");
+    $machine->succeed("btcli -d /var/lib/btpd stat");
+  '';
+})

From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: add minimal test for dillinger
Date: Sun, 03 Dec 2017 14:07:36 +0000
Message-ID: <32275.patch.4d25b66fce8f@nixpkgs.nixlore.dev>
In-Reply-To: <32275@nixpkgs.nixlore.dev>
References: <32275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32275/commits/4d25b66fce8f7efcde4d8c730ec9459ff8396639
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix         |  1 +
 nixos/tests/dillinger.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/dillinger.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index ac4dd3d78923..6735724c6236 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -236,6 +236,7 @@ in rec {
   tests.containers-hosts = callTest tests/containers-hosts.nix {};
   tests.containers-macvlans = callTest tests/containers-macvlans.nix {};
   tests.couchdb = callTest tests/couchdb.nix {};
+  tests.dillinger = callTest tests/dillinger.nix {};
   tests.docker = hydraJob (import tests/docker.nix { system = "x86_64-linux"; });
   tests.docker-edge = hydraJob (import tests/docker-edge.nix { system = "x86_64-linux"; });
   tests.dovecot = callTest tests/dovecot.nix {};
diff --git a/nixos/tests/dillinger.nix b/nixos/tests/dillinger.nix
new file mode 100644
index 000000000000..4a3128068424
--- /dev/null
+++ b/nixos/tests/dillinger.nix
@@ -0,0 +1,23 @@
+import ./make-test.nix ({ lib, ... }:
+{
+  name = "dillinger";
+
+  meta = with lib.maintainers; {
+    maintainers = [ willibutz ];
+  };
+
+  machine = { config, pkgs, ... }: {
+    services.dillinger = {
+      enable = true;
+      listenAddress = "localhost";
+      port = 2305;
+    };
+  };
+
+  testScript = ''
+    $machine->start;
+    $machine->waitForUnit("dillinger.service");
+    $machine->waitForOpenPort(2305);
+    $machine->succeed("curl -fsS http://127.0.0.1:2305/");
+  '';
+})

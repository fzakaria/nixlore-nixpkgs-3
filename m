From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nextcloud: add tests
Date: Mon, 13 Aug 2018 20:30:48 +0000
Message-ID: <44994.patch.e5e3e98a885a@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994/commits/e5e3e98a885ad21b4acd1d6c913e3cd0915fe9a1
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix         |  1 +
 nixos/tests/nextcloud.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/nextcloud.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index 1d1f8009f27c..aa7fbfc3270f 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -357,6 +357,7 @@ in rec {
   tests.netdata = callTest tests/netdata.nix { };
   tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
   tests.networking.scripted = callSubTests tests/networking.nix { networkd = false; };
+  tests.nextcloud = callTest tests/nextcloud.nix { };
   # TODO: put in networking.nix after the test becomes more complete
   tests.networkingProxy = callTest tests/networking-proxy.nix {};
   tests.nexus = callTest tests/nexus.nix { };
diff --git a/nixos/tests/nextcloud.nix b/nixos/tests/nextcloud.nix
new file mode 100644
index 000000000000..5502087fb9ed
--- /dev/null
+++ b/nixos/tests/nextcloud.nix
@@ -0,0 +1,27 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "nextcloud";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ globin ];
+  };
+
+  nodes = {
+    nextcloud = { config, pkgs, ... }: {
+      #virtualisation.memorySize = 768;
+      services.nextcloud = {
+        enable = true;
+        nginx.enable = true;
+        hostName = "nextcloud";
+        autoconfig.adminpass = "notproduction";
+      };
+
+      networking.firewall.enable = false;
+    };
+  };
+
+  testScript = ''
+    $nextcloud->start();
+    $nextcloud->waitForUnit("nginx");
+    $nextcloud->waitForUnit("phpfpm-nextcloud");
+    $nextcloud->succeed("curl -sSf http://nextcloud/login");
+  '';
+})

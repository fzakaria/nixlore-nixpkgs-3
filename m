From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixosTests.zabbix-proxy: init
Date: Fri, 14 Jun 2019 15:16:16 +0000
Message-ID: <63130.patch.d2670945f28f@nixpkgs.nixlore.dev>
In-Reply-To: <63130@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130/commits/d2670945f28f5e9f74d1dfd4ae253b7a06caf801
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix    |  1 +
 nixos/tests/zabbix-proxy.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/zabbix-proxy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 912e4f552313..7b3930a800ad 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -262,5 +262,6 @@ in
   xrdp = handleTest ./xrdp.nix {};
   xss-lock = handleTest ./xss-lock.nix {};
   yabar = handleTest ./yabar.nix {};
+  zabbix-proxy = handleTest ./zabbix-proxy.nix {};
   zookeeper = handleTest ./zookeeper.nix {};
 }
diff --git a/nixos/tests/zabbix-proxy.nix b/nixos/tests/zabbix-proxy.nix
new file mode 100644
index 000000000000..4a9e3b05a831
--- /dev/null
+++ b/nixos/tests/zabbix-proxy.nix
@@ -0,0 +1,20 @@
+import ./make-test.nix {
+  name = "zabbix-proxy";
+
+  nodes = {
+    proxy =
+      { pkgs, ... }:
+
+      {
+        services.zabbixProxy.enable = true;
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $proxy->waitForUnit("zabbix-proxy.service");
+    $proxy->waitForFile("/run/zabbix/zabbix_proxy.pid");
+    $proxy->waitUntilSucceeds("curl -L localhost:10051 | grep OK");
+  '';
+}

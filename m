From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.aria2: share test with aria2-next
Date: Sun, 02 Aug 2026 12:18:09 +0000
Message-ID: <548401.patch.92c5105d2acb@nixpkgs.nixlore.dev>
In-Reply-To: <548401@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401/commits/92c5105d2acbfbb6675df7f1386793bd36b2733f
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  9 +++++-
 nixos/tests/aria2.nix     | 62 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 67 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..37e810983106 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -293,7 +293,14 @@ in
   apparmor = runTest ./apparmor;
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
-  aria2 = runTest ./aria2.nix;
+  aria2 = runTest {
+    imports = [ ./aria2.nix ];
+    _module.args.package = pkgs.aria2;
+  };
+  aria2-next = runTest {
+    imports = [ ./aria2.nix ];
+    _module.args.package = pkgs.aria2-next;
+  };
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
   asynch = runTest ./asynch.nix;
diff --git a/nixos/tests/aria2.nix b/nixos/tests/aria2.nix
index fbae6598b6c6..05d821935dd6 100644
--- a/nixos/tests/aria2.nix
+++ b/nixos/tests/aria2.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ pkgs, package, ... }:
 let
   rpcSecret = "supersecret";
   rpc-listen-port = 6800;
@@ -8,14 +8,44 @@ let
     method = "aria2.getVersion";
     params = [ "token:${rpcSecret}" ];
   };
+  addUriBody = {
+    jsonrpc = 2.0;
+    id = 2;
+    method = "aria2.addUri";
+    params = [
+      "token:${rpcSecret}"
+      [ "http://localhost/index.html" ]
+      {
+        dir = "/tmp";
+        out = "aria2-test";
+      }
+    ];
+  };
+  globalStatBody = {
+    jsonrpc = 2.0;
+    id = 3;
+    method = "aria2.getGlobalStat";
+    params = [ "token:${rpcSecret}" ];
+  };
+  xmlBody = pkgs.writeText "aria2-get-version.xml" ''
+    <?xml version="1.0"?>
+    <methodCall>
+      <methodName>aria2.getVersion</methodName>
+      <params>
+        <param><value><string>token:${rpcSecret}</string></value></param>
+      </params>
+    </methodCall>
+  '';
+  documentRoot = pkgs.writeTextDir "index.html" "aria2 test payload\n";
 in
 {
-  name = "aria2";
+  name = package.pname;
 
   nodes.machine = {
     environment.etc."aria2Rpc".text = rpcSecret;
     services.aria2 = {
       enable = true;
+      inherit package;
       rpcSecretFile = "/etc/aria2Rpc";
       settings = {
         inherit rpc-listen-port;
@@ -37,6 +67,10 @@ in
         summary-interval = 0;
       };
     };
+    services.nginx = {
+      enable = true;
+      virtualHosts."localhost".root = documentRoot;
+    };
   };
 
   testScript = ''
@@ -45,8 +79,30 @@ in
     curl_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
                 -d \'${builtins.toJSON curlBody}\' http://localhost:${toString rpc-listen-port}/jsonrpc'
     print(machine.wait_until_succeeds(curl_cmd, timeout=10))
+
+    machine.wait_for_unit("nginx.service")
+
+    xml_cmd = 'curl --fail-with-body -X POST -H "Content-Type: text/xml" \
+               --data-binary @${xmlBody} http://localhost:${toString rpc-listen-port}/rpc'
+    print(machine.succeed(xml_cmd))
+
+    add_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
+               -d \'${builtins.toJSON addUriBody}\' http://localhost:${toString rpc-listen-port}/jsonrpc'
+    print(machine.succeed(add_cmd))
+    machine.wait_until_succeeds("cmp ${documentRoot}/index.html /tmp/aria2-test", timeout=30)
+
+    stat_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
+                -d \'${builtins.toJSON globalStatBody}\' http://localhost:${toString rpc-listen-port}/jsonrpc'
+    print(machine.succeed(stat_cmd))
+
+    machine.succeed("systemctl stop aria2.service")
+    machine.wait_until_fails("systemctl is-active aria2.service", timeout=10)
+
     machine.shutdown()
   '';
 
-  meta.maintainers = [ pkgs.lib.maintainers.timhae ];
+  meta.maintainers = with pkgs.lib.maintainers; [
+    timhae
+    ProxyVT
+  ];
 }

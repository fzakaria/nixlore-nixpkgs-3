From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/h2o-etag: init
Date: Sun, 22 Mar 2020 00:37:59 +0000
Message-ID: <83111.patch.e508252a95bb@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111/commits/e508252a95bb087266dc8a08886b4cf5893be77a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/h2o-etag.nix  | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/tests/h2o-etag.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9baba4f3f7c0..f3b447fef767 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -123,6 +123,7 @@ in
   graphite = handleTest ./graphite.nix {};
   graylog = handleTest ./graylog.nix {};
   gvisor = handleTest ./gvisor.nix {};
+  h2o-etag = handleTest ./h2o-etag.nix {};
   hadoop.hdfs = handleTestOn [ "x86_64-linux" ] ./hadoop/hdfs.nix {};
   hadoop.yarn = handleTestOn [ "x86_64-linux" ] ./hadoop/yarn.nix {};
   handbrake = handleTestOn ["x86_64-linux"] ./handbrake.nix {};
diff --git a/nixos/tests/h2o-etag.nix b/nixos/tests/h2o-etag.nix
new file mode 100644
index 000000000000..c5e46d00ef13
--- /dev/null
+++ b/nixos/tests/h2o-etag.nix
@@ -0,0 +1,17 @@
+import ./common/etag {
+  name = "h2o-etag";
+
+  serverConfig = { config, pkgs, ... }: let
+    h2oConfig = pkgs.writeText "h2o.conf" (builtins.toJSON {
+      listen.port = 80;
+      hosts.server.paths."/"."file.dir" = config.test-support.etag.root;
+    });
+  in {
+    systemd.services.h2o = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.h2o}/bin/h2o --conf ${h2oConfig}";
+      };
+    };
+  };
+}

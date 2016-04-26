From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] Include percona and sensu client in hydra builds
Date: Tue, 26 Apr 2016 09:01:25 +0000
Message-ID: <14995.patch.8eb28be483f3@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/8eb28be483f3b68a1a639ee48cac3180a9a7f8c4
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/tests/percona.nix | 38 ++++++++++++++++++++
 nixos/modules/flyingcircus/tests/sensu.nix   |  4 +++
 nixos/release-flyingcircus.nix               |  3 ++
 3 files changed, 45 insertions(+)
 create mode 100644 nixos/modules/flyingcircus/tests/percona.nix

diff --git a/nixos/modules/flyingcircus/tests/percona.nix b/nixos/modules/flyingcircus/tests/percona.nix
new file mode 100644
index 000000000000..d1aaacca50d5
--- /dev/null
+++ b/nixos/modules/flyingcircus/tests/percona.nix
@@ -0,0 +1,38 @@
+# This test has been broken but still signaled "green" earlier on.
+# I have disabled it for now.
+import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
+  name = "sensuserver";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ theuni ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        imports = [ ../manage/default.nix
+                    ../static/default.nix
+                    ../roles/default.nix
+                    ../services/default.nix
+                    ../packages/default.nix
+                    ../platform/default.nix ];
+
+        flyingcircus.roles.mysql.enable = true;
+
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("mysql");
+
+    # $master->sleep(10);
+    # This test was screwed and for some reason passed earlier on.
+    # This is only to ensure we build the packages, for now.
+    # $master->succeed("systemctl status sensu-server.service");
+    # $master->succeed("systemctl status sensu-api.service");
+    # $master->succeed("systemctl status uchiwa.service");
+  '';
+})
diff --git a/nixos/modules/flyingcircus/tests/sensu.nix b/nixos/modules/flyingcircus/tests/sensu.nix
index 49b06af562ff..ddb6bf466bb1 100644
--- a/nixos/modules/flyingcircus/tests/sensu.nix
+++ b/nixos/modules/flyingcircus/tests/sensu.nix
@@ -18,8 +18,12 @@ import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
                     ../platform/default.nix ];
 
         flyingcircus.services.sensu-server.enable = true;
+        flyingcircus.services.sensu-client.enable = true;
+        flyingcircus.services.sensu-client.password = "asdf";
+        flyingcircus.services.sensu-client.server = "localhost";
         flyingcircus.services.sensu-api.enable = true;
         flyingcircus.services.uchiwa.enable = true;
+
       };
   };
 
diff --git a/nixos/release-flyingcircus.nix b/nixos/release-flyingcircus.nix
index 8b5deafdfe3b..3823e4b86976 100644
--- a/nixos/release-flyingcircus.nix
+++ b/nixos/release-flyingcircus.nix
@@ -92,6 +92,9 @@ in rec {
         simple;
 
       flyingcircus = {
+            percona = hydraJob
+              (import modules/flyingcircus/tests/percona.nix {
+                  inherit system; });
             sensuserver = hydraJob
               (import modules/flyingcircus/tests/sensu.nix {
                   inherit system; });

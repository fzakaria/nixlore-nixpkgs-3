From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/59] gocd-agent test: move to module
Date: Wed, 31 Aug 2016 05:13:59 +0000
Message-ID: <18142.patch.56669415659e@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/56669415659eb64c8b3a68813495858869b63098
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gocd-agent/default.nix                    |  4 ++
 .../gocd-agent/test.nix                       | 40 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/gocd-agent.nix                    | 40 -------------------
 4 files changed, 44 insertions(+), 41 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/gocd-agent/test.nix
 delete mode 100644 nixos/tests/gocd-agent.nix

diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index d60b55e83d11..5d19cf4a73f2 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -202,4 +202,8 @@ in {
       };
     };
   };
+
+  meta.tests = {
+    gocd-agent = ./test.nix;
+  };
 }
diff --git a/nixos/modules/services/continuous-integration/gocd-agent/test.nix b/nixos/modules/services/continuous-integration/gocd-agent/test.nix
new file mode 100644
index 000000000000..31d697fff1be
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gocd-agent/test.nix
@@ -0,0 +1,40 @@
+# verifies:
+#   1. GoCD agent starts
+#   2. GoCD agent responds
+#   3. GoCD agent is available on GoCD server using GoCD API
+#     3.1. https://api.go.cd/current/#get-all-agents
+
+let
+  serverUrl = "localhost:8153/go/api/agents";
+  header = "Accept: application/vnd.go.cd.v2+json";
+in
+
+{ pkgs, ...} : {
+  name = "gocd-agent";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ grahamc swarren83 ];
+  };
+
+  nodes = {
+    gocd_agent =
+      { config, pkgs, ... }:
+      {
+        virtualisation.memorySize = 2046;
+        services.gocd-agent = {
+          enable = true;
+        };
+        services.gocd-server = {
+          enable = true;
+        };
+      };
+  };
+
+  testScript = ''
+    startAll;
+    $gocd_agent->waitForUnit("gocd-server");
+    $gocd_agent->waitForOpenPort("8153");
+    $gocd_agent->waitForUnit("gocd-agent");
+    $gocd_agent->waitUntilSucceeds("curl ${serverUrl} -H '${header}' | ${pkgs.jq}/bin/jq -e ._embedded.agents[0].uuid");
+    $gocd_agent->succeed("curl ${serverUrl} -H '${header}' | ${pkgs.jq}/bin/jq -e ._embedded.agents[0].agent_state | grep -q Idle");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index b4e38b19f876..27caecf91e0e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -269,7 +269,6 @@ in rec {
   tests.firewall = callTest tests/firewall.nix {};
   tests.fleet = hydraJob (import tests/fleet.nix { system = "x86_64-linux"; });
   #tests.gitlab = callTest tests/gitlab.nix {};
-  tests.gocd-agent = callTest tests/gocd-agent.nix {};
   tests.gocd-server = callTest tests/gocd-server.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
   tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {};
diff --git a/nixos/tests/gocd-agent.nix b/nixos/tests/gocd-agent.nix
deleted file mode 100644
index 5cadff089950..000000000000
--- a/nixos/tests/gocd-agent.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-# verifies:
-#   1. GoCD agent starts
-#   2. GoCD agent responds
-#   3. GoCD agent is available on GoCD server using GoCD API
-#     3.1. https://api.go.cd/current/#get-all-agents
-
-let
-  serverUrl = "localhost:8153/go/api/agents";
-  header = "Accept: application/vnd.go.cd.v2+json";
-in
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "gocd-agent";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ grahamc swarren83 ];
-  };
-
-  nodes = {
-    gocd_agent =
-      { config, pkgs, ... }:
-      {
-        virtualisation.memorySize = 2046;
-        services.gocd-agent = {
-          enable = true;
-        };
-        services.gocd-server = {
-          enable = true;
-        };
-      };
-  };
-
-  testScript = ''
-    startAll;
-    $gocd_agent->waitForUnit("gocd-server");
-    $gocd_agent->waitForOpenPort("8153");
-    $gocd_agent->waitForUnit("gocd-agent");
-    $gocd_agent->waitUntilSucceeds("curl ${serverUrl} -H '${header}' | ${pkgs.jq}/bin/jq -e ._embedded.agents[0].uuid");
-    $gocd_agent->succeed("curl ${serverUrl} -H '${header}' | ${pkgs.jq}/bin/jq -e ._embedded.agents[0].agent_state | grep -q Idle");
-  '';
-})

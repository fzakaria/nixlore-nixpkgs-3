From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] taskserver: Add initial test
Date: Sat, 09 May 2015 06:16:49 +0000
Message-ID: <7771.patch.4eb044b057e4@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771/commits/4eb044b057e4dd4c8aa6245e2394a256345a5e22
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/taskserver.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 nixos/tests/taskserver.nix

diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
new file mode 100644
index 000000000000..b2e031ae3078
--- /dev/null
+++ b/nixos/tests/taskserver.nix
@@ -0,0 +1,23 @@
+import ./make-test.nix {
+  name = "taskserver";
+
+  nodes = {
+    server = { config, pkgs, ... }: {
+      services.taskserver.enable = true;
+      networking.firewall.allowedTCPPorts = [ config.services.taskserver.server.port ];
+    };
+
+    client = { config, pkgs, ... }: {
+      environment.systemPackages = [ pkgs.taskwarrior ];
+    };
+
+  };
+
+  testScript = ''
+    startAll;
+
+    $server->waitForUnit("taskserver.service");
+    $client->waitForUnit("multi-user.target");
+  '';
+
+}

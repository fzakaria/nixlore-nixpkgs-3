From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/59] rabbitmq test: move to module
Date: Wed, 31 Aug 2016 05:14:40 +0000
Message-ID: <18142.patch.f3574ef4d2ab@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/f3574ef4d2abcae2c10c0cf0f34886d8701fcad9
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/amqp/rabbitmq.nix      |  4 ++++
 .../modules/services/amqp/tests/rabbitmq.nix  | 21 +++++++++++++++++++
 nixos/tests/rabbitmq.nix                      | 21 -------------------
 3 files changed, 25 insertions(+), 21 deletions(-)
 create mode 100644 nixos/modules/services/amqp/tests/rabbitmq.nix
 delete mode 100644 nixos/tests/rabbitmq.nix

diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
index 61545a5acba8..c47987d7359b 100644
--- a/nixos/modules/services/amqp/rabbitmq.nix
+++ b/nixos/modules/services/amqp/rabbitmq.nix
@@ -135,4 +135,8 @@ in {
 
   };
 
+  meta.tests = {
+    rabbitmq = ./tests/rabbitmq.nix;
+  };
+
 }
diff --git a/nixos/modules/services/amqp/tests/rabbitmq.nix b/nixos/modules/services/amqp/tests/rabbitmq.nix
new file mode 100644
index 000000000000..896d227b877e
--- /dev/null
+++ b/nixos/modules/services/amqp/tests/rabbitmq.nix
@@ -0,0 +1,21 @@
+# This test runs rabbitmq and checks if rabbitmq is up and running.
+
+{ pkgs, ... }: {
+  name = "rabbitmq";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ eelco chaoflow offline ];
+  };
+
+  nodes = {
+    one = { config, pkgs, ... }: {
+      services.rabbitmq.enable = true;
+    };
+  };
+
+  testScript = ''
+    startAll;
+
+    $one->waitForUnit("rabbitmq.service");
+    $one->waitUntilSucceeds("su -s ${pkgs.stdenv.shell} rabbitmq -c \"rabbitmqctl status\"");
+  '';
+}
diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
deleted file mode 100644
index 896d227b877e..000000000000
--- a/nixos/tests/rabbitmq.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# This test runs rabbitmq and checks if rabbitmq is up and running.
-
-{ pkgs, ... }: {
-  name = "rabbitmq";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow offline ];
-  };
-
-  nodes = {
-    one = { config, pkgs, ... }: {
-      services.rabbitmq.enable = true;
-    };
-  };
-
-  testScript = ''
-    startAll;
-
-    $one->waitForUnit("rabbitmq.service");
-    $one->waitUntilSucceeds("su -s ${pkgs.stdenv.shell} rabbitmq -c \"rabbitmqctl status\"");
-  '';
-}

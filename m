From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/59] gitlab test: move to module
Date: Wed, 31 Aug 2016 05:14:35 +0000
Message-ID: <18142.patch.008a08e1c170@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/008a08e1c17031a5823eefc05a43136cbe140d36
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix       |  7 +++++-
 nixos/modules/services/misc/tests/gitlab.nix | 24 ++++++++++++++++++++
 nixos/tests/gitlab.nix                       | 24 --------------------
 3 files changed, 30 insertions(+), 25 deletions(-)
 create mode 100644 nixos/modules/services/misc/tests/gitlab.nix
 delete mode 100644 nixos/tests/gitlab.nix

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index f8881233dceb..701936e7c72e 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -565,6 +565,11 @@ in {
 
   };
 
-  meta.doc = ./gitlab.xml;
+  meta = {
+    doc = ./gitlab.xml;
+    tests = {
+      gitlab = ./tests/gitlab.nix;
+    };
+  };
 
 }
diff --git a/nixos/modules/services/misc/tests/gitlab.nix b/nixos/modules/services/misc/tests/gitlab.nix
new file mode 100644
index 000000000000..2033d4f6650d
--- /dev/null
+++ b/nixos/modules/services/misc/tests/gitlab.nix
@@ -0,0 +1,24 @@
+# This test runs gitlab and checks if it works
+
+{ pkgs, ...} : {
+  name = "gitlab";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ domenkozar offline ];
+  };
+
+  nodes = {
+    gitlab = { config, pkgs, ... }: {
+      virtualisation.memorySize = 768;
+      services.gitlab.enable = true;
+      services.gitlab.databasePassword = "gitlab";
+      systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";
+    };
+  };
+
+  testScript = ''
+    $gitlab->start();
+    $gitlab->waitForUnit("gitlab.service");
+    $gitlab->waitForUnit("gitlab-sidekiq.service");
+    $gitlab->waitUntilSucceeds("curl http://localhost:8080/users/sign_in");
+  '';
+}
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
deleted file mode 100644
index 2033d4f6650d..000000000000
--- a/nixos/tests/gitlab.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This test runs gitlab and checks if it works
-
-{ pkgs, ...} : {
-  name = "gitlab";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ domenkozar offline ];
-  };
-
-  nodes = {
-    gitlab = { config, pkgs, ... }: {
-      virtualisation.memorySize = 768;
-      services.gitlab.enable = true;
-      services.gitlab.databasePassword = "gitlab";
-      systemd.services.gitlab.serviceConfig.TimeoutStartSec = "10min";
-    };
-  };
-
-  testScript = ''
-    $gitlab->start();
-    $gitlab->waitForUnit("gitlab.service");
-    $gitlab->waitForUnit("gitlab-sidekiq.service");
-    $gitlab->waitUntilSucceeds("curl http://localhost:8080/users/sign_in");
-  '';
-}

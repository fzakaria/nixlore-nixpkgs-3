From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/59] jenkins test: move to module
Date: Wed, 31 Aug 2016 05:14:05 +0000
Message-ID: <18142.patch.287eea10f12f@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/287eea10f12f72b56de04f2490bb53eab90d5ed7
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jenkins/default.nix                       |  4 ++
 .../continuous-integration/jenkins/test.nix   | 47 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/jenkins.nix                       | 47 -------------------
 4 files changed, 51 insertions(+), 48 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/jenkins/test.nix
 delete mode 100644 nixos/tests/jenkins.nix

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 4edbbf59a42c..b4da782f29c3 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -171,4 +171,8 @@ in {
       };
     };
   };
+
+  meta.tests = {
+    jenkins = ./test.nix;
+  };
 }
diff --git a/nixos/modules/services/continuous-integration/jenkins/test.nix b/nixos/modules/services/continuous-integration/jenkins/test.nix
new file mode 100644
index 000000000000..ef2d91390083
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/jenkins/test.nix
@@ -0,0 +1,47 @@
+# verifies:
+#   1. jenkins service starts on master node
+#   2. jenkins user can be extended on both master and slave
+#   3. jenkins service not started on slave node
+
+{ pkgs, ...} : {
+  name = "jenkins";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ bjornfor coconnor domenkozar eelco chaoflow ];
+  };
+
+  nodes = {
+
+    master =
+      { config, pkgs, ... }:
+      { services.jenkins.enable = true;
+
+        # should have no effect
+        services.jenkinsSlave.enable = true;
+
+        users.extraUsers.jenkins.extraGroups = [ "users" ];
+
+        systemd.services.jenkins.serviceConfig.TimeoutStartSec = "6min";
+      };
+
+    slave =
+      { config, pkgs, ... }:
+      { services.jenkinsSlave.enable = true;
+
+        users.extraUsers.jenkins.extraGroups = [ "users" ];
+      };
+
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("jenkins");
+    print $master->execute("sudo -u jenkins groups");
+    $master->mustSucceed("sudo -u jenkins groups | grep jenkins | grep users");
+
+    print $slave->execute("sudo -u jenkins groups");
+    $slave->mustSucceed("sudo -u jenkins groups | grep jenkins | grep users");
+
+    $slave->mustFail("systemctl is-enabled jenkins.service");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 50ffb3b64c4b..8f7d3b8bd55c 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -272,7 +272,6 @@ in rec {
   tests.hibernate = callTest tests/hibernate.nix {};
   tests.installer = callSubTests tests/installer.nix {};
   tests.ipv6 = callTest tests/ipv6.nix {};
-  tests.jenkins = callTest tests/jenkins.nix {};
   tests.kde4 = callTest tests/kde4.nix {};
   tests.kde5 = callTest tests/kde5.nix {};
   tests.keymap = callSubTests tests/keymap.nix {};
diff --git a/nixos/tests/jenkins.nix b/nixos/tests/jenkins.nix
deleted file mode 100644
index a9833058f378..000000000000
--- a/nixos/tests/jenkins.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# verifies:
-#   1. jenkins service starts on master node
-#   2. jenkins user can be extended on both master and slave
-#   3. jenkins service not started on slave node
-
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "jenkins";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ bjornfor coconnor domenkozar eelco chaoflow ];
-  };
-
-  nodes = {
-
-    master =
-      { config, pkgs, ... }:
-      { services.jenkins.enable = true;
-
-        # should have no effect
-        services.jenkinsSlave.enable = true;
-
-        users.extraUsers.jenkins.extraGroups = [ "users" ];
-
-        systemd.services.jenkins.serviceConfig.TimeoutStartSec = "6min";
-      };
-
-    slave =
-      { config, pkgs, ... }:
-      { services.jenkinsSlave.enable = true;
-
-        users.extraUsers.jenkins.extraGroups = [ "users" ];
-      };
-
-  };
-
-  testScript = ''
-    startAll;
-
-    $master->waitForUnit("jenkins");
-    print $master->execute("sudo -u jenkins groups");
-    $master->mustSucceed("sudo -u jenkins groups | grep jenkins | grep users");
-
-    print $slave->execute("sudo -u jenkins groups");
-    $slave->mustSucceed("sudo -u jenkins groups | grep jenkins | grep users");
-
-    $slave->mustFail("systemctl is-enabled jenkins.service");
-  '';
-})
\ No newline at end of file

From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/59] emacs-daemon test: move to module
Date: Wed, 31 Aug 2016 05:14:34 +0000
Message-ID: <18142.patch.1c5e32b43a8b@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/1c5e32b43a8b396f5f7f754d87afbb5fb949ba60
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/emacs.nix      |  7 ++-
 .../services/editors/tests/emacs-daemon.nix   | 45 +++++++++++++++++++
 nixos/tests/emacs-daemon.nix                  | 45 -------------------
 3 files changed, 51 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/services/editors/tests/emacs-daemon.nix
 delete mode 100644 nixos/tests/emacs-daemon.nix

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 08fa6de6374c..5ab5b040b592 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -88,5 +88,10 @@ in {
       } else {});
   };
 
-  meta.doc = ./emacs.xml;
+  meta = {
+    doc = ./emacs.xml;
+    tests = {
+      emacs-daemon = ./tests/emacs-daemon.nix;
+    };
+  };
 }
diff --git a/nixos/modules/services/editors/tests/emacs-daemon.nix b/nixos/modules/services/editors/tests/emacs-daemon.nix
new file mode 100644
index 000000000000..a996b63a68fe
--- /dev/null
+++ b/nixos/modules/services/editors/tests/emacs-daemon.nix
@@ -0,0 +1,45 @@
+{ pkgs, ...} : {
+  name = "emacs-daemon";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ DamienCassou ];
+  };
+
+  enableOCR = true;
+
+  machine =
+    { config, pkgs, ... }:
+
+    { imports = [ <nixpkgs/nixos/tests/common/x11.nix> ];
+      services.emacs = {
+        enable = true;
+        defaultEditor = true;
+      };
+
+      # Important to get the systemd service running for root
+      environment.variables.XDG_RUNTIME_DIR = "/run/user/0";
+
+      environment.variables.TEST_SYSTEM_VARIABLE = "system variable";
+    };
+
+  testScript =
+    ''
+      $machine->waitForUnit("multi-user.target");
+
+      # checks that the EDITOR environment variable is set
+      $machine->succeed("test \$(basename \"\$EDITOR\") = emacseditor");
+
+      # waits for the emacs service to be ready
+      $machine->waitUntilSucceeds("systemctl --user status emacs.service | grep 'Active: active'");
+
+      # connects to the daemon
+      $machine->succeed("emacsclient --create-frame \$EDITOR &");
+
+      # checks that Emacs shows the edited filename
+      $machine->waitForText("emacseditor");
+
+      # makes sure environment variables are accessible from Emacs
+      $machine->succeed("emacsclient --eval '(getenv \"TEST_SYSTEM_VARIABLE\")'") =~ /system variable/ or die;
+
+      $machine->screenshot("emacsclient");
+    '';
+}
diff --git a/nixos/tests/emacs-daemon.nix b/nixos/tests/emacs-daemon.nix
deleted file mode 100644
index 907eea65d48a..000000000000
--- a/nixos/tests/emacs-daemon.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ pkgs, ...} : {
-  name = "emacs-daemon";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ DamienCassou ];
-  };
-
-  enableOCR = true;
-
-  machine =
-    { config, pkgs, ... }:
-
-    { imports = [ ./common/x11.nix ];
-      services.emacs = {
-        enable = true;
-        defaultEditor = true;
-      };
-
-      # Important to get the systemd service running for root
-      environment.variables.XDG_RUNTIME_DIR = "/run/user/0";
-
-      environment.variables.TEST_SYSTEM_VARIABLE = "system variable";
-    };
-
-  testScript =
-    ''
-      $machine->waitForUnit("multi-user.target");
-
-      # checks that the EDITOR environment variable is set
-      $machine->succeed("test \$(basename \"\$EDITOR\") = emacseditor");
-
-      # waits for the emacs service to be ready
-      $machine->waitUntilSucceeds("systemctl --user status emacs.service | grep 'Active: active'");
-
-      # connects to the daemon
-      $machine->succeed("emacsclient --create-frame \$EDITOR &");
-
-      # checks that Emacs shows the edited filename
-      $machine->waitForText("emacseditor");
-
-      # makes sure environment variables are accessible from Emacs
-      $machine->succeed("emacsclient --eval '(getenv \"TEST_SYSTEM_VARIABLE\")'") =~ /system variable/ or die;
-
-      $machine->screenshot("emacsclient");
-    '';
-}

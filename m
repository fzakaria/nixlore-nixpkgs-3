From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/59] mathics test: move to module
Date: Wed, 31 Aug 2016 05:14:08 +0000
Message-ID: <18142.patch.dd8929db97e5@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/dd8929db97e561d4c4afbf8205f8ffca2315a478
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mathics.nix       |  4 ++++
 nixos/modules/services/misc/tests/mathics.nix | 20 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/mathics.nix                       | 20 -------------------
 4 files changed, 24 insertions(+), 21 deletions(-)
 create mode 100644 nixos/modules/services/misc/tests/mathics.nix
 delete mode 100644 nixos/tests/mathics.nix

diff --git a/nixos/modules/services/misc/mathics.nix b/nixos/modules/services/misc/mathics.nix
index 50715858881a..e90bc2fa058f 100644
--- a/nixos/modules/services/misc/mathics.nix
+++ b/nixos/modules/services/misc/mathics.nix
@@ -51,4 +51,8 @@ in {
       };
     };
   };
+
+  meta.tests = {
+    mathics = ./tests/mathics.nix;
+  };
 }
diff --git a/nixos/modules/services/misc/tests/mathics.nix b/nixos/modules/services/misc/tests/mathics.nix
new file mode 100644
index 000000000000..477a19d142f0
--- /dev/null
+++ b/nixos/modules/services/misc/tests/mathics.nix
@@ -0,0 +1,20 @@
+{ pkgs, ... }: {
+  name = "mathics";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ benley ];
+  };
+
+  nodes = {
+    machine = { config, pkgs, ... }: {
+      services.mathics.enable = true;
+      services.mathics.port = 8888;
+    };
+  };
+
+  testScript = ''
+    startAll;
+    $machine->waitForUnit("mathics.service");
+    $machine->waitForOpenPort(8888);
+    $machine->succeed("curl http://localhost:8888/");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 643395b42203..ed9565bd99d5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -279,7 +279,6 @@ in rec {
   #tests.lightdm = callTest tests/lightdm.nix {};
   tests.login = callTest tests/login.nix {};
   #tests.logstash = callTest tests/logstash.nix {};
-  tests.mathics = callTest tests/mathics.nix {};
   tests.misc = callTest tests/misc.nix {};
   tests.mongodb = callTest tests/mongodb.nix {};
   tests.mumble = callTest tests/mumble.nix {};
diff --git a/nixos/tests/mathics.nix b/nixos/tests/mathics.nix
deleted file mode 100644
index 310b751b4d84..000000000000
--- a/nixos/tests/mathics.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-import ./make-test.nix ({ pkgs, ... }: {
-  name = "mathics";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ benley ];
-  };
-
-  nodes = {
-    machine = { config, pkgs, ... }: {
-      services.mathics.enable = true;
-      services.mathics.port = 8888;
-    };
-  };
-
-  testScript = ''
-    startAll;
-    $machine->waitForUnit("mathics.service");
-    $machine->waitForOpenPort(8888);
-    $machine->succeed("curl http://localhost:8888/");
-  '';
-})

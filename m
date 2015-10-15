From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rename test to postgresql, avoiding special naming.
Date: Thu, 15 Oct 2015 14:53:25 +0000
Message-ID: <10401.patch.34c5c8842fe6@nixpkgs.nixlore.dev>
In-Reply-To: <10401@nixpkgs.nixlore.dev>
References: <10401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10401/commits/34c5c8842fe652b335dcdf2a718641080cdcdca1
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix               |  2 +-
 nixos/tests/postgresql-init.nix | 25 -------------------------
 nixos/tests/postgresql.nix      | 25 +++++++++++++++++++++++++
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 nixos/tests/postgresql-init.nix
 create mode 100644 nixos/tests/postgresql.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index 15f2b2c5f18a..ee4a428734cf 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -280,7 +280,7 @@ in rec {
   tests.openssh = callTest tests/openssh.nix {};
   tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
   tests.peerflix = callTest tests/peerflix.nix {};
-  tests.postgresql.init = callTest tests/postgresql-init.nix {};
+  tests.postgresql = callTest tests/postgresql.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
   tests.quake3 = callTest tests/quake3.nix {};
diff --git a/nixos/tests/postgresql-init.nix b/nixos/tests/postgresql-init.nix
deleted file mode 100644
index 18edd2aed5ec..000000000000
--- a/nixos/tests/postgresql-init.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "postgresql";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ zagy ];
-  };
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.postgresql.enable = true;
-        services.postgresql.initialScript = "/etc/nixos/postgresql-init.sql";
-      };
-  };
-
-  testScript = ''
-    startAll;
-
-    $master->execute("echo 'create role postgres with superuser login createdb;' > /etc/nixos/postgresql-init.sql");
-    $master->waitForUnit("postgresql");
-    $master->sleep(10); # Hopefully this is long enough!!
-    $master->succeed("echo 'select 1' | sudo -u postgres psql");
-  '';
-})
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
new file mode 100644
index 000000000000..18edd2aed5ec
--- /dev/null
+++ b/nixos/tests/postgresql.nix
@@ -0,0 +1,25 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "postgresql";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ zagy ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.postgresql.enable = true;
+        services.postgresql.initialScript = "/etc/nixos/postgresql-init.sql";
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->execute("echo 'create role postgres with superuser login createdb;' > /etc/nixos/postgresql-init.sql");
+    $master->waitForUnit("postgresql");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("echo 'select 1' | sudo -u postgres psql");
+  '';
+})

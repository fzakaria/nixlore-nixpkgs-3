From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: Add test
Date: Tue, 03 Oct 2017 14:48:49 +0000
Message-ID: <30060.patch.c4a7dbfd0237@nixpkgs.nixlore.dev>
In-Reply-To: <30060@nixpkgs.nixlore.dev>
References: <30060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30060/commits/c4a7dbfd0237ed4f7ba72dbda4681013942b7872
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix       |  1 +
 nixos/tests/mariadb.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/mariadb.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index ee706ff986d4..5bbbd13e3977 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -277,6 +277,7 @@ in rec {
   #tests.lightdm = callTest tests/lightdm.nix {};
   tests.login = callTest tests/login.nix {};
   #tests.logstash = callTest tests/logstash.nix {};
+  tests.mariadb = callTest tests/mariadb.nix {};
   tests.mathics = callTest tests/mathics.nix {};
   tests.mesos = callTest tests/mesos.nix {};
   tests.misc = callTest tests/misc.nix {};
diff --git a/nixos/tests/mariadb.nix b/nixos/tests/mariadb.nix
new file mode 100644
index 000000000000..f055960f7cb1
--- /dev/null
+++ b/nixos/tests/mariadb.nix
@@ -0,0 +1,25 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "mariadb";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ nequissimus ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        services.mysql.package = pkgs.mariadb;
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("mysql");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+  '';
+})

From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postgresql: fix initialScript option
Date: Thu, 15 Oct 2015 14:53:23 +0000
Message-ID: <10401.patch.5c0eb55140dc@nixpkgs.nixlore.dev>
In-Reply-To: <10401@nixpkgs.nixlore.dev>
References: <10401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10401/commits/5c0eb55140dc94770e98d454c5485a2bdea05396
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initialScript was never executed.
---
 nixos/tests/postgresql-init.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/tests/postgresql-init.nix

diff --git a/nixos/tests/postgresql-init.nix b/nixos/tests/postgresql-init.nix
new file mode 100644
index 000000000000..18edd2aed5ec
--- /dev/null
+++ b/nixos/tests/postgresql-init.nix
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

From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: fix initialScript option
Date: Tue, 17 Nov 2015 08:20:08 +0000
Message-ID: <11083.patch.607684a68708@nixpkgs.nixlore.dev>
In-Reply-To: <11083@nixpkgs.nixlore.dev>
References: <11083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11083/commits/607684a687088adfd13547c0d80c9fe3a1df05cf
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix        |  1 +
 nixos/release.nix          |  1 +
 nixos/tests/postgresql.nix | 25 +++++++++++++++++++++++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/postgresql.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 14a7de594aa2..e024910913ad 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -313,6 +313,7 @@
   wscott = "Wayne Scott <wsc9tt@gmail.com>";
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   yarr = "Dmitry V. <savraz@gmail.com>";
+  zagy = "Christian Zagrodnick <cz@flyingcircus.io>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
   zimbatm = "zimbatm <zimbatm@zimbatm.com>";
diff --git a/nixos/release.nix b/nixos/release.nix
index 1a1ed4bca410..ee4a428734cf 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -280,6 +280,7 @@ in rec {
   tests.openssh = callTest tests/openssh.nix {};
   tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
   tests.peerflix = callTest tests/peerflix.nix {};
+  tests.postgresql = callTest tests/postgresql.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
   tests.quake3 = callTest tests/quake3.nix {};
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

From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pg_journal: init at 0.2.0
Date: Thu, 02 Aug 2018 19:34:44 +0000
Message-ID: <44379.patch.305398534d23@nixpkgs.nixlore.dev>
In-Reply-To: <44379@nixpkgs.nixlore.dev>
References: <44379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44379/commits/305398534d231545e56cb2a5e9e8e5de7afbdf79
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For logging PostgreSQL messages to the systemd journal
---
 nixos/tests/postgresql.nix                    | 13 +++++-
 .../sql/postgresql/pg_journal/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/sql/postgresql/pg_journal/default.nix

diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index f1f09277f342..4d55f83fa778 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -22,11 +22,18 @@ let
       maintainers = [ zagy ];
     };
 
-    machine = {...}:
+    machine = { pkgs, ... }:
       {
         services.postgresql.package=postgresql-package;
         services.postgresql.enable = true;
 
+        services.postgresql.extraPlugins = [ pkgs.pg_journal ];
+        services.postgresql.extraConfig = ''
+          shared_preload_libraries = 'pg_journal'
+          log_statement = all
+        '';
+        environment.systemPackages = [ pkgs.jq ];
+
         services.postgresqlBackup.enable = true;
         services.postgresqlBackup.databases = [ "postgres" ];
       };
@@ -50,6 +57,10 @@ let
       $machine->fail(check_count("SELECT * FROM sth;", 4));
       $machine->succeed(check_count("SELECT xpath(\'/test/text()\', doc) FROM xmltest;", 1));
 
+      # Check that pg_journal plugin is outputting structured logs to the journal
+      $machine->succeed('journalctl -u postgresql -r -o json | \
+        \jq \'select(.PGDATABASE == "postgres") | .MESSAGE | test(".*SELECT \\\\* FROM sth")\' | grep true');
+
       # Check backup service
       $machine->succeed("systemctl start postgresqlBackup-postgres.service");
       $machine->succeed("zcat /var/backup/postgresql/postgres.sql.gz | grep '<test>ok</test>'");
diff --git a/pkgs/servers/sql/postgresql/pg_journal/default.nix b/pkgs/servers/sql/postgresql/pg_journal/default.nix
new file mode 100644
index 000000000000..3a5637e468d7
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/pg_journal/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, fetchpatch, pkgconfig, postgresql, systemd, openssl }:
+
+# # To enable on NixOS:
+# config.services.postgresql = {
+#   extraPlugins = [ pkgs.pg_journal ];
+#   extraConfig = "shared_preload_libraries = 'pg_journal'";
+# }
+
+stdenv.mkDerivation rec {
+  name = "pg_journal-${version}";
+  version = "0.2.0";
+
+  buildInputs = [ postgresql pkgconfig systemd.dev openssl.dev ];
+
+  src = fetchFromGitHub {
+    owner  = "intgr";
+    repo   = "pg_journal";
+    rev    = "e3847a1ff34c0aa8e7d16646bf921f69433b39ae";
+    sha256 = "0kgqw75hnm7dx9haiv26gwa8h73c39276pqkmnryn3fg469hl8wb";
+  };
+
+  patches = [
+    # See: https://github.com/intgr/pg_journal/issues/1
+    (fetchpatch {
+      url = https://github.com/gosuai/pg_journal/commit/a8e534ee1089c35bc073113358166ce2fd9e2c99.patch;
+      sha256 = "1bgc1jzhkvwc86gvf5s8qfzlr9xiqdrdbi9zgppd1zb0i4ndmqcp";
+    })
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp pg_journal.so $out/lib
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Log PostgreSQL messages to systemd journal";
+    homepage    = https://github.com/intgr/pg_journal;
+    maintainers = with maintainers; [ basvandijk ];
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77dc96884b86..2dde17baf765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2974,6 +2974,8 @@ with pkgs;
 
   pg_cron = callPackage ../servers/sql/postgresql/pg_cron {};
 
+  pg_journal = callPackage ../servers/sql/postgresql/pg_journal {};
+
   pgtap = callPackage ../servers/sql/postgresql/pgtap {};
 
   pg_topn = callPackage ../servers/sql/postgresql/topn {};

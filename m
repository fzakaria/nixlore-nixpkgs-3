From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/61] postgresqlPackages.pg_journal: init at 0.2.0
Date: Tue, 10 Apr 2018 18:23:53 +0000
Message-ID: <38698.patch.b671e687b58b@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/b671e687b58bbebe5d2a04bcdd883890711ce82c
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../servers/sql/postgresql/ext/pg_journal.nix | 41 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_journal.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_journal.nix b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
new file mode 100644
index 000000000000..3a5637e468d7
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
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
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index b14342396b0e..005bde3e2940 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -33,6 +33,8 @@ let
 
       pg_jobmon = callPackage ./ext/pg_jobmon.nix {};
 
+      pg_journal = callPackage ./ext/pg_journal.nix {};
+
       pg_partman = callPackage ./ext/pg_partman.nix {};
 
       pg_repack = callPackage ./ext/pg_repack.nix {};

From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] postgresqlPackages: init citus 7.5.0
Date: Tue, 10 Apr 2018 18:24:10 +0000
Message-ID: <38698.patch.4119c9fde040@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/4119c9fde040aa0a938974950ad65318bfa4bf16
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/ext/citus.nix | 33 +++++++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix  |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/citus.nix

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
new file mode 100644
index 000000000000..f963ea63e316
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, postgresql, curl }:
+
+stdenv.mkDerivation rec {
+  name = "citus-${version}";
+  version = "7.5.0";
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "citus";
+    rev    = "refs/tags/v${version}";
+    sha256 = "1ipzla0whfr4zfzz4csjrzw1w9chlpgxxjlxblbsb9v9y9wd7i72";
+  };
+
+  buildInputs = [ postgresql curl ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  patchPhase = ''
+    substituteInPlace ./Makefile \
+      --replace '$(DESTDIR)$(includedir_server)' "$out/include/server"
+  '';
+
+  passthru = {
+    versionCheck = postgresql.compareVersion "9.6" >= 0 && postgresql.compareVersion "11" < 0;
+  };
+
+  meta = with stdenv.lib; {
+    description = "Transparent, distributed sharding and replication for PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index eea938accc2b..ccd48f751683 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -57,6 +57,8 @@ let
 
         # PostgreSQL extensions follow from here.
 
+        citus = callPackage ./ext/citus.nix {};
+
         cstore_fdw = callPackage ./ext/cstore_fdw.nix {};
 
         pg_cron = callPackage ./ext/pg_cron.nix {};

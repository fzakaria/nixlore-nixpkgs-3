From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/61] postgresqlPackages.pg_partman: init at 3.1.2
Date: Tue, 10 Apr 2018 18:23:43 +0000
Message-ID: <38698.patch.f9c2f8da3d33@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/f9c2f8da3d331c63509ad19ffe9ed6db036bc652
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../servers/sql/postgresql/ext/pg_partman.nix | 36 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_partman.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
new file mode 100644
index 000000000000..e1fc1db403d7
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "pg_partman-${version}";
+  version = "3.1.2";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "keithf4";
+    repo   = "pg_partman";
+    rev    = "refs/tags/v${version}";
+    sha256 = "170kv6a7dwfkgpnjafbg3wk0j6zgcp0h79q7a31drhxw0hfab4y5";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/extension}
+
+    cp -v src/*.so      $out/lib
+    cp -v updates/*.sql $out/share/extension
+    cp -v sql/*.sql     $out/share/extension
+    cp -v *.control     $out/share/extension
+  '';
+
+  passthru = {
+    versionCheck = builtins.compareVersions postgresql.version "9.4" >= 0;
+  };
+
+  meta = with stdenv.lib; {
+    description = "Partition management extension for PostgreSQL";
+    homepage    = https://github.com/keithf4/pg_partman;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 0c65d38dc47c..44a9cf005d40 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -44,6 +44,8 @@ let
 
       pg_jobmon = callPackage ./ext/pg_jobmon.nix {};
 
+      pg_partman = callPackage ./ext/pg_partman.nix {};
+
       pg_repack = callPackage ./ext/pg_repack.nix {};
 
       pgroonga = callPackage ./ext/pgroonga.nix {};

From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/61] postgresqlPackages.pg_jobmon: init at 1.3.3
Date: Tue, 10 Apr 2018 18:23:42 +0000
Message-ID: <38698.patch.ebcffbcb5284@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/ebcffbcb52843a8ce8052259e57c737969fa9a13
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/ext/pg_jobmon.nix | 31 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_jobmon.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix b/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix
new file mode 100644
index 000000000000..9f60cf3ff5b3
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "pg_jobmon-${version}";
+  version = "1.3.3";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "omniti-labs";
+    repo   = "pg_jobmon";
+    rev    = "refs/tags/v${version}";
+    sha256 = "09izh6j1rpkllmy2kjhd9pwzld6lryp7825129k5jbbvnavxv6g8";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/extension
+
+    cp -v updates/*.sql $out/share/extension
+    cp -v sql/*.sql     $out/share/extension
+    cp -v *.control     $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Log and monitor PostgreSQL jobs";
+    homepage    = https://github.com/omniti-labs/pg_jobmon;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 08774e5c918d..0c65d38dc47c 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -42,6 +42,8 @@ let
 
       pgjwt = callPackage ./ext/pgjwt.nix {};
 
+      pg_jobmon = callPackage ./ext/pg_jobmon.nix {};
+
       pg_repack = callPackage ./ext/pg_repack.nix {};
 
       pgroonga = callPackage ./ext/pgroonga.nix {};

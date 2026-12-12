From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] postgresqlPackages.postgis: test upgrades from the bundled extensions
Date: Sat, 12 Dec 2026 01:50:10 +0000
Message-ID: <601126.patch.a090d8c6a639@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/a090d8c6a639237e7663660e561fb0be9872bbee
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015010.ZpPjLXeGlUd924_6D56bSldIaX_8fmDx-lLoyqWpb9c@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/servers/sql/postgresql/ext/postgis.nix | 61 +++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index fbd2ffb69d84..239dc5405dff 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -15,6 +15,7 @@
   libxml2,
   libxslt,
   llvm,
+  pcre2,
   perl,
   pkg-config,
   postgresql,
@@ -165,6 +166,66 @@ postgresqlBuildExtension (finalAttrs: {
     };
   };
 
+  passthru.tests.upgrade =
+    let
+      # Start with the actual bundled extensions, including their old library paths.
+      bundled = finalAttrs.finalPackage.overrideAttrs (
+        final: prev: {
+          version = "3.6.4";
+          src = fetchFromGitHub {
+            owner = "postgis";
+            repo = "postgis";
+            tag = final.version;
+            hash = "sha256-ZRBrZ23s0w3noFU6L3Ke9G/Z8d7xGGg3qo/2GPDpbK4=";
+          };
+          buildInputs = lib.remove gmp prev.buildInputs ++ [ pcre2.dev ];
+        }
+      );
+      oldServer = postgresql.withPackages (_: [ bundled ]);
+      withTiger = lib.versionAtLeast postgresql.version "16";
+    in
+    postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      name = "postgis-test-upgrade";
+      withPackages = [ "address_standardizer" ] ++ lib.optional withTiger "postgis_tiger_geocoder";
+      postgresqlStartCommands = "${oldServer}/bin/pg_ctl start";
+      postgresqlTestSetupPost = ''
+        psql -v ON_ERROR_STOP=1 <<'SQL'
+          CREATE EXTENSION postgis VERSION '${bundled.version}';
+          CREATE EXTENSION address_standardizer VERSION '${bundled.version}';
+          CREATE EXTENSION address_standardizer_data_us VERSION '${bundled.version}';
+          ${lib.optionalString withTiger "CREATE EXTENSION postgis_tiger_geocoder VERSION '${bundled.version}' CASCADE;"}
+          INSERT INTO us_lex (seq, word, stdword, token, is_custom) VALUES (1, 'NIXRD', 'ROAD', 2, true);
+        SQL
+        pg_ctl stop
+        pg_ctl start
+      '';
+      sql = ''
+        ALTER EXTENSION postgis UPDATE;
+        ALTER EXTENSION address_standardizer UPDATE;
+        ALTER EXTENSION address_standardizer_data_us UPDATE;
+        DO $$ BEGIN
+          ASSERT (standardize_address(
+            'us_lex', 'us_gaz', 'us_rules', '1 Devonshire Nixrd, Boston, MA 02109'
+          )).suftype = 'ROAD';
+        END $$;
+      ''
+      + lib.optionalString withTiger ''
+        ALTER EXTENSION postgis_tiger_geocoder UPDATE;
+        SET search_path = public, tiger;
+        DO $$ BEGIN
+          ASSERT (normalize_address('1 Devonshire Place, Boston, MA 02109')).zip = '02109';
+        END $$;
+      '';
+      asserts = [
+        {
+          query = "SELECT count(*) FROM pg_available_extensions WHERE installed_version <> default_version";
+          expected = "0";
+          description = "All installed extensions are up to date";
+        }
+      ];
+    };
+
   meta = {
     description = "Geographic Objects for PostgreSQL";
     homepage = "https://postgis.net/";

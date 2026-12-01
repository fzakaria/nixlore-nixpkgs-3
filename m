From: "Simon Andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harlequin: add snowflake adapter
Date: Tue, 01 Dec 2026 17:20:45 +0000
Message-ID: <596192.patch.ab1681190e9f@nixpkgs.nixlore.dev>
In-Reply-To: <596192@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192/commits/ab1681190e9fe4aa7c75a275bef903529cb50819
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/harlequin/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 9ed5fd658c3e..12ab81b65038 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -10,6 +10,7 @@
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
   withOdbcAdapter ? true,
+  withSnowflakeAdapter ? true,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "harlequin";
@@ -61,7 +62,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
     ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ]
-    ++ lib.optionals withOdbcAdapter [ harlequin-odbc ];
+    ++ lib.optionals withOdbcAdapter [ harlequin-odbc ]
+    ++ lib.optionals withSnowflakeAdapter [ harlequin-snowflake ];
 
   pythonImportsCheck = [
     "harlequin"
@@ -120,6 +122,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # declare at least one.
     "test_spec_covers_every_installed_adapter"
   ]
+  ++ lib.optionals withSnowflakeAdapter [
+    # snowflake-connector-python warns on stderr that pyarrow is newer than it
+    # supports, and this test parses the first lines of stderr.
+    "test_config_schema_writes_a_document_and_reads_no_file"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Test seems to be failing because of concurrency issues
     "test_a_second_client_waits_its_turn"

From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] postgresqlPackages.postgis: explain the upgrade test baseline and custom address entry
Date: Sat, 12 Dec 2026 01:50:12 +0000
Message-ID: <601126.patch.645db70b9195@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/645db70b9195703c85c96e0869a5b5b314d600e5
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/servers/sql/postgresql/ext/postgis.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 239dc5405dff..1526f16a6fa0 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -36,6 +36,9 @@ let
 in
 postgresqlBuildExtension (finalAttrs: {
   pname = "postgis";
+  # Keep the starting version in passthru.tests.upgrade pinned to 3.6.4.
+  # It tests migration from bundled extensions to the current standalone packages.
+  # Revisit the test when we drop support for upgrades from PostGIS 3.6.
   version = "3.7.0";
 
   outputs = [
@@ -189,6 +192,8 @@ postgresqlBuildExtension (finalAttrs: {
       name = "postgis-test-upgrade";
       withPackages = [ "address_standardizer" ] ++ lib.optional withTiger "postgis_tiger_geocoder";
       postgresqlStartCommands = "${oldServer}/bin/pg_ctl start";
+      # Use a made-up abbreviation (NIXRD) so the assertion after the upgrade
+      # checks that a custom entry survived without relying on upstream data.
       postgresqlTestSetupPost = ''
         psql -v ON_ERROR_STOP=1 <<'SQL'
           CREATE EXTENSION postgis VERSION '${bundled.version}';

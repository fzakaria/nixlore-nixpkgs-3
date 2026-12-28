From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fittrackee: fix build
Date: Mon, 28 Dec 2026 15:58:08 +0000
Message-ID: <608548.patch.12f90f5bd86f@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548/commits/12f90f5bd86f51bed115dc501839dc12940848a2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index 4176082aedb5..bf75e5cd0011 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -110,7 +110,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postgresqlTestSetupPost = ''
     echo "CREATE EXTENSION postgis; CREATE EXTENSION postgis_topology;" | PGUSER=postgres psql test_db
-    export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABASE?host=$PGHOST
+    export DATABASE_TEST_URL=postgresql+psycopg2://$PGUSER/$PGDATABASE?host=$PGHOST
   '';
 
   doCheck = !stdenv.hostPlatform.isDarwin; # tests are a bit flaky on darwin

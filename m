From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fittrackee: 1.3.8 -> 1.4.0, fix build
Date: Mon, 28 Dec 2026 15:58:08 +0000
Message-ID: <608548.patch.ea7f8381529d@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548/commits/ea7f8381529da5ea61e9bab1896a7777b554718a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index 4176082aedb5..6ad7e2aeecf3 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -12,14 +12,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.8";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuNaclwnGYpqSlgtVasvoJPbO5k/zFzFREpaBEJKnhY=";
+    hash = "sha256-iQlduijDrIwYtjf7T4M+65ur8b7x0vKhSoEjRRYFkdQ=";
   };
 
   makeCacheWritable = true;
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-TALvLIFL1sj/k8wOHbn1AkdXU3khnykPL63pH77Ws20=";
+    hash = "sha256-hBLJt1NuQOgbk8Lwawe5AxGRYSNLodIBPxiEvWXMNuY=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
@@ -110,7 +110,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postgresqlTestSetupPost = ''
     echo "CREATE EXTENSION postgis; CREATE EXTENSION postgis_topology;" | PGUSER=postgres psql test_db
-    export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABASE?host=$PGHOST
+    export DATABASE_TEST_URL=postgresql+psycopg2://$PGUSER/$PGDATABASE?host=$PGHOST
   '';
 
   doCheck = !stdenv.hostPlatform.isDarwin; # tests are a bit flaky on darwin

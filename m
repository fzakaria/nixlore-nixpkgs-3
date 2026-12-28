From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flask-dramatiq: fix build
Date: Mon, 28 Dec 2026 15:58:07 +0000
Message-ID: <608548.patch.0d4ad34a05da@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548/commits/0d4ad34a05da0c36d5274ec47b4b50399f8496b3
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 0b79bd134f3f..48d5d251797d 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -11,7 +11,7 @@
   hatchling,
   postgresql,
   postgresqlTestHook,
-  psycopg2,
+  psycopg,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     periodiq
     postgresql
     postgresqlTestHook
-    psycopg2
+    psycopg
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
 
   postgresqlTestSetupPost = ''
     substituteInPlace config.py \
-      --replace 'SQLALCHEMY_DATABASE_URI = f"postgresql://{PGUSER}:{PGPASSWORD}@{PGHOST}/{PGDATABASE}"' \
+      --replace-fail 'SQLALCHEMY_DATABASE_URI = f"postgresql://{PGUSER}:{PGPASSWORD}@{PGHOST}/{PGDATABASE}"' \
         "SQLALCHEMY_DATABASE_URI = \"postgresql://$PGUSER/$PGDATABASE?host=$PGHOST\""
     python3 ./example.py db upgrade
   '';

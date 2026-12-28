From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flask-dramatiq: fix build
Date: Mon, 28 Dec 2026 15:58:07 +0000
Message-ID: <608548.patch.561d820ab583@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548/commits/561d820ab583c2c72b4ad15c346ff5364f03bfc8
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228155807.2vVz-My9XKqFL0i1PWowycONksgwUMcPJ58V1yB2nCI@z>

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 0b79bd134f3f..e6341830977e 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -59,8 +59,8 @@ buildPythonPackage (finalAttrs: {
 
   postgresqlTestSetupPost = ''
     substituteInPlace config.py \
-      --replace 'SQLALCHEMY_DATABASE_URI = f"postgresql://{PGUSER}:{PGPASSWORD}@{PGHOST}/{PGDATABASE}"' \
-        "SQLALCHEMY_DATABASE_URI = \"postgresql://$PGUSER/$PGDATABASE?host=$PGHOST\""
+      --replace-fail 'SQLALCHEMY_DATABASE_URI = f"postgresql://{PGUSER}:{PGPASSWORD}@{PGHOST}/{PGDATABASE}"' \
+        "SQLALCHEMY_DATABASE_URI = \"postgresql+psycopg2://$PGUSER/$PGDATABASE?host=$PGHOST\""
     python3 ./example.py db upgrade
   '';
 

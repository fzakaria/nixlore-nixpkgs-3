From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.trailbase: fix build
Date: Mon, 28 Dec 2026 16:56:15 +0000
Message-ID: <608578.patch.9be9036dcf0f@nixpkgs.nixlore.dev>
In-Reply-To: <608578@nixpkgs.nixlore.dev>
References: <608578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608578/commits/9be9036dcf0ff0e3fa85889addcfa9fe0c640b42
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TrailBase 0.35.12 requires allow_schema_alteration=true in
/api/_admin/query requests that alter the database schema.

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/trailbase/api.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/trailbase/api.py b/nixos/tests/trailbase/api.py
index 39d1adfd907d..366cd1492786 100644
--- a/nixos/tests/trailbase/api.py
+++ b/nixos/tests/trailbase/api.py
@@ -33,7 +33,11 @@ def setup(password):
     assert client.tokens() is None
 
     client = connect(password)
-    client.fetch("api/_admin/query", method="POST", data={"query": NOTES_SQL})
+    client.fetch(
+        "api/_admin/query",
+        method="POST",
+        data={"query": NOTES_SQL, "allow_schema_alteration": True},
+    )
     with Path("/var/lib/trailbase/config.textproto").open("a") as cfg:
         cfg.write(RECORD_API)
 

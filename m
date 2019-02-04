From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/postgresql: fix regression from #55106
Date: Mon, 04 Feb 2019 02:58:39 +0000
Message-ID: <55157.patch.a8da72b01213@nixpkgs.nixlore.dev>
In-Reply-To: <55157@nixpkgs.nixlore.dev>
References: <55157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55157/commits/a8da72b01213af6eb40cbea94290ae1c3b0f1600
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index cf1de2f6acbf..ae5d6d095ea2 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -68,6 +68,6 @@ let
   };
 in
   (mapAttrs' (name: package: { inherit name; value=make-postgresql-test name package false;}) postgresql-versions) // {
-    postgresql_11-backup-all = make-postgresql-test name postgresql-versions.postgresql_11 true;
+    postgresql_11-backup-all = make-postgresql-test "postgresql_11-backup-all" postgresql-versions.postgresql_11 true;
   }
 

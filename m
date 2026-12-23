From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 15:17:23 +0000
Message-ID: <606511.patch.6fd7d3d5aeac@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511/commits/6fd7d3d5aeacd3316a28b39c60c7568eda6efd7d
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done as part of https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/servers/sql/postgresql/wrapper.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..fffc7e62477f 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -74,4 +74,20 @@ buildEnv (finalAttrs: {
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
+
+  meta = {
+    inherit (postgresql.meta) platforms;
+    teams = postgresql.meta.teams or [ ];
+    homepage = postgresql.meta.homepage or "";
+    description = "${postgresql.meta.description} (with the following extensions: ${
+      lib.join ", " (map (p: p.meta.name) installedExtensions)
+    })";
+    license = lib.licenses.AND (
+      [
+        # Postgres, since this requires Postgres + extensions.
+        postgresql.meta.license
+      ]
+      ++ map (p: p.meta.license) installedExtensions
+    );
+  };
 })

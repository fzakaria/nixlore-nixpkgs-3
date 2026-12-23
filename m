From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 15:17:24 +0000
Message-ID: <606511.patch.ba367903843b@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511/commits/ba367903843b6c25f64c53d95496cb2396ae9457
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done as part of https://github.com/NixOS/nixpkgs/issues/43716

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/servers/sql/postgresql/wrapper.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..702e3f46fa82 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -74,4 +74,24 @@ buildEnv (finalAttrs: {
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
+
+  meta = {
+    inherit (postgresql.meta) platforms homepage;
+    maintainers = postgresql.meta.nonTeamMaintainers;
+    description = "${postgresql.meta.description} (with the following extensions: ${
+      lib.join ", " (map (p: if p == postgresql.jit then "JIT" else p.meta.name) installedExtensions)
+    })";
+    license = lib.licenses.AND (
+      lib.unique (
+        [
+          # Postgres, since this requires Postgres + extensions.
+          postgresql.meta.license
+        ]
+        ++ map (p: p.meta.license) installedExtensions
+      )
+    );
+  }
+  // lib.optionalAttrs (postgresql.meta ? teams) {
+    inherit (postgresql.meta) teams;
+  };
 })

From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 15:17:23 +0000
Message-ID: <606511.patch.c8f6b4c86489@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511/commits/c8f6b4c86489e1d3767677024456711637a1f32c
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done as part of https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/servers/sql/postgresql/wrapper.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..580329f55beb 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -74,4 +74,18 @@ buildEnv (finalAttrs: {
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
+
+  meta = {
+    inherit (postgresql.meta) homepage teams platforms;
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

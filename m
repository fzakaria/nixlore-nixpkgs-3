From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 15:17:23 +0000
Message-ID: <606511.patch.0e24ededd04b@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511/commits/0e24ededd04b2acb4ed468f4c3f36fa009d2fa2c
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done as part of https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/servers/sql/postgresql/wrapper.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..d5d71dd478c6 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -74,4 +74,13 @@ buildEnv (finalAttrs: {
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
+
+  meta {
+    license = postgresql.meta.license;
+    description = postgresql.meta.description;
+    platforms = postgresql.meta.platforms;
+    maintainers = postgresql.meta.maintainers;
+    teams = postgresql.meta.teams;
+    changelog = postgresql.meta.changelog;
+  };
 })

From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 15:17:23 +0000
Message-ID: <606511.patch.f34db734370e@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511/commits/f34db734370e7785b15bd42f685334f30d750781
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done as part of https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/servers/sql/postgresql/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..71ea20a08c68 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -74,4 +74,8 @@ buildEnv (finalAttrs: {
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
+
+  meta = postgresql.meta // {
+    name = "${finalAttrs.pname}-${finalAttrs.version}";
+  };
 })

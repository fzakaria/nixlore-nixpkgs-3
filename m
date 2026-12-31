From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: fix eval when jitSupport is false
Date: Thu, 31 Dec 2026 16:15:53 +0000
Message-ID: <609887.patch.72932e6f352a@nixpkgs.nixlore.dev>
In-Reply-To: <609887@nixpkgs.nixlore.dev>
References: <609887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609887/commits/72932e6f352ad0ed213a176683bed540e3e6b2e0
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/wrapper.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index 702e3f46fa82..c52c26b833ca 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -69,8 +69,12 @@ buildEnv (finalAttrs: {
       if test.passthru or { } ? "override" then test.passthru.override finalAttrs.finalPackage else test
     ) postgresql.tests;
 
-    withJIT = recurse (_: installedExtensions ++ [ postgresql.jit ]);
-    withoutJIT = recurse (_: lib.remove postgresql.jit installedExtensions);
+    withJIT = if postgresql ? jit then recurse (_: installedExtensions ++ [ postgresql.jit ]) else null;
+    withoutJIT =
+      if postgresql ? jit then
+        recurse (_: lib.remove postgresql.jit installedExtensions)
+      else
+        finalAttrs.finalPackage;
 
     withPackages = f': recurse (ps: installedExtensions ++ f' ps);
   };
@@ -79,7 +83,9 @@ buildEnv (finalAttrs: {
     inherit (postgresql.meta) platforms homepage;
     maintainers = postgresql.meta.nonTeamMaintainers;
     description = "${postgresql.meta.description} (with the following extensions: ${
-      lib.join ", " (map (p: if p == postgresql.jit then "JIT" else p.meta.name) installedExtensions)
+      lib.join ", " (
+        map (p: if postgresql ? jit && p == postgresql.jit then "JIT" else p.meta.name) installedExtensions
+      )
     })";
     license = lib.licenses.AND (
       lib.unique (

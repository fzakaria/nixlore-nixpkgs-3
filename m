From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgspec: fix `optional-dependencies` eval
Date: Sat, 19 Dec 2026 10:05:19 +0000
Message-ID: <604591.patch.740d4e73c304@nixpkgs.nixlore.dev>
In-Reply-To: <604591@nixpkgs.nixlore.dev>
References: <604591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604591/commits/740d4e73c304c20067a53f56bf45207a53e120b1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix-instantiate -A python3Packages.msgspec.optional-dependencies
error:
       … while evaluating the attribute 'dev'
         at pkgs/development/python-modules/msgspec/default.nix:47:5:
           46|   optional-dependencies = {
           47|     dev = [
             |     ^
           48|       coverage

       … in the right operand of '++'
         at pkgs/development/python-modules/msgspec/default.nix:54:5:
           53|     ++ finalAttrs.optional-dependencies.doc
           54|     ++ finalAttrs.optional-dependencies.test;
             |     ^
           55|     doc = [

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'optional-dependencies' missing
```
---
 pkgs/development/python-modules/msgspec/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 716a96565f15..827203933aae 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
       pre-commit
       pyright
     ]
-    ++ finalAttrs.optional-dependencies.doc
-    ++ finalAttrs.optional-dependencies.test;
+    ++ finalAttrs.passthru.optional-dependencies.doc
+    ++ finalAttrs.passthru.optional-dependencies.test;
     doc = [
       furo
       ipython
@@ -64,8 +64,8 @@ buildPythonPackage (finalAttrs: {
       msgpack
       pytest
     ]
-    ++ finalAttrs.optional-dependencies.yaml
-    ++ finalAttrs.optional-dependencies.toml;
+    ++ finalAttrs.passthru.optional-dependencies.yaml
+    ++ finalAttrs.passthru.optional-dependencies.toml;
     toml = [ tomli-w ];
     yaml = [ pyyaml ];
   };

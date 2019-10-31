From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] requireFile: Support pname and version, too
Date: Thu, 31 Oct 2019 13:31:16 +0000
Message-ID: <72366.patch.6f402830127d@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/6f402830127dd98ddab428f9be3787e536233b53
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 4995efd9a4bf..10372e04c688 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -453,16 +453,17 @@ rec {
    *   sha256 = "ffffffffffffffffffffffffffffffffffffffffffffffffffff";
    * }
    */
-  requireFile = { name ? null
+  requireFile = { name ? throw "unreachable"
+                , pname ? throw "unreachable"
+                , version ? throw "unreachable"
                 , sha256 ? null
                 , sha1 ? null
                 , url ? null
                 , message ? null
                 , hashMode ? "flat"
-                } :
+                } @ args:
     assert (message != null) || (url != null);
     assert (sha256 != null) || (sha1 != null);
-    assert (name != null) || (url != null);
     let msg =
       if message != null then message
       else ''
@@ -477,8 +478,11 @@ rec {
       hash = if sha256 != null then sha256 else sha1;
       name_ = if name == null then baseNameOf (toString url) else name;
     in
-    stdenvNoCC.mkDerivation {
-      name = name_;
+    stdenvNoCC.mkDerivation (builtins.intersectAttrs {
+      name = throw "unreachable";
+      pname = throw "unreachable";
+      version = throw "unreachable";
+    } args // {
       outputHashMode = hashMode;
       outputHashAlgo = hashAlgo;
       outputHash = hash;
@@ -495,7 +499,7 @@ rec {
         _EOF_
         exit 1
       '';
-    };
+    });
 
 
   # Copy a path to the Nix store.

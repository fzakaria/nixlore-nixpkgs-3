From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.types: use hasStorePathPrefix from lib.strings instead of lib.path
Date: Tue, 26 May 2026 20:33:48 +0000
Message-ID: <524577.patch.ad9a5dc9073f@nixpkgs.nixlore.dev>
In-Reply-To: <524577@nixpkgs.nixlore.dev>
References: <524577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524577/commits/ad9a5dc9073f106826cfcea4c73b026182164274
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index f70b39dbfcaf..27de5d0defb0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -84,7 +84,10 @@ let
     unions
     empty
     ;
-  inherit (lib.path) hasStorePathPrefix;
+
+  # lib.path also has a version of this function, but this one is faster since
+  # it works on non-path values
+  inherit (lib.strings) hasStorePathPrefix;
 
   inAttrPosSuffix =
     v: name:
@@ -995,14 +998,7 @@ rec {
         check =
           x:
           let
-            isInStore = hasStorePathPrefix (
-              if isPath x then
-                x
-              # Discarding string context is necessary to convert the value to
-              # a path and safe as the result is never used in any derivation.
-              else
-                /. + builtins.unsafeDiscardStringContext x
-            );
+            isInStore = if isExpectedType then hasStorePathPrefix x else false;
             isAbsolute = x.type or null == "derivation" || substring 0 1 (toString x) == "/";
             isExpectedType = (
               if inStore == null || inStore then isStringLike x else isString x # Do not allow a true path, which could be copied to the store later on.

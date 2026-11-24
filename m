From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] pkgs/python/mk-python-derivation: avoid unnecessary quotes for ?
Date: Tue, 24 Nov 2026 19:50:34 +0000
Message-ID: <592689.patch.53d0efe67dc7@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/53d0efe67dc7e880413bc5822b54bdfeb3a5ded2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 7ed45f44c93c..6d04181b847b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -65,7 +65,7 @@ let
   isPythonModule =
     drv:
     # all pythonModules have the pythonModule attribute
-    drv ? "pythonModule"
+    drv ? pythonModule
     # Some pythonModules are turned in to a pythonApplication by setting the field to false
     && (!isBool drv.pythonModule);
 
@@ -243,7 +243,7 @@ lib.extendMkDerivation {
               theirName = "'${drv.name}'";
               optionalLocation =
                 let
-                  pos = unsafeGetAttrPos (if attrs ? "pname" then "pname" else "name") attrs;
+                  pos = unsafeGetAttrPos (if attrs ? pname then "pname" else "name") attrs;
                 in
                 optionalString (pos != null) " at ${pos.file}:${toString pos.line}:${toString pos.column}";
             in
@@ -358,7 +358,7 @@ lib.extendMkDerivation {
       ]
       ++
         optionals
-          (finalAttrs ? "pname" && finalAttrs ? "version" && !isBootstrapPackage && pyproject != false)
+          (finalAttrs ? pname && finalAttrs ? version && !isBootstrapPackage && pyproject != false)
           [
             pythonMetadataCheckHook
           ]

From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: implement 'sourceRoot'; add module attributes
Date: Sat, 06 Apr 2019 08:42:17 +0000
Message-ID: <59054.patch.39e703941ad3@nixpkgs.nixlore.dev>
In-Reply-To: <59054@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054/commits/39e703941ad347afa12f690a94a4c9cc5c3d8d2a
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index fed0234b46c2..582a6b6d341c 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -10,6 +10,10 @@
 # modSha256 is the sha256 of the vendored dependencies
 , modSha256
 
+# Additional attributes for the modules derivation. Can be used to set
+# hooks.
+, modAttrs ? {}
+
 # We want parallel builds by default
 , enableParallelBuilding ? true
 
@@ -27,13 +31,13 @@
 with builtins;
 
 let
-  args = removeAttrs args' [ "modSha256" "disabled" ];
+  args = removeAttrs args' [ "modSha256" "disabled" "modAttrs" ];
 
   removeReferences = [ ] ++ lib.optional (!allowGoReference) go;
 
   removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
 
-  go-modules = go.stdenv.mkDerivation {
+  go-modules = go.stdenv.mkDerivation ({
     name = "${name}-go-modules";
 
     nativeBuildInputs = [ go git cacert ];
@@ -78,7 +82,12 @@ let
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
     outputHash = modSha256;
-  };
+  }
+    // (lib.optionalAttrs (args ? sourceRoot) {
+      inherit (args) sourceRoot;
+    })
+    // modAttrs
+  );
 
   package = go.stdenv.mkDerivation (args // {
     nativeBuildInputs = [ removeReferencesTo go ] ++ nativeBuildInputs;

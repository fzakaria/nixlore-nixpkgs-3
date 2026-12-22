From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/71] ocamlPackages.magic: enable strictDeps, structuredAttrs
Date: Tue, 22 Dec 2026 14:05:03 +0000
Message-ID: <605990.patch.cecc4143c00a@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/cecc4143c00ad0561aef4ec39c89c20abdf5d6a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/magic/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/magic/default.nix b/pkgs/development/ocaml-modules/magic/default.nix
index 68121ef2ee5e..6ff43b6924ae 100644
--- a/pkgs/development/ocaml-modules/magic/default.nix
+++ b/pkgs/development/ocaml-modules/magic/default.nix
@@ -21,13 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   createFindlibDestdir = true;
 
-  nativeBuildInputs = [ which ];
-  buildInputs = [
-    ocaml
+  nativeBuildInputs = [
     findlib
+    ocaml
+    which
   ];
   propagatedBuildInputs = [ file ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/Chris00/ocaml-magic";
     description = "Bindings for libmagic";

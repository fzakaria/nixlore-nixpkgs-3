From: "James Deikun" <james.deikun@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findlib: patch `#use "topfind"` lines
Date: Thu, 30 Aug 2018 17:56:52 +0000
Message-ID: <45799.patch.a7476694cffe@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799/commits/a7476694cffefea63cc1af81a6bd1e54ed012a35
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/topkg/default.nix | 2 +-
 pkgs/development/tools/ocaml/findlib/default.nix | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
index 3ff641ff93e5..0157395249e4 100644
--- a/pkgs/development/ocaml-modules/topkg/default.nix
+++ b/pkgs/development/ocaml-modules/topkg/default.nix
@@ -17,7 +17,7 @@ let
  * Packages that use `topkg` may call this command as part of
  *  their `buildPhase` or `checkPhase`.
 */
-  run = "ocaml -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib/ pkg/pkg.ml";
+  run = "ocaml pkg/pkg.ml";
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 18b84e2c961d..8c0977a812c6 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -60,6 +60,12 @@ stdenv.mkDerivation rec {
     }
 
     addEnvHooks "$targetOffset" addOCamlPath
+
+    substUseTopfind () {
+        find . -name '*.ml' -print0 | xargs -r -0 -- sed -s -i -E -e '0,/^#[^!]/ s%^#use "topfind"%#use "@out@/lib/ocaml/${ocaml.version}/site-lib/topfind"%'
+    }
+
+    postPatchHooks+=("substUseTopfind")
   '';
 
   meta = {

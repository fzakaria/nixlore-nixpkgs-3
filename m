From: "Fatih Altinok" <photonia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Review fixes
Date: Mon, 23 Jul 2018 13:00:34 +0000
Message-ID: <44010.patch.f60241626e1c@nixpkgs.nixlore.dev>
In-Reply-To: <44010@nixpkgs.nixlore.dev>
References: <44010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44010/commits/f60241626e1c2d10411da258a41d03e961254a7a
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_gen_rec/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
index 74023560a843..39b0c53e0e94 100644
--- a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
@@ -4,7 +4,7 @@ assert stdenv.lib.versionAtLeast (stdenv.lib.getVersion ocaml) "4.01";
 
 stdenv.mkDerivation rec {
   pname = "ppx_gen_rec";
-  name = "ocaml-${pname}-${version}";
+  name = "ocaml${ocaml.version}-${pname}-${version}";
   version = "1.0.0";
 
   src = fetchurl {
@@ -20,13 +20,11 @@ stdenv.mkDerivation rec {
 
   inherit (jbuilder) installPhase;
 
-  createFindLibDestdir = true;
-
   meta = with stdenv.lib; {
     homepage = https://github.com/flowtype/ocaml-ppx_gen_rec;
     description = "ocaml preprocessor that generates a recursive module";
     license = licenses.mit;
     platforms = ocaml.meta.platforms or [];
-    maintainers = [];
+    maintainers = [ maintainers.frontsideair ];
   };
 }

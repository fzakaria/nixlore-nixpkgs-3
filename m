From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add meta-attrs
Date: Wed, 07 Mar 2018 14:20:18 +0000
Message-ID: <36418.patch.b2c8f8be810d@nixpkgs.nixlore.dev>
In-Reply-To: <36418@nixpkgs.nixlore.dev>
References: <36418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36418/commits/b2c8f8be810dd28a00c7240991059128d89c40a3
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlimages/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index 394b0c507be5..72c923804492 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -9,4 +9,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ findlib jbuilder ocaml configurator cppo lablgtk ];
   buildPhase = "jbuilder build -p camlimages";
   inherit (jbuilder) installPhase;
+  
+  meta = with stdenv.lib; {
+    branch = "5.0";
+    homepage = https://bitbucket.org/camlspotter/camlimages;
+    description = "OCaml image processing library";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.vbgl maintainers maintainers.mt-caret ];
+  };
 }

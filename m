From: "Jirka Marsik" <jiri.marsik89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocaml-uutf as propagatedBuildInput of ocaml-otfm
Date: Thu, 30 Oct 2014 12:20:52 +0000
Message-ID: <4731.patch.083215274224@nixpkgs.nixlore.dev>
In-Reply-To: <4731@nixpkgs.nixlore.dev>
References: <4731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4731/commits/0832152742242d846fab63772adbe88cd5b28f92
X-GitHub-Login: jirkamarsik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/otfm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/otfm/default.nix b/pkgs/development/ocaml-modules/otfm/default.nix
index dbe9146d8501..5a118c0bcd89 100644
--- a/pkgs/development/ocaml-modules/otfm/default.nix
+++ b/pkgs/development/ocaml-modules/otfm/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
     sha256 = "1wgi9plf98gd7x3b7fzjxds089sivsap97bl1bw2lj73nxwnyb9c";
   };
 
-  buildInputs = [ ocaml findlib opam uutf ];
+  buildInputs = [ ocaml findlib opam ];
+
+  propagatedBuildInputs = [ uutf ];
 
   createFindlibDestdir = true;
 

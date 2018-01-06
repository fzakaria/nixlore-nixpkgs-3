From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mstruct: 1.3.3 -> 1.4.0
Date: Sat, 06 Jan 2018 21:52:14 +0000
Message-ID: <33542.patch.45ab7ef92313@nixpkgs.nixlore.dev>
In-Reply-To: <33542@nixpkgs.nixlore.dev>
References: <33542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33542/commits/45ab7ef92313f8df4af2c2a4368ade70c9f0fede
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mstruct/default.nix b/pkgs/development/ocaml-modules/mstruct/default.nix
index 958cbdc554e8..5aa57ba8fbb8 100644
--- a/pkgs/development/ocaml-modules/mstruct/default.nix
+++ b/pkgs/development/ocaml-modules/mstruct/default.nix
@@ -7,14 +7,14 @@ then throw "mstruct is not available for OCaml ${ocaml.version}"
 else
 
 stdenv.mkDerivation rec {
-	version = "1.3.3";
+	version = "1.4.0";
 	name = "ocaml${ocaml.version}-mstruct-${version}";
 
 	src = fetchFromGitHub {
 		owner = "mirage";
 		repo = "ocaml-mstruct";
 		rev = "v${version}";
-		sha256 = "1rxjzkg6156vl6yazbk1h0ndqj80wym5aliaapijf60apqqmsp4s";
+		sha256 = "1p4ygwzs3n1fj4apfib0z0sabpph21bkq1dgjk4bsa59pq4prncm";
 	};
 
 	buildInputs = [ ocaml findlib jbuilder opam ];

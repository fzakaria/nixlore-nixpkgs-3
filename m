From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Make uutf a *propagated*BuildInput of ocamlPackages.tyxml
Date: Tue, 14 Oct 2014 11:21:08 +0000
Message-ID: <4517.patch.407c762f18e1@nixpkgs.nixlore.dev>
In-Reply-To: <4517@nixpkgs.nixlore.dev>
References: <4517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4517/commits/407c762f18e187d339c2936e592d2d1de6c5e53b
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tyxml/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/tyxml/default.nix b/pkgs/development/ocaml-modules/tyxml/default.nix
index 2222af8d181c..77cf0638255f 100644
--- a/pkgs/development/ocaml-modules/tyxml/default.nix
+++ b/pkgs/development/ocaml-modules/tyxml/default.nix
@@ -8,7 +8,9 @@ stdenv.mkDerivation {
     sha256 = "0r1hj8qy91i48nd7wj0x2dqrgspqrry5awraxl4pl10vh0mn6pk7";
     };
 
-  buildInputs = [ocaml findlib ocaml_oasis camlp4 uutf];
+  buildInputs = [ocaml findlib ocaml_oasis camlp4];
+
+  propagatedBuildInputs = [uutf];
 
   createFindlibDestdir = true;
 

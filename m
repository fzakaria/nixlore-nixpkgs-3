From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bisect_ppx-ocamlbuild: Propagate ocamlbuild
Date: Fri, 30 Nov 2018 11:48:15 +0000
Message-ID: <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
In-Reply-To: <51276@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276/commits/6ca50c3deb65eef9f9f0a91e82ddc0e17cc0115a
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
index 602956ee760d..fd3e7d58ae31 100644
--- a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
+++ b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
@@ -3,5 +3,5 @@
 buildDunePackage rec {
   inherit (bisect_ppx) version src meta;
   pname = "bisect_ppx-ocamlbuild";
-  buildInputs = [ ocamlbuild ];
+  propagatedBuildInputs = [ ocamlbuild ];
 }

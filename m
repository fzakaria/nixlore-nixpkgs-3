From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] include version in package name
Date: Wed, 07 Mar 2018 16:05:33 +0000
Message-ID: <36428.patch.5bbd3ac04f46@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428/commits/5bbd3ac04f46a6317c6e47ba329b26051c315139
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/satysfi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/satysfi/default.nix b/pkgs/development/ocaml-modules/satysfi/default.nix
index 81fcf08269a7..8e50fdfbf71c 100644
--- a/pkgs/development/ocaml-modules/satysfi/default.nix
+++ b/pkgs/development/ocaml-modules/satysfi/default.nix
@@ -13,7 +13,7 @@ let
   };
 in
   stdenv.mkDerivation rec {
-    name = "satysfi";
+    name = "satysfi-${version}";
     version = "2018-03-07";
     src = fetchFromGitHub {
       owner = "gfngfn";

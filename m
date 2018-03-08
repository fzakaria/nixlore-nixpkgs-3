From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camlimages: fix regression
Date: Thu, 08 Mar 2018 02:51:50 +0000
Message-ID: <36476.patch.66ca78331f4c@nixpkgs.nixlore.dev>
In-Reply-To: <36476@nixpkgs.nixlore.dev>
References: <36476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36476/commits/66ca78331f4c46296c790657ace3070edbfb7a75
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f77de1057e57..ef534f189ae0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -120,7 +120,7 @@ let
       giflib = pkgs.giflib_4_1;
     };
     camlimages =
-          if lib.versionOlder "4.05" ocaml.version
+          if lib.versionOlder "4.06" ocaml.version
           then callPackage ../development/ocaml-modules/camlimages { }
           else camlimages_4_1;
 

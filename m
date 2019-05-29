From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recurseIntoAttrs of coqPackages
Date: Wed, 29 May 2019 13:28:42 +0000
Message-ID: <62217.patch.bc739e1d11eb@nixpkgs.nixlore.dev>
In-Reply-To: <62217@nixpkgs.nixlore.dev>
References: <62217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62217/commits/bc739e1d11eb3ab7fa1d1f056f317de5ddcc5a7c
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/coq-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 9a1bdb07d5b9..a0d21a1a0180 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -112,12 +112,12 @@ in rec {
     version = "8.10+beta1";
   };
 
-  coqPackages_8_5 = mkCoqPackages coq_8_5;
-  coqPackages_8_6 = mkCoqPackages coq_8_6;
-  coqPackages_8_7 = mkCoqPackages coq_8_7;
-  coqPackages_8_8 = mkCoqPackages coq_8_8;
-  coqPackages_8_9 = mkCoqPackages coq_8_9;
-  coqPackages_8_10 = mkCoqPackages coq_8_10;
+  coqPackages_8_5 = recurseIntoAttrs (mkCoqPackages coq_8_5);
+  coqPackages_8_6 = recurseIntoAttrs (mkCoqPackages coq_8_6);
+  coqPackages_8_7 = recurseIntoAttrs (mkCoqPackages coq_8_7);
+  coqPackages_8_8 = recurseIntoAttrs (mkCoqPackages coq_8_8);
+  coqPackages_8_9 = recurseIntoAttrs (mkCoqPackages coq_8_9);
+  coqPackages_8_10 = recurseIntoAttrs (mkCoqPackages coq_8_10);
   coqPackages = recurseIntoAttrs (lib.mapDerivationAttrset lib.dontDistribute
     coqPackages_8_8
   );

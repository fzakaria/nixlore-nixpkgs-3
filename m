From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] ocaml: remove unused 4.03
Date: Sun, 27 Oct 2019 10:49:24 +0000
Message-ID: <72074.patch.fbfbb1db02cc@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/fbfbb1db02cc86a1ac0a4736612b3e810135a1d5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.03.nix | 6 ------
 pkgs/top-level/aliases.nix                | 2 --
 pkgs/top-level/ocaml-packages.nix         | 2 --
 3 files changed, 10 deletions(-)
 delete mode 100644 pkgs/development/compilers/ocaml/4.03.nix

diff --git a/pkgs/development/compilers/ocaml/4.03.nix b/pkgs/development/compilers/ocaml/4.03.nix
deleted file mode 100644
index 0bbe82330419..000000000000
--- a/pkgs/development/compilers/ocaml/4.03.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./generic.nix {
-  major_version = "4";
-  minor_version = "03";
-  patch_version = "0";
-  sha256 = "09p3iwwi55r6rbrpyp8f0wmkb0ppcgw67yxw6yfky60524wayp39";
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0d4257dc73ec..4cd13dca6f60 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -575,7 +575,6 @@ mapAliases ({
 
   inherit (ocaml-ng) # added 2016-09-14
     ocamlPackages_4_01_0 ocamlPackages_4_02
-    ocamlPackages_4_03
     ocamlPackages_latest;
 
   gst_all = { # added 2018-04-25
@@ -599,7 +598,6 @@ mapAliases ({
 } // (with ocaml-ng; { # added 2016-09-14
   ocaml_4_01_0 = ocamlPackages_4_01_0.ocaml;
   ocaml_4_02   = ocamlPackages_4_02.ocaml;
-  ocaml_4_03   = ocamlPackages_4_03.ocaml;
 }) // {
 
   # added 2019-10-28
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f56bada41ef1..332c7414229e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1212,8 +1212,6 @@ in let inherit (pkgs) callPackage; in rec
 
   ocamlPackages_4_02 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.02.nix { });
 
-  ocamlPackages_4_03 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.03.nix { });
-
   ocamlPackages_4_04 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.04.nix { });
 
   ocamlPackages_4_05 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.05.nix { });

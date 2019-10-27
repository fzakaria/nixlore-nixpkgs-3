From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] ocaml: remove unused 4.04
Date: Sun, 27 Oct 2019 10:49:25 +0000
Message-ID: <72074.patch.5f962038f261@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/5f962038f261a70b2941b79065890f02842db297
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.04.nix | 9 ---------
 pkgs/top-level/ocaml-packages.nix         | 2 --
 2 files changed, 11 deletions(-)
 delete mode 100644 pkgs/development/compilers/ocaml/4.04.nix

diff --git a/pkgs/development/compilers/ocaml/4.04.nix b/pkgs/development/compilers/ocaml/4.04.nix
deleted file mode 100644
index 4f49bcf80728..000000000000
--- a/pkgs/development/compilers/ocaml/4.04.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-import ./generic.nix {
-  major_version = "4";
-  minor_version = "04";
-  patch_version = "2";
-  sha256 = "0bhgjzi78l10824qga85nlh18jg9lb6aiamf9dah1cs6jhzfsn6i";
-
-  # If the executable is stipped it does not work
-  dontStrip = true;
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 332c7414229e..4b09f0476707 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1212,8 +1212,6 @@ in let inherit (pkgs) callPackage; in rec
 
   ocamlPackages_4_02 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.02.nix { });
 
-  ocamlPackages_4_04 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.04.nix { });
-
   ocamlPackages_4_05 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.05.nix { });
 
   ocamlPackages_4_06 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.06.nix { });

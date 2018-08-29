From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vala_0_28: remove
Date: Wed, 29 Aug 2018 10:36:51 +0000
Message-ID: <45741.patch.d314c4d3ce18@nixpkgs.nixlore.dev>
In-Reply-To: <45741@nixpkgs.nixlore.dev>
References: <45741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45741/commits/d314c4d3ce18172313225467047b13f5ebcef1a3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 6 ------
 pkgs/top-level/all-packages.nix             | 1 -
 2 files changed, 7 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 02d724cb2aff..a4a8aa980b62 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -43,12 +43,6 @@ let
   };
 
 in rec {
-  vala_0_28 = generic {
-    major   = "0.28";
-    minor   = "1";
-    sha256  = "0isg327w6rfqqdjja6a8pc3xcdkj7pqrkdhw48bsyxab2fkaw3hw";
-  };
-
   vala_0_34 = generic {
     major   = "0.34";
     minor   = "17";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a62df36eba3c..da150ae19caf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7260,7 +7260,6 @@ with pkgs;
   urweb = callPackage ../development/compilers/urweb { };
 
   inherit (callPackage ../development/compilers/vala { })
-    vala_0_28
     vala_0_34
     vala_0_36
     vala_0_38

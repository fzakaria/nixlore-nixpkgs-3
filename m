From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] emacs-packages: Drop emacsql-sqlite package
Date: Sat, 03 Aug 2019 22:02:23 +0000
Message-ID: <65874.patch.843eae6a51c8@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/843eae6a51c874bbdf4c70af51168673c9aeeb63
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use melpa generated package instead
---
 pkgs/top-level/emacs-packages.nix | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 17c0ea50a641..413090ce5b63 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -152,33 +152,6 @@ let
       };
     };
 
-    emacsql-sqlite = melpaBuild rec {
-      pname = "emacsql-sqlite";
-      ename = "emacsql-sqlite";
-      version = "20180128.1252";
-      src = fetchFromGitHub {
-        owner = "skeeto";
-        repo = "emacsql";
-        rev = "62d39157370219a1680265fa593f90ccd51457da";
-        sha256 = "0ghl3g8n8wlw8rnmgbivlrm99wcwn93bv8flyalzs0z9j7p7fdq9";
-      };
-      recipe = fetchurl {
-        url = "https://raw.githubusercontent.com/milkypostman/melpa/3cfa28c7314fa57fa9a3aaaadf9ef83f8ae541a9/recipes/emacsql-sqlite";
-        sha256 = "1y81nabzzb9f7b8azb9giy23ckywcbrrg4b88gw5qyjizbb3h70x";
-        name = "recipe";
-      };
-      preBuild = ''
-        cd sqlite
-        make
-      '';
-      stripDebugList = [ "share" ];
-      packageRequires = [ emacs emacsql ];
-      meta = {
-        homepage = "https://melpa.org/#/emacsql-sqlite";
-        license = lib.licenses.free;
-      };
-    };
-
     elpy = melpaBuild rec {
       pname   = "elpy";
       version = external.elpy.version;

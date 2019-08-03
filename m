From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] emacs-packages: Drop package `lui`
Date: Sat, 03 Aug 2019 22:02:25 +0000
Message-ID: <65874.patch.1236d2d7f53f@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/1236d2d7f53f049a0068477b69baffccf0026077
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the melpa generated package `circe`
---
 pkgs/top-level/emacs-packages.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 4916a226be5e..32fe0085e4b5 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -307,20 +307,6 @@ let
     lib-requires =
       callPackage ../applications/editors/emacs-modes/lib-requires { };
 
-    lui = melpaBuild rec {
-      pname   = "lui";
-      version = circe.version;
-      src     = circe.src;
-      packageRequires = [ tracking ];
-      recipe  = writeText "recipe" ''
-        (lcs :repo "jorgenschaefer/circe" :fetcher github :files ("lui*.el"))
-      '';
-      meta = {
-        description = "User interface library for Emacs";
-        license = gpl3Plus;
-      };
-    };
-
     org-mac-link =
       callPackage ../applications/editors/emacs-modes/org-mac-link { };
 

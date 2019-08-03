From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] emacs-packages: Drop lcs package
Date: Sat, 03 Aug 2019 22:02:24 +0000
Message-ID: <65874.patch.6551f2aa5b95@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/6551f2aa5b9559566913697512524efcb2a98c3b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the melpa generated package `circe`
---
 pkgs/top-level/emacs-packages.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 413090ce5b63..4916a226be5e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -304,19 +304,6 @@ let
       inherit (external.rtags) meta;
     };
 
-    lcs = melpaBuild rec {
-      pname   = "lcs";
-      version = circe.version;
-      src     = circe.src;
-      recipe  = writeText "recipe" ''
-        (lcs :repo "jorgenschaefer/circe" :fetcher github :files ("lcs.el"))
-      '';
-      meta = {
-        description = "Longest Common Sequence (LCS) library for Emacs";
-        license = gpl3Plus;
-      };
-    };
-
     lib-requires =
       callPackage ../applications/editors/emacs-modes/lib-requires { };
 

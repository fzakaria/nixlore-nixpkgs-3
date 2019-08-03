From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] emacs-packages: Drop `shorten` package
Date: Sat, 03 Aug 2019 22:02:27 +0000
Message-ID: <65874.patch.48428ce6ec77@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/48428ce6ec77bc1eba0064e8e5675848bcbf1c82
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the melpa generated package `circe`
---
 pkgs/top-level/emacs-packages.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 30adef9ff795..3b299502fb41 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -315,19 +315,6 @@ let
 
     gn = callPackage ../applications/editors/emacs-modes/gn { };
 
-    shorten = melpaBuild rec {
-      pname   = "shorten";
-      version = circe.version;
-      src     = circe.src;
-      recipe  = writeText "recipe" ''
-        (shorten :repo "jorgenschaefer/circe" :fetcher github :files ("shorten.el"))
-      '';
-      meta = {
-        description = "String shortening to unique prefix library for Emacs";
-        license = gpl3Plus;
-      };
-    };
-
     structured-haskell-mode = self.shm;
 
     thingatpt-plus = callPackage ../applications/editors/emacs-modes/thingatpt-plus { };

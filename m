From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] emacsPackagesNg.evil-jumper: Drop package
Date: Sat, 03 Aug 2019 22:02:22 +0000
Message-ID: <65874.patch.334d3d90f604@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/334d3d90f6043274838b6aa996fde9d3f939df78
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now merged upstream in evil-mode
---
 pkgs/top-level/emacs-packages.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 278ada87e441..17c0ea50a641 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -222,25 +222,6 @@ let
 
     emacs-libvterm = callPackage ../applications/editors/emacs-modes/emacs-libvterm { };
 
-    evil-jumper = melpaBuild rec {
-      pname   = "evil-jumper";
-      version = "20151017";
-      src = fetchFromGitHub {
-        owner  = "bling";
-        repo   = pname;
-        rev    = "fcadf2d93aaea3ba88a2ae63a860b9c1f0568167";
-        sha256 = "0axx6cc9z9c1wh7qgm6ya54dsp3bn82bnb0cwj1rpv509qqmwgsj";
-      };
-      recipe = writeText "recipe" ''
-        (evil-jumper :repo "bling/evil-jumper" :fetcher github)
-      '';
-      packageRequires = [ evil ];
-      meta = {
-        description = "Jump across buffer boundaries and revive dead buffers if necessary";
-        license = gpl3Plus;
-      };
-    };
-
     ess-R-object-popup =
       callPackage ../applications/editors/emacs-modes/ess-R-object-popup { };
 

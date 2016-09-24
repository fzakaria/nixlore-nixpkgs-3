From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] emacs-multiple-cursors: 20150627 -> 1.4.0
Date: Sat, 24 Sep 2016 00:36:26 +0000
Message-ID: <18907.patch.96501f761bc4@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/96501f761bc45b6a3bf0e7a8ac0a118e43a159da
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index cd50aa647777..949cfca46402 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -307,21 +307,6 @@ let
     };
   };
 
-  multiple-cursors = melpaBuild rec {
-    pname = "multiple-cursors";
-    version = "20150627";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "multiple-cursors.el";
-      rev    = "9b53e892e6167f930763a3c5aedf8773110a8ae9";
-      sha256 = "0wcrdb137a9aq6dynlqbvypb6m2dj48m899xwy7ilnf2arrmipid";
-    };
-    meta = {
-      description = "Edit text in many places simultaneously in Emacs";
-      license = gpl3Plus; # TODO
-    };
-  };
-
   nyan-mode = callPackage ../applications/editors/emacs-modes/nyan-mode {
     inherit lib;
   };

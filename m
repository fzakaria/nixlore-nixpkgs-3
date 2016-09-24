From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] emacs-switch-window: 20140919 -> 1.0.0
Date: Sat, 24 Sep 2016 00:36:48 +0000
Message-ID: <18907.patch.03cd20c2672a@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/03cd20c2672a7f482532749c6a8daef05f6b700e
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 4cb175c39ccc..7d787d7f2ee4 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -337,21 +337,6 @@ let
     };
   };
 
-  switch-window = melpaBuild rec {
-    pname   = "switch-window";
-    version = "20140919";
-    src = fetchFromGitHub {
-      owner  = "dimitri";
-      repo   = pname;
-      rev    = "3ffbe68e584f811e891f96afa1de15e0d9c1ebb5";
-      sha256 = "09221128a0f55a575ed9addb3a435cfe01ab6bdd0cca5d589ccd37de61ceccbd";
-    };
-    meta = {
-      description = "Visual replacement for C-x o in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
   tracking = melpaBuild rec {

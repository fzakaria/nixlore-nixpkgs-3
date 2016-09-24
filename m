From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] emacs-evil-surround: 20140616 -> 20160911.1224
Date: Sat, 24 Sep 2016 00:35:54 +0000
Message-ID: <18907.patch.f655829e4fee@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/f655829e4feef82d0ec0c2ca771576aa7411cad9
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a48f03a6e718..5bf22daabd51 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,22 +229,6 @@ let
     };
   };
 
-  evil-surround = melpaBuild rec {
-    pname   = "evil-surround";
-    version = "20140616";
-    src = fetchFromGitHub {
-      owner  = "timcharper";
-      repo   = pname;
-      rev    = "71f380b6b6ed38f739c0a4740b3d6de0c52f915a";
-      sha256 = "0wrmlmgr4mwxlmmh8blplddri2lpk4g8k3l1vpb5c6a975420qvn";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "surround.vim emulation for Emacs evil mode";
-      license = gpl3Plus;
-    };
-  };
-
   evil-visualstar = melpaBuild rec {
     pname   = "evil-visualstar";
     version = "20151017";

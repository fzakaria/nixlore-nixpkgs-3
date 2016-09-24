From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] emacs-persp-projectile: 0.13.0 -> 0.2.0
Date: Sat, 24 Sep 2016 00:36:34 +0000
Message-ID: <18907.patch.5ead727d0943@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/5ead727d0943f2fc9f4ef05c1883cfb9db07de18
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index e9b10217b529..02db15ac50c4 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,15 +311,6 @@ let
     inherit lib;
   };
 
-  persp-projectile = melpaBuild rec {
-    pname   = "persp-projectile";
-    version = projectile.version;
-    src     = projectile.src;
-    fileSpecs = [ "persp-projectile.el" ];
-    packageRequires = [ perspective projectile ];
-    meta = projectile.meta;
-  };
-
   prop-menu = melpaBuild rec {
     pname   = "prop-menu";
     version = "0.1.2";

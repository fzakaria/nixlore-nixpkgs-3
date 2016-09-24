From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] emacs-helm-projectile: 0.13.0 -> 0.14.0
Date: Sat, 24 Sep 2016 00:36:33 +0000
Message-ID: <18907.patch.0bba8667668e@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/0bba8667668e8a67b9ac81dc15544f63b8607323
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9e2bd74ad505..e9b10217b529 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,14 +311,6 @@ let
     inherit lib;
   };
 
-  helm-projectile = melpaBuild rec {
-    pname   = "helm-projectile";
-    version = projectile.version;
-    src     = projectile.src;
-    fileSpecs = [ "helm-projectile.el" ];
-    packageRequires = [ helm projectile ];
-    meta = projectile.meta;
-  };
   persp-projectile = melpaBuild rec {
     pname   = "persp-projectile";
     version = projectile.version;

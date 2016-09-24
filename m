From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] emacs-evil-visualstar: 20151027 -> 0.2.0
Date: Sat, 24 Sep 2016 00:35:55 +0000
Message-ID: <18907.patch.fc0006add195@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/fc0006add195840b28e8dacd2c965ef7adb66090
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 5bf22daabd51..360bc4461184 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,22 +229,6 @@ let
     };
   };
 
-  evil-visualstar = melpaBuild rec {
-    pname   = "evil-visualstar";
-    version = "20151017";
-    src = fetchFromGitHub {
-      owner  = "bling";
-      repo   = pname;
-      rev    = "bd9e1b50c03b37c57355d387f291c2ec8ce51eec";
-      sha256 = "17m4kdz1is4ipnyiv9n3vss49faswbbd6v57df9npzsbn5jyydd0";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "Start a * or # search from the visual selection";
-      license = gpl3Plus;
-    };
-  };
-
   evil = melpaBuild {
     pname   = "evil";
     version = "1.2.5";

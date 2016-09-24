From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] emacs-evil-mc: 20150117 -> 20160804.637
Date: Sat, 24 Sep 2016 00:35:53 +0000
Message-ID: <18907.patch.dab4732ec93d@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/dab4732ec93d51d30981296288f8d6ecaf14d6c0
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c287e320160c..a48f03a6e718 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,22 +229,6 @@ let
     };
   };
 
-  evil-mc = melpaBuild rec {
-    pname   = "evil-mc";
-    version = "20150117";
-    src = fetchFromGitHub {
-      owner  = "gabesoft";
-      repo   = "evil-mc";
-      rev    = "80471ba1173775e706c2043afd7d20ace652df7d";
-      sha256 = "1j23avcxj79plba99yfpmj9rfpdb527d7qfp4mx658y837vji1zm";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "Multiple cursors implementation for evil-mode";
-      license = gpl3Plus;
-    };
-  };
-
   evil-surround = melpaBuild rec {
     pname   = "evil-surround";
     version = "20140616";

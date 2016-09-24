From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] emacs-evil-god-state: 20140830 -> 20141116.1855
Date: Sat, 24 Sep 2016 00:35:50 +0000
Message-ID: <18907.patch.167148d07772@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/167148d07772268496b3caec1279b3740fae7cc3
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 4bb79fe0d3e0..31f848da33cd 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -213,22 +213,6 @@ let
     };
   };
 
-  evil-god-state = melpaBuild rec {
-    pname   = "evil-god-state";
-    version = "20140830";
-    src = fetchFromGitHub {
-      owner  = "gridaphobe";
-      repo   = pname;
-      rev    = "234a9b6f500ece89c3dfb5c1df5baef6963e4566";
-      sha256 = "16v6dpw1hibrkf9hga88gv5axvp1pajd67brnh5h4wpdy9qvwgyy";
-    };
-    packageRequires = [ evil god-mode ];
-    meta = {
-      description = "An evil-mode state for using Emacs god-mode";
-      license = gpl3Plus;
-    };
-  };
-
   evil-indent-textobject = melpaBuild rec {
     pname   = "evil-indent-textobject";
     version = "0.2";

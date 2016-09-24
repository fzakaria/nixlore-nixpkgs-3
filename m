From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] emacs-haskell-mode: 13.16 -> 16.1
Date: Sat, 24 Sep 2016 00:36:11 +0000
Message-ID: <18907.patch.585bb25c851c@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/585bb25c851c7dd781b5f894f79a2079bb7f18d3
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index bde7af56535e..5716e3c19e82 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  haskell-mode = melpaBuild rec {
-    pname   = "haskell-mode";
-    version = "13.16";
-    src = fetchFromGitHub {
-      owner  = "haskell";
-      repo   = pname;
-      rev    = "v${version}";
-      sha256 = "1gmpmfkr54sfzrif87zf92a1i13wx75bhp66h1rxhflg216m62yv";
-    };
-    meta = {
-      description = "Haskell language support for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   helm-bibtex = melpaBuild rec {
     pname = "helm-bibtex";
     version = "20151125";

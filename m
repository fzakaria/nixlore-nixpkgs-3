From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] emacs-git-gutter: 20150930 -> 0.90
Date: Sat, 24 Sep 2016 00:36:01 +0000
Message-ID: <18907.patch.d8f7cf29baae@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/d8f7cf29baae860d2cc715e667383076000c50e7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index f9b10c85a2de..b669c450079e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,24 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  git-gutter = melpaBuild rec {
-    pname = "git-gutter";
-    version = "20150930";
-    src = fetchFromGitHub {
-      owner  = "syohex";
-      repo   = "emacs-git-gutter";
-      rev    = "df7fb13481bea2b1476ca8a20bc958b17d1e06ae";
-      sha256 = "1xwdyjh13lp06yy9477013nj6idpsjr4ifg7hmyk5ai80axkgly7";
-    };
-    files = [ "git-gutter.el" ];
-    meta = {
-      description = "Show diff status of lines in a buffer relative to Git, mercurial, svn or bazaar repo's HEAD";
-      license = gpl3Plus;
-    };
-  };
-
-  #TODO git-gutter-fringe
-
   git-timemachine = melpaBuild rec {
     pname = "git-timemachine";
     version = "2.3";

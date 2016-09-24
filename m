From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] emacs-git-timemachine: 2.3 -> 3.0
Date: Sat, 24 Sep 2016 00:36:02 +0000
Message-ID: <18907.patch.91db9ce9b0d5@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/91db9ce9b0d58001d3576817aac447eb32cfa16d
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b669c450079e..7291b2f3c96d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  git-timemachine = melpaBuild rec {
-    pname = "git-timemachine";
-    version = "2.3";
-    src = fetchFromGitHub {
-      owner  = "pidu";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1lm6rgbzbxnwfn48xr6bg05lb716grfr4nqm8lvjm64nabh5y9bh";
-    };
-    meta = {
-      description = "Step through historic revisions of Git controlled files";
-      license = gpl3Plus;
-    };
-  };
-
   gitattributes-mode = melpaBuild rec {
     pname = "gitattributes-mode";
     version = "1.0.0";

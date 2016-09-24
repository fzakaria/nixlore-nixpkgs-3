From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] emacs-gitattributes-mode: 1.0.0 -> 1.2.2
Date: Sat, 24 Sep 2016 00:36:03 +0000
Message-ID: <18907.patch.fb78de109f66@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/fb78de109f664eb4dc5b766d9d7c4b11df51285c
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7291b2f3c96d..5fcadfe1e915 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,22 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  gitattributes-mode = melpaBuild rec {
-    pname = "gitattributes-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "gitattributes-mode.el" ];
-    meta = {
-      description = "Emacs major-mode for editing gitattributes files";
-      license = gpl3Plus;
-    };
-  };
-
   gitconfig-mode = melpaBuild rec {
     pname = "gitconfig-mode";
     version = "1.0.0";

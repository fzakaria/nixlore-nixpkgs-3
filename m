From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] emacs-gitconfig-mode: 1.0.0 -> 1.2.2
Date: Sat, 24 Sep 2016 00:36:04 +0000
Message-ID: <18907.patch.5c30043bba53@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/5c30043bba53199163c4669bf8ef127ab2028925
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 5fcadfe1e915..d47a67101215 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,22 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  gitconfig-mode = melpaBuild rec {
-    pname = "gitconfig-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "gitconfig-mode.el" ];
-    meta = {
-      description = "Emacs major-mode for editing gitconfig files";
-      license = gpl3Plus;
-    };
-  };
-
   gitignore-mode = melpaBuild rec {
     pname = "gitignore-mode";
     version = "1.0.0";

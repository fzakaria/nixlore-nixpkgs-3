From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] emacs-autotetris -> emacs-autotetris-mode
Date: Sat, 24 Sep 2016 00:35:36 +0000
Message-ID: <18907.patch.487b00dbd2b6@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/487b00dbd2b68b49ac7b597d93cb623726d55bfe
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7bcee175c363..67ebee30ad34 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  autotetris = melpaBuild {
-    pname = "autotetris-mode";
-    version = "20141114.846";
-    src = fetchFromGitHub {
-      owner = "skeeto";
-      repo = "autotetris-mode";
-      rev = "7d348d33829bc89ddbd2b4d5cfe5073c3b0cbaaa";
-      sha256 = "14pjsb026mgjf6l3dggy255knr7c1vfmgb6kgafmkzvr96aglcdc";
-    };
-    files = [ "autotetris-mode.el" ];
-    meta = {
-      description = "For those who are too busy to play Emacs tetris";
-      license = unlicense;
-    };
-  };
-
   avy = melpaBuild rec {
     pname   = "avy";
     version = "0.3.0";

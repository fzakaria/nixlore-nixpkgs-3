From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] emacs-git-auto-commit-mode: 4.4.0 -> 4.4.0
Date: Sat, 24 Sep 2016 00:36:00 +0000
Message-ID: <18907.patch.03193f77e98b@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/03193f77e98bcef141a60f4e27f588d72185ca1a
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index ed1c899411e8..f9b10c85a2de 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  git-auto-commit-mode = melpaBuild rec {
-    pname = "git-auto-commit-mode";
-    version = "4.4.0";
-    src = fetchFromGitHub {
-      owner  = "ryuslash";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0psmr7749nzxln4b500sl3vrf24x3qijp12ir0i5z4x25k72hrlh";
-    };
-    meta = {
-      description = "Automatically commit to Git after each save";
-      license = gpl3Plus;
-    };
-  };
-
   git-gutter = melpaBuild rec {
     pname = "git-gutter";
     version = "20150930";

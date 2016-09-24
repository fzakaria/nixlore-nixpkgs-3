From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] emacs-button-lock: 1.0.2 -> 1.0.2
Date: Sat, 24 Sep 2016 00:35:40 +0000
Message-ID: <18907.patch.7b46e9947833@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/7b46e9947833f0c962674d2e1dcd9c5615c23e8f
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index fcaacca4f2ad..a14c19a7a87a 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,21 +151,6 @@ let
     };
   };
 
-  button-lock = melpaBuild rec {
-    pname   = "button-lock";
-    version = "1.0.2";
-    src = fetchFromGitHub {
-      owner  = "rolandwalker";
-      repo   = pname;
-      rev    = "v${version}";
-      sha256 = "1kqcc1d56jz107bswlzvdng6ny6qwp93yck2i2j921msn62qvbb2";
-    };
-    meta = {
-      description = "Mouseable text in Emacs";
-      license  = bsd2;
-    };
-  };
-
   caml = melpaBuild rec {
     pname   = "caml";
     version = "4.2.1"; # TODO: emacs doesn't seem to like 02 as a version component..

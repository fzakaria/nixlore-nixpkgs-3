From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] emacs-goto-chg: 1.6 -> 20131228.659
Date: Sat, 24 Sep 2016 00:36:10 +0000
Message-ID: <18907.patch.57e45422cba1@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/57e45422cba1bec668be5c9d06bc9eea2ccc74b7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index fc01759c2396..bde7af56535e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  goto-chg = melpaBuild rec {
-    pname   = "goto-chg";
-    version = "1.6";
-    src = fetchhg {
-      url = "https://bitbucket.org/lyro/evil";
-      rev = "e5588e50c0e40a66c099868ea825755e348311fb";
-      sha256 = "0185vrzfdz6iwhmc22rjy0n7ppfppp2ddc8xl0vvbda79q6w3bp8";
-    };
-    files = [ "lib/goto-chg.el" ];
-    meta = {
-      description = "Goto last change in current buffer using Emacs undo information";
-      license = gpl3Plus;
-    };
-  };
-
   haskell-mode = melpaBuild rec {
     pname   = "haskell-mode";
     version = "13.16";

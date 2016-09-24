From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] emacs-use-package: 20151112 -> 2.2
Date: Sat, 24 Sep 2016 00:36:51 +0000
Message-ID: <18907.patch.735ac8ebbb29@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/735ac8ebbb29b20048f7e951f37eeefa8768b4d9
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c4289ffc9aa8..bd4b5013a66d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,23 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  use-package = melpaBuild rec {
-    pname   = "use-package";
-    version = "20151112";
-    src = fetchFromGitHub {
-      owner  = "jwiegley";
-      repo   = pname;
-      rev    = "77a77c8b03044f0279e00cadd6a6d1a7ae97b01";
-      sha256 = "14v6wzqn2jhjdbr7nwqilxy9l79m1f2rdrz2c6c6pcla5yjpd1k0";
-    };
-    packageRequires = [ bind-key diminish ];
-    files = [ "use-package.el" ];
-    meta = {
-      description = "Isolate package configuration in your .emacs file";
-      license = gpl3Plus;
-    };
-  };
-
   volatile-highlights = melpaBuild rec {
     pname   = "volatile-highlights";
     version = "1.11";

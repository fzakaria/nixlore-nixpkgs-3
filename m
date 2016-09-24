From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] emacs-web-mode: 11.1.12 -> 14
Date: Sat, 24 Sep 2016 00:36:54 +0000
Message-ID: <18907.patch.130b436c9e52@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/130b436c9e524e019e9cea27be363b56b4763ee7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b7526b1c4587..2acb93540387 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,22 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  web-mode = melpaBuild rec {
-    pname   = "web-mode";
-    version = "11.1.12";
-    src = fetchFromGitHub {
-      owner  = "fxbois";
-      repo   = pname;
-      rev    = "67259f16bfaec5c006a53533b8feeba7771e1365";
-      sha256 = "16zcnwm7wnbl1xbsx7rr5rr697ax141akfx2lknwirx18vqmkijj";
-    };
-
-    meta = {
-      description = "Web template editing mode for Emacs";
-      license = gpl2;
-    };
-  };
-
   weechat = melpaBuild rec {
     pname   = "weechat.el";
     version = "0.2.2";

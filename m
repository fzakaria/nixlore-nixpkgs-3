From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] emacs-gnus: 20140501 -> builtin
Date: Sat, 24 Sep 2016 00:36:07 +0000
Message-ID: <18907.patch.1c569e0cc88e@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/1c569e0cc88e92afd75bc49aa0f33333843ae4f5
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 4c21859f72ac..3cac8f6c6072 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,24 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  gnus = melpaBuild rec {
-    pname   = "gnus";
-    version = "20140501";
-    src = fetchgit {
-      url = "http://git.gnus.org/gnus.git";
-      rev = "4228cffcb7afb77cf39678e4a8988a57753502a5";
-      sha256 = "0qd0wpxkz47irxghmdpa524c9626164p8vgqs26wlpbdwyvm64a0";
-    };
-    fileSpecs = [ "lisp/*.el" "texi/*.texi" ];
-    preBuild = ''
-      (cd lisp && make gnus-load.el)
-    '';
-    meta = {
-      description = "News and mail reader for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   go-mode = melpaBuild rec {
     pname = "go-mode";
     version = "20150817";

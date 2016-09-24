From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] emacs-bind-key: 20150321 -> 2.2
Date: Sat, 24 Sep 2016 00:35:38 +0000
Message-ID: <18907.patch.f7a21cc55627@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/f7a21cc55627b9aab5bfb5e00bbf98c0da3b1987
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index f0575c6f6d59..1aa34ea6fed6 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  bind-key = melpaBuild {
-    pname   = "bind-key";
-    version = "20150321";
-    src = fetchFromGitHub {
-      owner  = "jwiegley";
-      repo   = "use-package";
-      rev    = "77a77c8b03044f0279e00cadd6a6d1a7ae97b01";
-      sha256 = "14v6wzqn2jhjdbr7nwqilxy9l79m1f2rdrz2c6c6pcla5yjpd1k0";
-    };
-    files = [ "bind-key.el" ];
-    meta = {
-      description = "A simple way to manage personal keybindings";
-      license = gpl3Plus;
-    };
-  };
-
   browse-kill-ring = melpaBuild rec {
     pname   = "browse-kill-ring";
     version = "20140104";

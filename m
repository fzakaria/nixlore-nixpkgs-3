From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] emacs-evil: 1.2.5 -> 1.2.12
Date: Sat, 24 Sep 2016 00:35:56 +0000
Message-ID: <18907.patch.bfd41246c1f8@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/bfd41246c1f8e9256b0b7181d3c859c403640cea
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 360bc4461184..dfe0f14c2fa9 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -229,21 +229,6 @@ let
     };
   };
 
-  evil = melpaBuild {
-    pname   = "evil";
-    version = "1.2.5";
-    src = fetchhg {
-      url = "https://bitbucket.org/lyro/evil";
-      rev = "72593d8e83a3";
-      sha256 = "1pv055qlc3vawzdik29d6zbbv8fa2ygwylm04wa46qr5sj53v0i8";
-    };
-    packageRequires = [ goto-chg undo-tree ];
-    meta = {
-      description = "Extensible vi layer for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   exec-path-from-shell = melpaBuild rec {
     pname   = "exec-path-from-shell";
     version = "20141022";

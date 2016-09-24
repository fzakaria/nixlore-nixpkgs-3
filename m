From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] emacs-change-inner: 20130208 -> 20150707.844
Date: Sat, 24 Sep 2016 00:35:42 +0000
Message-ID: <18907.patch.52b6c0317420@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/52b6c03174201b588d35d54db5baf8438103f118
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 283e6689e21c..17f0a898ae11 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  change-inner = melpaBuild rec {
-    pname   = "change-inner";
-    version = "20130208";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = "6374b745ee1fd0302ad8596cdb7aca1bef33a730";
-      sha256 = "1fv8630bqbmfr56zai08f1q4dywksmghhm70084bz4vbs6rzdsbq";
-    };
-    packageRequires = [ expand-region ];
-    meta = {
-      description = "Change contents based on semantic units in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   circe = melpaBuild rec {
     pname   = "circe";
     version = "2.1";

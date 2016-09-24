From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] emacs-god-mode: 20140811 -> 20151005.925
Date: Sat, 24 Sep 2016 00:36:09 +0000
Message-ID: <18907.patch.3af24bef04fb@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/3af24bef04fbd61176f83ea56b3cbf15b50ec560
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index adc688cdcde7..fc01759c2396 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  god-mode = melpaBuild rec {
-    pname   = "god-mode";
-    version = "20140811";
-    src = fetchFromGitHub {
-      owner  = "chrisdone";
-      repo   = pname;
-      rev    = "6b7ae259a58ca1d7776aa4eca9f1092e4c0033e6";
-      sha256 = "1amr98nq82g2d3f3f5wlqm9g38j64avygnsi9rrlbfqz4f71vq7x";
-    };
-    meta = {
-      description = "A global minor mode for entering Emacs commands without modifier keys";
-      license = gpl3Plus;
-    };
-  };
-
   goto-chg = melpaBuild rec {
     pname   = "goto-chg";
     version = "1.6";

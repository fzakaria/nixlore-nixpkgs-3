From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] emacs-swiper: 0.7.0 -> 0.8.0
Date: Sat, 24 Sep 2016 00:36:47 +0000
Message-ID: <18907.patch.a899ae3cabed@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/a899ae3cabed1156bfc283197b635c7c4a278b39
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index e00e2eade7ae..4cb175c39ccc 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -337,25 +337,6 @@ let
     };
   };
 
-  swiper = melpaBuild rec {
-    pname   = "swiper";
-    version = "0.7.0";
-    src = fetchFromGitHub {
-      owner  = "abo-abo";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1kahl3h18vsjkbqvd84fb2w45s4srsiydn6jiv49vvg1yaxzxcbm";
-    };
-    fileSpecs = [ "swiper.el" "ivy.el" "colir.el" "counsel.el" ];
-    meta = {
-      description = "Overview as you search for a regex in Emacs";
-      license = gpl3Plus;
-    };
-  };
-  ivy = swiper;
-
-  #TODO: swiper-helm
-
   switch-window = melpaBuild rec {
     pname   = "switch-window";
     version = "20140919";

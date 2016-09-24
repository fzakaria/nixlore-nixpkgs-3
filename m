From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] emacs-s: 20151023 -> 1.11.0
Date: Sat, 24 Sep 2016 00:36:42 +0000
Message-ID: <18907.patch.e14b3ffd3321@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/e14b3ffd33210f03facef1af58ca3a44d69df7ae
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index efb3889a4e1b..c42095381070 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,21 +311,6 @@ let
     inherit lib;
   };
 
-  s = melpaBuild rec {
-    pname   = "s";
-    version = "20151023";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = "372e94c1a28031686d75d6c52bfbe833a118a72a";
-      sha256 = "1zn8n3mv0iscs242dbkf5vmkkizfslq5haw9z0d0g3wknq18286h";
-    };
-    meta = {
-      description = "String manipulation library for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   semi = melpaBuild rec {
     pname = "semi";
     version = "1.14.7"; # 20150203

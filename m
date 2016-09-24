From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] emacs-smart-mode-line: 2.6 -> 2.10.1
Date: Sat, 24 Sep 2016 00:36:44 +0000
Message-ID: <18907.patch.d554a56affab@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/d554a56affab71e3ca20e16ff7a919441064226c
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index f4dc739fb86b..8f8ed041ff60 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -322,22 +322,6 @@ let
     };
   };
 
-  smart-mode-line = melpaBuild rec {
-    pname   = "smart-mode-line";
-    version = "2.6";
-    src = fetchFromGitHub {
-      owner  = "Bruce-Connor";
-      repo   = pname;
-      rev    = version;
-      sha256 = "17nav2jbvbd13xzgp29x396mc617n2dh6whjk4wnyvsyv7r0s9f6";
-    };
-    packageRequires = [ dash rich-minority ];
-    meta = {
-      description = "Sexy mode-line for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   smartparens = melpaBuild rec {
     pname   = "smartparens";
     version = "20151025";

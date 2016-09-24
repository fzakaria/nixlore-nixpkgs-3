From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] emacs-smartparens: 20151025 -> 1.7.1
Date: Sat, 24 Sep 2016 00:36:45 +0000
Message-ID: <18907.patch.6199354cf6f4@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/6199354cf6f42dbefe06ebb12cb1165a33b651ac
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 8f8ed041ff60..730e4c379eac 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -322,29 +322,6 @@ let
     };
   };
 
-  smartparens = melpaBuild rec {
-    pname   = "smartparens";
-    version = "20151025";
-    src = fetchFromGitHub {
-      owner  = "Fuco1";
-      repo   = pname;
-      rev    = "85583f9570be58f17ccd68388d9d4e58234d8ae9";
-      sha256 = "1pvzcrnzvksx1rzrr19256x1qhidr2acz6yipijlfx2zfjx2gxa7";
-    };
-    packageRequires = [ dash ];
-    meta = {
-      description = "Minor mode for Emacs that deals with parens pairs";
-      longDescription = ''
-        It started as a unification effort to combine functionality of
-        several existing packages in a single, compatible and
-        extensible way to deal with parentheses, delimiters, tags and
-        the like. Some of these packages include autopair, textmate,
-        wrap-region, electric-pair-mode, paredit and others.
-      '';
-      license = gpl3Plus;
-    };
-  };
-
   smex = melpaBuild rec {
     pname = "smex";
     version = "20141210";

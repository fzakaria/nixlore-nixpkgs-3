From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] emacs-dash-functional: 2.11.0 -> 2.13.0
Date: Sat, 24 Sep 2016 00:35:46 +0000
Message-ID: <18907.patch.b690d4158049@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/b690d4158049ab85c4d6732b2b4923299ab18aaa
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9f7ddb53b4f4..e364e1f71254 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,23 +151,6 @@ let
     };
   };
 
-  dash-functional = melpaBuild rec {
-    pname = "dash-functional";
-      version = "2.11.0";
-      src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "dash.el";
-      rev    = version;
-      sha256 = "02gfrcda7gj3j5yx71dz40xylrafl4pcaj7bgfajqi9by0w2nrnx";
-    };
-    packageRequires = [ dash ];
-    files = [ "dash-functional.el" ];
-    meta = {
-      description = "Collection of useful combinators for Emacs Lisp";
-      license = gpl3Plus;
-    };
-  };
-
   diminish = melpaBuild rec {
     pname   = "diminish";
     version = "0.45";

From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] emacs-company-ghc: 0.1.10 -> 1.1.0
Date: Sat, 24 Sep 2016 00:35:45 +0000
Message-ID: <18907.patch.3f1113a22c90@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/3f1113a22c90de836d35d9544502523670c6a2db
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 3db0db4ea985..9f7ddb53b4f4 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  company-ghc = melpaBuild rec {
-    pname   = "company-ghc";
-    version = "0.1.10";
-    src = fetchFromGitHub {
-      owner  = "iquiw";
-      repo   = "company-ghc";
-      rev    = "v${version}";
-      sha256 = "0lzwmjf91fxhkknk4z9m2v6whk1fzpa7n1rspp61lwmyh5gakj3x";
-    };
-    packageRequires = [ company ghc-mod ];
-    meta = {
-      description = "Company-mode completion backend for haskell-mode via ghc-mod";
-      license = gpl3Plus;
-    };
-  };
-
   dash-functional = melpaBuild rec {
     pname = "dash-functional";
       version = "2.11.0";

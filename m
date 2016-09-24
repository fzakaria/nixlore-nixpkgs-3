From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] emacs-company: 0.8.12 -> 0.9.0
Date: Sat, 24 Sep 2016 00:35:44 +0000
Message-ID: <18907.patch.9720360a8ac6@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/9720360a8ac6c959dc71ce251fceaa3c173fa695
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 28fef93c8b9a..3db0db4ea985 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,21 +151,6 @@ let
     };
   };
 
-  company = melpaBuild rec {
-    pname   = "company";
-    version = "0.8.12";
-    src = fetchFromGitHub {
-      owner  = "company-mode";
-      repo   = "company-mode";
-      rev    = version;
-      sha256 = "08rrjfp2amgya1hswjz3vd5ja6lg2nfmm7454p0h1naz00hlmmw0";
-    };
-    meta = {
-      description = "Modular text completion framework for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   company-ghc = melpaBuild rec {
     pname   = "company-ghc";
     version = "0.1.10";

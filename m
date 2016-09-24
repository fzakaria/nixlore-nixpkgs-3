From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] emacs-circe: 2.1 -> 2.3
Date: Sat, 24 Sep 2016 00:35:43 +0000
Message-ID: <18907.patch.0245076c63ac@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/0245076c63ac0e1464f0509917a4b6928bb12a2d
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 17f0a898ae11..28fef93c8b9a 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,23 +151,6 @@ let
     };
   };
 
-  circe = melpaBuild rec {
-    pname   = "circe";
-    version = "2.1";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "0q3rv6lk37yybkbswmn4pgzca0nfhvf4h3ac395fr16k5ixybc5q";
-    };
-    packageRequires = [ lcs lui ];
-    fileSpecs = [ "circe*.el" "irc.el" "make-tls-process.el" ];
-    meta = {
-      description = "IRC client for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   company = melpaBuild rec {
     pname   = "company";
     version = "0.8.12";

From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] emacs-volatile-highlights: 1.11 -> 1.11
Date: Sat, 24 Sep 2016 00:36:52 +0000
Message-ID: <18907.patch.7c5cffd59ff3@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/7c5cffd59ff34d72448d713e3d0c6f786d2c4a16
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index bd4b5013a66d..4a1ca37ec8f7 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,21 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  volatile-highlights = melpaBuild rec {
-    pname   = "volatile-highlights";
-    version = "1.11";
-    src = fetchFromGitHub {
-      owner  = "k-talo";
-      repo   = "${pname}.el";
-      rev    = "fb2abc2d4d4051a9a6b7c8de2fe7564161f01f24";
-      sha256 = "1v0chqj5jir4685jd8ahw86g9zdmi6xd05wmzhyw20rbk924fcqf";
-    };
-    meta = {
-      description = "Brings visual feedback to some operations in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   wanderlust = melpaBuild rec {
     pname = "wanderlust";
     version = "2.15.9"; # 20150301

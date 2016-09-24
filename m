From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] emacs-smex: 20141210 -> 3.0
Date: Sat, 24 Sep 2016 00:36:46 +0000
Message-ID: <18907.patch.3d09e6ac0c6c@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/3d09e6ac0c6c6fe5b03ed40940a2c43a4b1030e3
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 730e4c379eac..e00e2eade7ae 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -322,21 +322,6 @@ let
     };
   };
 
-  smex = melpaBuild rec {
-    pname = "smex";
-    version = "20141210";
-    src = fetchFromGitHub {
-      owner  = "nonsequitur";
-      repo   = pname;
-      rev    = "aff8d4485139ac28f1c7e62912c0d0d480995831";
-      sha256 = "0017f1ji7rxad2n49dhn5g0pmw6lmw80cqk6dynszizj46xpbqfp";
-    };
-    meta = {
-      description = "M-x enhancement for Emacs build on top of Ido";
-      license = emacs.meta.license; # should be "same as Emacs"
-    };
-  };
-
   structured-haskell-mode = melpaBuild rec {
     pname = "shm";
     version = external.structured-haskell-mode.version;

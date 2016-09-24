From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] emacs-pyvenv: 1.7 -> 1.9
Date: Sat, 24 Sep 2016 00:36:36 +0000
Message-ID: <18907.patch.bcc99d39c5b5@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/bcc99d39c5b57595ae1adf8e175173fdb63074c6
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c153cda4c305..09d0d20be1a8 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,25 +311,6 @@ let
     inherit lib;
   };
 
-  pyvenv = melpaBuild rec {
-    pname = "pyvenv";
-    version = "1.7";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = pname;
-      rev    = "e4f2fa7a32cf480f34d628d8eb5b9b60374d0e8e";
-      sha256 = "1669id1p69kpq8zzldxj1p6iyz68701snn462g22k2acfzc2bfha";
-    };
-    meta = {
-      description = "Python virtual environment interface for Emacs";
-      longDescription = ''
-        This is a simple global minor mode which will replicate the changes done
-        by virtualenv activation inside Emacs.
-      '';
-      license = gpl2Plus;
-    };
-  };
-
   rainbow-delimiters = melpaBuild rec {
     pname = "rainbow-delimiters";
     version = "2.1.1";

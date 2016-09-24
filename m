From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] emacs-gntp: 0.1 -> 0.1
Date: Sat, 24 Sep 2016 00:36:06 +0000
Message-ID: <18907.patch.3ba479b64cfe@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/3ba479b64cfe201fd270415ff0659526273b2f93
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 8d823df9adbf..4c21859f72ac 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,21 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  gntp = melpaBuild rec {
-    pname = "gntp";
-    version = "0.1";
-    src = fetchFromGitHub {
-      owner = "tekai";
-      repo  = "${pname}.el";
-      rev   = "v${version}";
-      sha256 = "1nvyjjjydrimpxy4cpg90si7sr8lmldbhlcm2mx8npklp9pn5y3a";
-    };
-    meta = {
-      description = "GNTP protocol implementation for Emacs";
-      license = gpl2Plus;
-    };
-  };
-
   gnus = melpaBuild rec {
     pname   = "gnus";
     version = "20140501";

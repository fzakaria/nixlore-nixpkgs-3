From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] emacs-diminish: 0.45 -> 0.45
Date: Sat, 24 Sep 2016 00:35:47 +0000
Message-ID: <18907.patch.6eb4b395f85b@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/6eb4b395f85bf786cb79de5c02771817157450c7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index e364e1f71254..0fbd86625342 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,22 +151,6 @@ let
     };
   };
 
-  diminish = melpaBuild rec {
-    pname   = "diminish";
-    version = "0.45";
-    src = fetchFromGitHub {
-      owner  = "myrjola";
-      repo   = "${pname}.el";
-      rev    = "v${version}";
-      sha256 = "0qpgfgp8hrzz4vdifxq8h25n0a0jlzgf7aa1fpy6r0080v5rqbb6";
-    };
-    meta = {
-      description = "Diminishes the amount of space taken on the mode-line by Emacs minor modes";
-      homepage = http://www.eskimo.com/~seldon/;
-      license = gpl3Plus;
-    };
-  };
-
   elpy = melpaBuild rec {
     pname   = "elpy";
     version = external.elpy.version;

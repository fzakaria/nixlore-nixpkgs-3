From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] emacs-tracking: init at 2.3
Date: Sat, 24 Sep 2016 00:36:49 +0000
Message-ID: <18907.patch.aa03f0606695@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/aa03f0606695047ae8395b04362a4ea4bc78bc33
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7d787d7f2ee4..c4072b616e0d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,18 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  tracking = melpaBuild rec {
-    pname   = "tracking";
-    version = circe.version;
-    src     = circe.src;
-    packageRequires = [ shorten ];
-    fileSpecs = [ "tracking.el" ];
-    meta = {
-      description = "Register buffers for user review library for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   tuareg = melpaBuild rec {
     pname = "tuareg";
     version = "2.0.9";

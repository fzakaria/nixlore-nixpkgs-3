From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] wanderlust: 20150301 -> 20160912.242
Date: Sat, 24 Sep 2016 00:36:53 +0000
Message-ID: <18907.patch.8bc1f79feb15@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/8bc1f79feb15f99f4906e1a84d6b5664a598ccb7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 4a1ca37ec8f7..b7526b1c4587 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,27 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  wanderlust = melpaBuild rec {
-    pname = "wanderlust";
-    version = "2.15.9"; # 20150301
-    src = fetchFromGitHub {
-      owner  = pname;
-      repo   = pname;
-      rev    = "13fb4f6519490d4ac7138f3bcf76707654348071";
-      sha256 = "1l48xfcwkm205prspa1rns6lqfizik5gpdwmlfgyb5mabm9x53zn";
-    };
-    packageRequires = [ apel flim semi ];
-    fileSpecs = [
-      "doc/wl.texi" "doc/wl-ja.texi"
-      "elmo/*.el" "wl/*.el"
-      "etc/icons"
-    ];
-    meta = {
-      description = "E-Mail client for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
-
   web-mode = melpaBuild rec {
     pname   = "web-mode";
     version = "11.1.12";

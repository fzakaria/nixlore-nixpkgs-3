From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] emacs-helm-bibtex: 20151125 -> 2.0.0
Date: Sat, 24 Sep 2016 00:36:13 +0000
Message-ID: <18907.patch.bcbd866972e0@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/bcbd866972e00e01d53d1b6c85dd7ef2d3f6ebb5
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 5716e3c19e82..64f9dfc48813 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -284,22 +284,6 @@ let
     inherit (external.rtags) meta;
   };
 
-  helm-bibtex = melpaBuild rec {
-    pname = "helm-bibtex";
-    version = "20151125";
-    src = fetchFromGitHub {
-      owner = "tmalsburg";
-      repo = pname;
-      rev = "bfcd5064dcc7c0ac62c46985832b2a73082f96e0";
-      sha256 = "1nvc4ha9wj5j47qg7hdbv1xpjy8a8idc9vc2myl3xa33ywllwdwi";
-    };
-    packageRequires = [ dash f helm parsebib s ];
-    meta = {
-      description = "Bibliography Manager for Emacs";
-      license = gpl2;
-    };
-  };
-
   helm-swoop = melpaBuild rec {
     pname   = "helm-swoop";
     version = "20141224";

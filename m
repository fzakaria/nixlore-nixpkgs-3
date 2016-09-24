From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] emacs-request-deferred: 0.2.0 -> 0.2.0
Date: Sat, 24 Sep 2016 00:36:39 +0000
Message-ID: <18907.patch.c86f57a07bb1@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/c86f57a07bb1b496e2c262e1213e88e2ba05235a
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 2f7a1a556824..bbeae13902b7 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,16 +311,6 @@ let
     inherit lib;
   };
 
-  request-deferred = melpaBuild rec {
-    pname = "request-deferred";
-    version = request.version;
-    src = request.src;
-    packageRequires = [ request deferred ];
-    files = [ "request-deferred.el" ];
-    meta = request.meta
-        // { description = "${request.meta.description} (deferred)"; };
-  };
-
   rich-minority = melpaBuild rec {
     pname   = "rich-minority";
     version = "0.1.1";

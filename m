From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] org2jekyll: 0.1.8 -> 0.1.9
Date: Sat, 24 Sep 2016 00:36:27 +0000
Message-ID: <18907.patch.a9809f35bdf1@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/a9809f35bdf1fef117f2b7466a0dbfb3d3661723
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 949cfca46402..b3ba1cf7a84c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,23 +311,6 @@ let
     inherit lib;
   };
 
-  org2jekyll = melpaBuild rec {
-    pname   = "org2jekyll";
-    version = "0.1.8";
-    src = fetchFromGitHub {
-      owner = "ardumont";
-      repo = pname;
-      rev = "a12173b9507b3ef54dfebb5751503ba1ee93c6aa";
-      sha256 = "064kw64w9snm0lbshxn8d6yd9xvyislhg37fmhq1w7vy8lm61xvf";
-    };
-    packageRequires = [ dash-functional s deferred ];
-    files = [ "${pname}.el" ];
-    meta = {
-      description = "Blogging with org-mode and jekyll without alien yaml headers";
-      license = gpl3Plus;
-    };
-  };
-
   org-trello = melpaBuild rec {
     pname = "org-trello";
     version = "0.7.5";

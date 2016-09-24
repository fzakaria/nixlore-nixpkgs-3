From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] emacs-ag: 0.44 -> 0.47
Date: Sat, 24 Sep 2016 00:35:32 +0000
Message-ID: <18907.patch.4718d8b5dd21@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/4718d8b5dd2196598d1b4c820a1652ae4e4c9998
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d1755973ed41..7711523bc62c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -104,22 +104,6 @@ let
     };
   };
 
-  ag = melpaBuild rec {
-    pname   = "ag";
-    version = "0.44";
-    src = fetchFromGitHub {
-      owner  = "Wilfred";
-      repo   = "${pname}.el";
-      rev    = version;
-      sha256 = "19y5w9m2flp4as54q8yfngrkri3kd7fdha9pf2xjgx6ryflqx61k";
-    };
-    packageRequires = [ dash s ];
-    meta = {
-      description = "Search using ag from inside Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   elisp-ffi = melpaBuild rec {
     pname = "elisp-ffi";
     version = "1.0.0";

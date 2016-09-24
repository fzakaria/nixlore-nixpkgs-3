From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] emacs-engine-mode: 1.0.0 -> 1.0.0
Date: Sat, 24 Sep 2016 00:35:48 +0000
Message-ID: <18907.patch.6f7097c94613@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/6f7097c946132992903fb91c665cf049692ce4ea
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 0fbd86625342..a338ab855114 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -213,21 +213,6 @@ let
     };
   };
 
-  engine-mode = melpaBuild rec {
-    pname = "engine-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "hrs";
-      repo   = "engine-mode";
-      rev    = "v${version}";
-      sha256 = "1dsa3r39ip20ddbw0m9vq8z3r4ahrxvb37adyqi4mbdgyr6fq6sw";
-    };
-    meta = {
-      description = "Minor mode for defining and querying search engines through Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   epl = melpaBuild rec {
     pname   = "epl";
     version = "20140823";

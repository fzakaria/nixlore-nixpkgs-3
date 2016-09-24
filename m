From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] emacs-projectile: 0.13.0 -> 0.14.0
Date: Sat, 24 Sep 2016 00:36:32 +0000
Message-ID: <18907.patch.417ad8fdeb04@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/417ad8fdeb04f7670b2ff9b92ac86777d53c53bc
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 14f41ec0205b..9e2bd74ad505 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,22 +311,6 @@ let
     inherit lib;
   };
 
-  projectile = melpaBuild rec {
-    pname   = "projectile";
-    version = "0.13.0";
-    src = fetchFromGitHub {
-      owner  = "bbatsov";
-      repo   = pname;
-      rev    = "v${version}";
-      sha256 = "1rl6n6v9f4m7m969frx8b51a4lzfix2bxx6rfcfbh6kzhc00qnxf";
-    };
-    fileSpecs = [ "projectile.el" ];
-    packageRequires = [ dash helm pkg-info ];
-    meta = {
-      description = "A project interaction library for Emacs";
-      license = gpl3Plus;
-    };
-  };
   helm-projectile = melpaBuild rec {
     pname   = "helm-projectile";
     version = projectile.version;

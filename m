From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] emacs-flim: 20141216 -> 20160831.633
Date: Sat, 24 Sep 2016 00:35:59 +0000
Message-ID: <18907.patch.142c51ba4aaf@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/142c51ba4aafa4677d5aff6ff99eccfbf3fde69a
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d837e720939e..ed1c899411e8 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -249,22 +249,6 @@ let
     };
   };
 
-  flim = melpaBuild rec {
-    pname = "flim";
-    version = "1.14.9"; # 20141216
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "488a4d70fb4ae57bdd30dc75c2d75579894e28a2";
-      sha256 = "178fhpbyffksr4v3m8jmx4rx2vqyz23qhbyvic5afabxi6lahjfs";
-    };
-    packageRequires = [ apel ];
-    meta = {
-      description = "Email message encoding library for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
-
   ghc-mod = melpaBuild rec {
     pname = "ghc";
     version = external.ghc-mod.version;

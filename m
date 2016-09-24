From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] emacs-caml: 4.02.1 -> 20151009.845
Date: Sat, 24 Sep 2016 00:35:41 +0000
Message-ID: <18907.patch.53fd71a5ee70@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/53fd71a5ee70689a2dc7c28e90a237a2ffd8451b
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a14c19a7a87a..283e6689e21c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,23 +151,6 @@ let
     };
   };
 
-  caml = melpaBuild rec {
-    pname   = "caml";
-    version = "4.2.1"; # TODO: emacs doesn't seem to like 02 as a version component..
-    src = fetchFromGitHub {
-      owner  = "ocaml";
-      repo   = "ocaml";
-      rev    = "4.02.1";
-      sha256 = "05lms9qhcnwgi7k034kiiic58c9da22r32mpak0ahmvp5fylvjpb";
-    };
-    fileSpecs = [ "emacs/*.el" ];
-    configurePhase = "true";
-    meta = {
-      description = "OCaml code editing commands for Emacs";
-      license = gpl2Plus;
-    };
-  };
-
   change-inner = melpaBuild rec {
     pname   = "change-inner";
     version = "20130208";

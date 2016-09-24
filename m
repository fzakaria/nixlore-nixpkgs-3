From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] emacs-tuareg: 2.0.9 -> 2.0.10
Date: Sat, 24 Sep 2016 00:36:50 +0000
Message-ID: <18907.patch.f74316019d28@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/f74316019d2898796166bb58ba7709848b14d16a
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c4072b616e0d..c4289ffc9aa8 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -339,22 +339,6 @@ let
 
   tramp = callPackage ../applications/editors/emacs-modes/tramp { };
 
-  tuareg = melpaBuild rec {
-    pname = "tuareg";
-    version = "2.0.9";
-    src = fetchFromGitHub {
-      owner  = "ocaml";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0jpcjy2a77mywba2vm61knj26pgylsmv5a21cdp80q40bac4i6bb";
-    };
-    packageRequires = [ caml ];
-    meta = {
-      description = "Extension of OCaml mode for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   use-package = melpaBuild rec {
     pname   = "use-package";
     version = "20151112";

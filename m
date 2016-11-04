From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] Remove emacs stratego mode
Date: Fri, 04 Nov 2016 02:11:38 +0000
Message-ID: <20142.patch.fd8d9098cbb2@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/fd8d9098cbb2b9d6d2de4a3eac29edc6599c34f6
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build, no longer exists
---
 .../editors/emacs-modes/stratego/builder.sh            |  4 ----
 .../editors/emacs-modes/stratego/default.nix           | 10 ----------
 pkgs/top-level/all-packages.nix                        |  2 --
 3 files changed, 16 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/stratego/builder.sh
 delete mode 100644 pkgs/applications/editors/emacs-modes/stratego/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/stratego/builder.sh b/pkgs/applications/editors/emacs-modes/stratego/builder.sh
deleted file mode 100644
index 7d734ec08884..000000000000
--- a/pkgs/applications/editors/emacs-modes/stratego/builder.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/share/emacs/site-lisp
-cp $src $out/share/emacs/site-lisp/stratego.el
diff --git a/pkgs/applications/editors/emacs-modes/stratego/default.nix b/pkgs/applications/editors/emacs-modes/stratego/default.nix
deleted file mode 100644
index bb4078d2d2d1..000000000000
--- a/pkgs/applications/editors/emacs-modes/stratego/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{stdenv, fetchsvn}: 
-stdenv.mkDerivation {
-  name = "stratego-mode";
-  builder = ./builder.sh;
-  src = fetchsvn {
-    url = https://svn.strategoxt.org/repos/StrategoXT/stratego-editors/trunk/emacs/stratego.el;
-    rev = 12678;
-    sha256 = "4ab4ec587550233f29ca08b82fa0a9f7e5b33fc178348037e3ab1816bd60f538";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 693341380fba..2651abd99694 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12676,8 +12676,6 @@ in
     scalaMode1 = callPackage ../applications/editors/emacs-modes/scala-mode/v1.nix { };
     scalaMode2 = callPackage ../applications/editors/emacs-modes/scala-mode/v2.nix { };
 
-    stratego = callPackage ../applications/editors/emacs-modes/stratego { };
-
     structuredHaskellMode = haskellPackages.structured-haskell-mode;
 
     sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };

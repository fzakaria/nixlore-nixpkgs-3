From: "Kevin Quick" <kquick@godaddy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] htmlize: update source location
Date: Thu, 02 Jul 2015 22:59:34 +0000
Message-ID: <8607.patch.8d26a3c1a4f5@nixpkgs.nixlore.dev>
In-Reply-To: <8607@nixpkgs.nixlore.dev>
References: <8607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8607/commits/8d26a3c1a4f51fb5dc0208cfb7eb1e47b295e4d9
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/htmlize/builder.sh            |  4 ----
 .../editors/emacs-modes/htmlize/default.nix           | 11 ++++++++---
 2 files changed, 8 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/htmlize/builder.sh

diff --git a/pkgs/applications/editors/emacs-modes/htmlize/builder.sh b/pkgs/applications/editors/emacs-modes/htmlize/builder.sh
deleted file mode 100644
index ccbd9d8e8a7e..000000000000
--- a/pkgs/applications/editors/emacs-modes/htmlize/builder.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/share/emacs/site-lisp
-cp $src $out/share/emacs/site-lisp/htmlize.el
diff --git a/pkgs/applications/editors/emacs-modes/htmlize/default.nix b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
index 96cc4e040c4f..4faf12dfcfad 100644
--- a/pkgs/applications/editors/emacs-modes/htmlize/default.nix
+++ b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
@@ -3,13 +3,18 @@
 stdenv.mkDerivation {
   name = "htmlize-1.47";
 
-  builder = ./builder.sh;
-
   src = fetchurl {
-    url = http://fly.srk.fer.hr/~hniksic/emacs/htmlize.el.cgi;
+    url = https://raw.githubusercontent.com/emacsmirror/htmlize/master/htmlize.el;
     sha256 = "0m7lby95w9sj0xlqv39imlbp80x8ajd295cs6079jyhmryf6mr10";
   };
 
+  unpackPhase = ":;";
+    
+  installPhase = ''
+     mkdir -p $out/share/emacs/site-lisp
+     cp $src $out/share/emacs/site-lisp/htmlize.el
+  '';
+
   meta = {
     description = "Convert buffer text and decorations to HTML";
   };

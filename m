From: "Kevin Quick" <kquick@godaddy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Use release tarfile instead of current source
Date: Thu, 02 Jul 2015 22:59:35 +0000
Message-ID: <8607.patch.e5ffc7b5eac0@nixpkgs.nixlore.dev>
In-Reply-To: <8607@nixpkgs.nixlore.dev>
References: <8607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8607/commits/e5ffc7b5eac03f48c5aff59b011c284fd2c4c306
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/htmlize/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/htmlize/default.nix b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
index 4faf12dfcfad..11ecab1ade9c 100644
--- a/pkgs/applications/editors/emacs-modes/htmlize/default.nix
+++ b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
@@ -4,12 +4,10 @@ stdenv.mkDerivation {
   name = "htmlize-1.47";
 
   src = fetchurl {
-    url = https://raw.githubusercontent.com/emacsmirror/htmlize/master/htmlize.el;
-    sha256 = "0m7lby95w9sj0xlqv39imlbp80x8ajd295cs6079jyhmryf6mr10";
+    url = https://github.com/emacsmirror/htmlize/archive/release/1.47.tar.gz;
+    sha256 = "1l5idp957z4zq6az06ljb48qkfnciihdi8k347p46mdfdbh5akv0";
   };
 
-  unpackPhase = ":;";
-    
   installPhase = ''
      mkdir -p $out/share/emacs/site-lisp
      cp $src $out/share/emacs/site-lisp/htmlize.el

From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add meta attributes to emacsPackages.d
Date: Sun, 11 Jan 2015 18:02:55 +0000
Message-ID: <5711.patch.f8247edd1c27@nixpkgs.nixlore.dev>
In-Reply-To: <5711@nixpkgs.nixlore.dev>
References: <5711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5711/commits/f8247edd1c27fe8b9f3926b92a81e977db78a04e
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/d/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/d/default.nix b/pkgs/applications/editors/emacs-modes/d/default.nix
index dd3a2305efd9..28736acded2f 100644
--- a/pkgs/applications/editors/emacs-modes/d/default.nix
+++ b/pkgs/applications/editors/emacs-modes/d/default.nix
@@ -1,5 +1,6 @@
 {stdenv, fetchurl, emacs}:
 
+# Note: Don't have a version, using date as fallback.
 let version = "20150111";
 
 in stdenv.mkDerivation {
@@ -20,4 +21,12 @@ in stdenv.mkDerivation {
     install -d $out/share/emacs/site-lisp
     install *.el *.elc $out/share/emacs/site-lisp
   '';
+
+  meta = {
+    description = "Major mode for editing D code";
+    homepage = https://github.com/Emacs-D-Mode-Maintainers/Emacs-D-Mode;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.all;
+  };
+
 }

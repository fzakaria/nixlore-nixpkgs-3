From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cscope: use buildInputs emacs, not system one
Date: Sat, 17 Sep 2016 01:48:00 +0000
Message-ID: <18684.patch.1653758fb6f4@nixpkgs.nixlore.dev>
In-Reply-To: <18684@nixpkgs.nixlore.dev>
References: <18684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18684/commits/1653758fb6f44b7392a74984e9d1b393d62a9038
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation was using the emacs found in the PATH instead of the one
provided in nativeBuildInputs.
---
 pkgs/development/tools/misc/cscope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/cscope/default.nix b/pkgs/development/tools/misc/cscope/default.nix
index 4685787af5f7..bc21f311ef49 100644
--- a/pkgs/development/tools/misc/cscope/default.nix
+++ b/pkgs/development/tools/misc/cscope/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     cp "cscope-indexer" "$out/libexec/cscope"
 
     mkdir -p "$out/share/emacs/site-lisp"
-    emacs --batch --eval '(byte-compile-file "xcscope.el")'
+    ${emacs}/bin/emacs --batch --eval '(byte-compile-file "xcscope.el")'
     cp xcscope.el{,c} "$out/share/emacs/site-lisp"
   '';
 

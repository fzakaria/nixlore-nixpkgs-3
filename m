From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacspeak: set PREFIX rather than DESTDIR
Date: Sat, 23 Nov 2019 10:28:15 +0000
Message-ID: <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
In-Reply-To: <73957@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957/commits/675a89fadea8e3319f65ce013c03308cb4f6ac14
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually causes less problems w.r.t. hard-codes paths.
---
 pkgs/applications/editors/emacs-modes/emacspeak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
index 46dfec4ba27f..5bc8bbc6a90e 100644
--- a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
+++ b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
@@ -18,11 +18,11 @@ stdenv.mkDerivation rec {
   '';
 
   postBuild = ''
-    make -C servers/native-espeak "TCL_INCLUDE=${tcl}/include" "LIBPARENTDIR=/"
+    make -C servers/native-espeak PREFIX=$out "TCL_INCLUDE=${tcl}/include"
   '';
 
   postInstall = ''
-    make -C servers/native-espeak DESTDIR=${placeholder "out"} install
+    make -C servers/native-espeak PREFIX=$out install
     local d=$out/share/emacs/site-lisp/emacspeak/
     install -d -- "$d"
     cp -a .  "$d"

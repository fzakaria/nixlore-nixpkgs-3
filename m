From: "Pascal Wittmann" <PascalWittmann@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Install el files to make M-x find-function work.
Date: Mon, 31 Mar 2014 15:45:43 +0000
Message-ID: <2083.patch.5ce40553b0b1@nixpkgs.nixlore.dev>
In-Reply-To: <2083@nixpkgs.nixlore.dev>
References: <2083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2083/commits/5ce40553b0b1ae528ce7d460c5e2a611a3a80058
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/structured-haskell-mode/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix b/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
index 25055df8ea35..a3f4b287cd0b 100644
--- a/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
+++ b/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
@@ -11,7 +11,7 @@ cabal.mkDerivation (self: {
   postInstall = ''
     emacs -L elisp --batch -f batch-byte-compile "elisp/"*.el
     install -d $out/share/emacs/site-lisp
-    install "elisp/"*.elc $out/share/emacs/site-lisp
+    install "elisp/"*.el"elisp/"*.elc $out/share/emacs/site-lisp
   '';
   meta = {
     homepage = "https://github.com/chrisdone/structured-haskell-mode";

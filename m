From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/47] Start emacs with -Q
Date: Sat, 22 Jun 2013 00:04:39 +0000
Message-ID: <664.patch.db1099db7b1e@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/db1099db7b1e2b3a3615adaf8d149e198c3cca5e
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 61955bf735fd..7e787f48a718 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation ({
     runHook preBuild
 
     mkdir -pv $out/share/emacs/elpa/
-    ${emacs}/bin/emacs --batch --eval '
+    ${emacs}/bin/emacs --batch -Q --eval '
       (progn
         (setq debug-on-error t)
         (load "'${emacs}/share/emacs/site-lisp/site-start.el'")

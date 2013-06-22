From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/47] Add workaround for non-terminating Emacs because of an error in the Hook.
Date: Sat, 22 Jun 2013 00:04:41 +0000
Message-ID: <664.patch.2405d8e32bb5@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/2405d8e32bb5177eacad3f937f8507c53c257716
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../emacs-modes/package-el/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 7e787f48a718..59b0a292f7ee 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -24,13 +24,18 @@ stdenv.mkDerivation ({
 
     mkdir -pv $out/share/emacs/elpa/
     ${emacs}/bin/emacs --batch -Q --eval '
-      (progn
-        (setq debug-on-error t)
-        (load "'${emacs}/share/emacs/site-lisp/site-start.el'")
-        (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
-        (require (quote package))
-        (package-initialize)
-        (package-install-file "./${packageFile}"))'
+      (condition-case err
+        (progn
+          (setq debug-on-error t)
+          (load "'${emacs}/share/emacs/site-lisp/site-start.el'")
+          (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
+          (require (quote package))
+          (package-initialize)
+          (package-install-file "./${packageFile}"))
+        (error (progn
+                 (message "ERROR: %s" (error-message-string err))
+                 (setq kill-emacs-hook nil)
+                 (kill-emacs 1))))'
     rm ./${packageFile}
 
     runHook postBuild

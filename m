From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/47] Make buildEmacsPackage even more robust.
Date: Sat, 22 Jun 2013 00:04:42 +0000
Message-ID: <664.patch.05dfee8e7aa9@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/05dfee8e7aa982c2c6db54d0be4ae85fedc4fc41
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 59b0a292f7ee..6d4cca8c0a45 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -31,7 +31,8 @@ stdenv.mkDerivation ({
           (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
           (require (quote package))
           (package-initialize)
-          (package-install-file "./${packageFile}"))
+          (package-install-file "./${packageFile}")
+          (setq kill-emacs-hook nil))
         (error (progn
                  (message "ERROR: %s" (error-message-string err))
                  (setq kill-emacs-hook nil)

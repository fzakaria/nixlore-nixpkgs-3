From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] buildEmacsPackage: Re-throw error for nice display in Hydra.
Date: Sat, 22 Jun 2013 00:04:43 +0000
Message-ID: <664.patch.3d257565a982@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/3d257565a982c70a28f0583e8e9c7abe9701b0f8
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 6d4cca8c0a45..0d945a784ae0 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -34,9 +34,8 @@ stdenv.mkDerivation ({
           (package-install-file "./${packageFile}")
           (setq kill-emacs-hook nil))
         (error (progn
-                 (message "ERROR: %s" (error-message-string err))
                  (setq kill-emacs-hook nil)
-                 (kill-emacs 1))))'
+                 (error (error-message-string err)))))'
     rm ./${packageFile}
 
     runHook postBuild

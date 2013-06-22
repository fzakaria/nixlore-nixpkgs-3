From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/47] Fix Emacs' site-start file.
Date: Sat, 22 Jun 2013 00:04:48 +0000
Message-ID: <664.patch.ae3d3e8fcd39@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/ae3d3e8fcd39c2dae58c6d173916aa2895965c55
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-24/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index bbd424f2a8d0..0e7394918324 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     ;; Add profile directories load-path
     (setq load-path
           (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
-                                   nix-profiles))
+                           (split-string (getenv "NIX_PROFILES"))))
                   load-path))
     ;; Add profile directories to package-directory-list for package.el
     (eval-after-load 'package

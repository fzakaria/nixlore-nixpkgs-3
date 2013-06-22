From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/47] Replace dots in attribute names with underscores.
Date: Sat, 22 Jun 2013 00:04:57 +0000
Message-ID: <664.patch.fd126913ae92@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/fd126913ae9220af5150934fe764fdce3126afe7
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 maintainers/scripts/generate-emacs-packages.el | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index 203cf10078bc..b08a84128d20 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -31,7 +31,11 @@
           (cl-case (package-desc-kind package-spec) (tar ".tar")  (single ".el"))))
 
 (defun nix-normalize-package-name (package-name)
-  (intern (replace-regexp-in-string "+" "-plus" (symbol-name package-name))))
+  (intern (replace-regexp-in-string
+           "\\+" "-plus"
+           (replace-regexp-in-string
+            "\\." "_"
+            (symbol-name package-name)))))
 
 (defun nix-make-deps-string (deps available-packages)
   (concat

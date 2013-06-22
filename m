From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/47] Be smarter about which packages to include/exclude.
Date: Sat, 22 Jun 2013 00:04:45 +0000
Message-ID: <664.patch.c7a5e97c1bb1@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/c7a5e97c1bb1a25edb7447930211f1e5509ddf84
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../scripts/generate-emacs-packages.el        | 47 +++++++++++++------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index bfb8c29cc38a..998df224d438 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -33,17 +33,27 @@
 (defun nix-normalize-package-name (package-name)
   (intern (replace-regexp-in-string "+" "-plus" (symbol-name package-name))))
 
-(defun nix-make-deps-string (deps)
-  (concat "[ " (if deps (cl-reduce (lambda (a b)
-                                     (concat a " " b))
-                                   (mapcar (lambda (d)
-                                             (unless (memq (car d) nix-emacs-included-packages)
-                                               (symbol-name
-                                                (nix-normalize-package-name
-                                                 (car d)))))
-                                           deps))
-                 "")
-          " ]"))
+(defun nix-make-deps-string (deps available-packages)
+  (concat
+   "[ "
+   (if deps
+       (cl-reduce
+        (lambda (a b)
+          (concat a " " b))
+        (mapcar (lambda (d)
+                  (let ((in-emacs? (memq (car d) nix-emacs-included-packages)))
+                    ;; We want to add packages to `deps' if it's NOT
+                    ;; shipped with Emacs OR if it's in Emacs AND
+                    ;; there's a (possible newer) version of the
+                    ;; package available in a repository.
+                    (when (or (not in-emacs?)
+                              (and in-emacs? (memq (car d) available-packages)))
+                      (symbol-name
+                       (nix-normalize-package-name
+                        (car d))))))
+                deps))
+     "")
+   " ]"))
 
 (defun nix-prefetch-packages (base-url filenames)
   (let ((tmpdir "/tmp/nix-emacs-packages/"))
@@ -68,9 +78,14 @@
     (when (= (length sha256) 52)
       sha256)))
 
-(defun nix-generate-package-expression (name package-spec base-url)
+(defun nix-generate-package-expression (name
+                                        package-spec
+                                        base-url
+                                        available-packages)
   (let* ((url (nix-make-package-url base-url name package-spec))
-         (sha256 (nix-get-sha256 (nix-make-package-url "file:///tmp/nix-emacs-packages/" name package-spec))))
+         (sha256 (nix-get-sha256 (nix-make-package-url
+                                  "file:///tmp/nix-emacs-packages/"
+                                  name package-spec))))
     (format
      "
   # %s
@@ -90,7 +105,8 @@
      (package-version-join (package-desc-vers package-spec))
      url
      sha256
-     (nix-make-deps-string (package-desc-reqs package-spec)))))
+     (nix-make-deps-string (package-desc-reqs package-spec)
+                           available-packages))))
 
 
 (defun nix-remove-duplicate-packages (package-list)
@@ -134,7 +150,8 @@
           (with-current-buffer out-buffer
             (insert (nix-generate-package-expression
                      (car p) (cdr p)
-                     (aref (cdr p) 4)))))
+                     (aref (cdr p) 4)
+                     (mapcar 'car packages)))))
         (insert "}")
         (let ((coding-system-for-write 'utf-8-emacs))
           (write-file "../../pkgs/top-level/emacs-packages-generated.nix"))))))

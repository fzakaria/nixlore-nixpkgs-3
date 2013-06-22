From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/47] generate-emacs-packages: Add env-var to set cache-dir.
Date: Sat, 22 Jun 2013 00:05:13 +0000
Message-ID: <664.patch.600698b3d0c6@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/600698b3d0c6aa0bf18479048f5aaa6bd36d72cb
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll use this to provide a mirror for old Emacs packages which.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../scripts/generate-emacs-packages.el        | 28 ++++++++++---------
 .../scripts/generate-emacs-packages.sh        |  5 ++++
 2 files changed, 20 insertions(+), 13 deletions(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index cea1f2614917..c9829f2bf91d 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -16,6 +16,9 @@
     ;; ("org" . "http://orgmode.org/elpa/")
     ))
 
+(defvar tmpdir (or (concat (getenv "NIX_EMACS_PACKAGE_CACHE_DIR") "/")
+                   "/tmp/nix-emacs-packages/"))
+
 (require 'finder-inf)
 (defconst nix-emacs-included-packages
   (append (mapcar 'car package--builtins)
@@ -60,18 +63,17 @@
    " ]"))
 
 (defun nix-prefetch-packages (base-url filenames)
-  (let ((tmpdir "/tmp/nix-emacs-packages/"))
-    (ignore-errors (mkdir tmpdir))
-    (list tmpdir
-          (mapcar (lambda (filename)
-                    (let ((out (concat tmpdir filename))
-                          (location (concat base-url filename)))
-                      (if (file-regular-p out)
-                          out
-                        (when (url-copy-file location out)
-                          (message "Prefetching package from %s" location)
-                          filename))))
-                  filenames))))
+  (ignore-errors (mkdir tmpdir))
+  (list tmpdir
+        (mapcar (lambda (filename)
+                  (let ((out (concat tmpdir filename))
+                        (location (concat base-url filename)))
+                    (if (file-regular-p out)
+                        out
+                      (when (url-copy-file location out)
+                        (message "Prefetching package from %s" location)
+                        filename))))
+                filenames)))
 
 (defun nix-get-sha256 (url)
   (message "Getting sha256 of %s" url)
@@ -91,7 +93,7 @@
                                         available-packages)
   (let* ((url (nix-make-package-url base-url name package-spec))
          (sha256 (nix-get-sha256 (nix-make-package-url
-                                  "file:///tmp/nix-emacs-packages/"
+                                  (concat "file://" tmpdir)
                                   name package-spec)))
          (repository-name (car (nix-archive-from-url base-url))))
     (format
diff --git a/maintainers/scripts/generate-emacs-packages.sh b/maintainers/scripts/generate-emacs-packages.sh
index ef87b78df1e9..768607c2fcad 100755
--- a/maintainers/scripts/generate-emacs-packages.sh
+++ b/maintainers/scripts/generate-emacs-packages.sh
@@ -4,6 +4,11 @@ DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
 
 OUTPUT="../../pkgs/top-level/emacs-packages-generated.nix"
 
+if [ -z "$NIX_EMACS_PACKAGE_CACHE_DIR" ]
+then
+  export NIX_EMACS_PACKAGE_CACHE_DIR="/tmp/"
+fi
+
 pushd $DIR
 emacs --batch \
       --load "$DIR/generate-emacs-packages.el" \

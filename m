From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] melpaBuild: don't download dependencies
Date: Fri, 15 Jan 2016 23:02:22 +0000
Message-ID: <12410.patch.cd54d7af4712@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410/commits/cd54d7af471213736b989fcc16192f779ff13873
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop package.el from trying to download dependencies. It wouldn't work
anyway.
---
 pkgs/build-support/emacs/melpa2nix.el | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/melpa2nix.el b/pkgs/build-support/emacs/melpa2nix.el
index ea5b1390ad8c..fb35fc681257 100644
--- a/pkgs/build-support/emacs/melpa2nix.el
+++ b/pkgs/build-support/emacs/melpa2nix.el
@@ -12,7 +12,7 @@
   (pcase command-line-args-left
     (`(,archive ,elpa)
      (progn (setq package-user-dir elpa)
-            (package-install-file archive)))))
+            (melpa2nix-install-file archive)))))
 
 (defun melpa2nix-build-package ()
   (if (not noninteractive)
@@ -48,3 +48,20 @@
                             (time-to-seconds (time-since start-time))
                             (current-time-string))
       (princ (format "%s\n" archive-file)))))
+
+(defun melpa2nix-install-from-buffer ()
+  "Install a package from the current buffer."
+  (let ((pkg-desc (if (derived-mode-p 'tar-mode)
+                      (package-tar-file-info)
+                    (package-buffer-info))))
+    ;; Install the package itself.
+    (package-unpack pkg-desc)
+    pkg-desc))
+
+(defun melpa2nix-install-file (file)
+  "Install a package from a file.
+The file can either be a tar file or an Emacs Lisp file."
+  (with-temp-buffer
+    (insert-file-contents-literally file)
+    (when (string-match "\\.tar\\'" file) (tar-mode))
+    (melpa2nix-install-from-buffer)))

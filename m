From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Emacs now can access all NixOS info files
Date: Fri, 26 Jun 2015 11:49:24 +0000
Message-ID: <8519.patch.61ffbf2b14a2@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519/commits/61ffbf2b14a297989442131b088b3e060fd25ced
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch applies the same trick as in
<nixpkgs>/nixos/modules/programs/info.nix to get a global `dir` file on
NixOS.
---
 .../applications/editors/emacs-24/site-start.el | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/emacs-24/site-start.el b/pkgs/applications/editors/emacs-24/site-start.el
index 023d6412ed84..812f425ba00f 100644
--- a/pkgs/applications/editors/emacs-24/site-start.el
+++ b/pkgs/applications/editors/emacs-24/site-start.el
@@ -11,6 +11,23 @@
                                   (split-string (or (getenv "NIX_PROFILES") ""))))
                  woman-manpath)))
 
+;;; Generate a global 'dir' file out of the paths in INFOPATH. This is
+;;; equivalent to what is done in
+;;; <nixpkgs>/nixos/modules/programs/info.nix.
+(eval-after-load 'info
+  '(progn
+     ;; Emacs relies on the INFOPATH ending in `path-separator' to add
+     ;; `Info-default-directory-list' to the list of info paths.
+     (unless (string-match ":$" (getenv "INFOPATH"))
+       (setenv "INFOPATH" (concat (getenv "INFOPATH") ":")))
+     (info-initialize)
+     (let* ((tmp-directory (make-temp-file "emacs-info-dir" t))
+            (dir-file (expand-file-name "dir" tmp-directory)))
+       (dolist (path Info-directory-list)
+         (dolist (info-file (directory-files path t "\.info$" t))
+           (call-process "install-info" nil nil nil info-file dir-file)))
+       (add-to-list 'Info-directory-list tmp-directory))))
+
 ;; Make tramp work for remote NixOS machines
 ;;; NOTE: You might want to add 
 (eval-after-load 'tramp

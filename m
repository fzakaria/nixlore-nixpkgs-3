From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/47] generate-emacs-package.sh: Make file location configurable.
Date: Sat, 22 Jun 2013 00:05:05 +0000
Message-ID: <664.patch.fd7e5d89137a@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/fd7e5d89137a303b522ef79bd7e9a20460c4b881
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 maintainers/scripts/generate-emacs-packages.el | 5 +++--
 maintainers/scripts/generate-emacs-packages.sh | 6 +++++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index b08a84128d20..08dd2cd2ccb4 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -126,8 +126,9 @@
         (setq lst (cons p lst))))
     lst))
 
-(defun nix-generate-emacs-packages (&optional write-files)
+(defun nix-generate-emacs-packages (filename)
   (setq package-archives nix-package-repositories)
+  (message "Generating emacs packages to %s" filename)
   (let ((out-buffer (get-buffer-create "generated-emacs-packages.nix")))
     (with-current-buffer out-buffer
       ;; Insert preamble and nix-lambda, 
@@ -158,4 +159,4 @@
                      (mapcar 'car packages)))))
         (insert "}")
         (let ((coding-system-for-write 'utf-8-emacs))
-          (write-file "../../pkgs/top-level/emacs-packages-generated.nix"))))))
+          (write-file filename))))))
diff --git a/maintainers/scripts/generate-emacs-packages.sh b/maintainers/scripts/generate-emacs-packages.sh
index 8ec8aebea374..ef87b78df1e9 100755
--- a/maintainers/scripts/generate-emacs-packages.sh
+++ b/maintainers/scripts/generate-emacs-packages.sh
@@ -2,6 +2,10 @@
 
 DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
 
+OUTPUT="../../pkgs/top-level/emacs-packages-generated.nix"
+
 pushd $DIR
-emacs --batch --load "$DIR/generate-emacs-packages.el" --eval '(nix-generate-emacs-packages)'
+emacs --batch \
+      --load "$DIR/generate-emacs-packages.el" \
+      --eval "(nix-generate-emacs-packages \"${OUTPUT}\")"
 popd

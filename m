From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/47] generated-emacs-packages: Fix package dir env-var usage.
Date: Sat, 22 Jun 2013 00:05:14 +0000
Message-ID: <664.patch.cefc0bc3dcd2@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/cefc0bc3dcd2293f99553ac6cd0228fdbdb2c1b6
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 maintainers/scripts/generate-emacs-packages.el | 5 +++--
 maintainers/scripts/generate-emacs-packages.sh | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index c9829f2bf91d..9ff27e643a23 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -16,8 +16,9 @@
     ;; ("org" . "http://orgmode.org/elpa/")
     ))
 
-(defvar tmpdir (or (concat (getenv "NIX_EMACS_PACKAGE_CACHE_DIR") "/")
-                   "/tmp/nix-emacs-packages/"))
+(defvar tmpdir (concat (or (getenv "NIX_EMACS_PACKAGE_CACHE_DIR")
+                           "/tmp/nix-emacs-packages/")
+                       ""))
 
 (require 'finder-inf)
 (defconst nix-emacs-included-packages
diff --git a/maintainers/scripts/generate-emacs-packages.sh b/maintainers/scripts/generate-emacs-packages.sh
index 768607c2fcad..1df06899be3e 100755
--- a/maintainers/scripts/generate-emacs-packages.sh
+++ b/maintainers/scripts/generate-emacs-packages.sh
@@ -6,7 +6,7 @@ OUTPUT="../../pkgs/top-level/emacs-packages-generated.nix"
 
 if [ -z "$NIX_EMACS_PACKAGE_CACHE_DIR" ]
 then
-  export NIX_EMACS_PACKAGE_CACHE_DIR="/tmp/"
+  export NIX_EMACS_PACKAGE_CACHE_DIR="/tmp/nix-emacs-packages/"
 fi
 
 pushd $DIR

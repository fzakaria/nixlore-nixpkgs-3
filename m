From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/47] Generate meta.description for emacs packages.
Date: Sat, 22 Jun 2013 00:04:54 +0000
Message-ID: <664.patch.ca37384a89be@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/ca37384a89bef16f6203327a6e0c29be7958abf8
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 maintainers/scripts/generate-emacs-packages.el              | 6 +++---
 .../applications/editors/emacs-modes/package-el/default.nix | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
index 998df224d438..203cf10078bc 100644
--- a/maintainers/scripts/generate-emacs-packages.el
+++ b/maintainers/scripts/generate-emacs-packages.el
@@ -88,7 +88,6 @@
                                   name package-spec))))
     (format
      "
-  # %s
   %s = buildEmacsPackage {
     name = \"%s-%s\";
     src = fetchurl {
@@ -97,16 +96,17 @@
     };
 
     deps = %s;
+    description = \"%s\";
   };
 "
-     (package-desc-doc package-spec)
      (symbol-name (nix-normalize-package-name name))
      (symbol-name (nix-normalize-package-name name))
      (package-version-join (package-desc-vers package-spec))
      url
      sha256
      (nix-make-deps-string (package-desc-reqs package-spec)
-                           available-packages))))
+                           available-packages)
+     (replace-regexp-in-string "\"" "'" (package-desc-doc package-spec)))))
 
 
 (defun nix-remove-duplicate-packages (package-list)
diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 46046301e02d..b9f255e762ff 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -80,4 +80,6 @@ stdenv.mkDerivation ({
         (ert-run-tests-batch-and-exit)
       ''}'
   '';
-} )
+
+  meta.description = if hasAttr "description" args then args.description else null;
+})

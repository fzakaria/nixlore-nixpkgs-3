From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] Add propagatedUserEnvPkgs and try to run ert tests.
Date: Sat, 22 Jun 2013 00:04:47 +0000
Message-ID: <664.patch.bd80ae6cdb84@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/bd80ae6cdb844c68164de4d3cbfbdab89a476270
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../emacs-modes/package-el/default.nix        | 59 +++++++++++++------
 1 file changed, 40 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 0d945a784ae0..31f1d9fe507d 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -11,8 +11,36 @@ let
   packageFile = if packageElSupported
     then concatStringsSep "." [name (last (splitString "." src.name))]
     else "";
+  emacsInitialization = cmds: ''
+     (condition-case err
+        (progn
+          (setq debug-on-error t)
+          (load "'${emacs}/share/emacs/site-lisp/site-start.el'")
+          (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
+          (require (quote package))
+          (package-initialize)
+          ${cmds}
+          (setq kill-emacs-hook nil))
+        (error (progn
+                 (setq kill-emacs-hook nil)
+                 (error (error-message-string err)))))
+  '';
 in
 stdenv.mkDerivation ({
+  name = args.name;
+
+  # Run the emacs setup hook when this package is a build input
+  propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ deps ++ [ emacs ];
+
+  # The user wants the package and it's dependencies in his profile.
+  # TODO: Should we automatically add emacs too?
+  propagatedUserEnvPkgs = (args.propagatedUserEnvPkgs or []) ++ deps;
+
+  # Make buildEmacsPackage Package useful with --run-env
+  buildInputs = (args.buildInputs or []) ++ deps;
+
+  phases = [ "unpackPhase" "buildPhase" "installPhase" "fixupPhase" "testPhase" ];
+
   unpackPhase = ''
     # This is actually a hack. package.el needs the correct filename,
     # not a nix-store filename.
@@ -23,20 +51,9 @@ stdenv.mkDerivation ({
     runHook preBuild
 
     mkdir -pv $out/share/emacs/elpa/
-    ${emacs}/bin/emacs --batch -Q --eval '
-      (condition-case err
-        (progn
-          (setq debug-on-error t)
-          (load "'${emacs}/share/emacs/site-lisp/site-start.el'")
-          (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
-          (require (quote package))
-          (package-initialize)
-          (package-install-file "./${packageFile}")
-          (setq kill-emacs-hook nil))
-        (error (progn
-                 (setq kill-emacs-hook nil)
-                 (error (error-message-string err)))))'
-    rm ./${packageFile}
+    ${emacs}/bin/emacs --batch --eval \ '
+      ${emacsInitialization ''(package-install-file "./${packageFile}")''};
+      '
 
     runHook postBuild
   '';
@@ -49,10 +66,14 @@ stdenv.mkDerivation ({
 
   preFixup = ''
   '';
-} // args // {
-  # Run the emacs setup hook when this package is a build input
-  propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ [ emacs ];
 
-  # # Make buildEmacsPackage Package useful with --run-env
-  buildInputs = (args.buildInputs or []) ++ deps;
+  testPhase = ''
+    ${emacs}/bin/emacs --batch '
+      ${emacsInitialization ''
+        ;; Load any file where name contains test
+        (cl-dolist (f (directory-files "." (quote full-path) "test.*\\.el"))
+          (load-file f))
+        (ert-run-tests-batch-and-exit)
+      ''}'
+  '';
 } )

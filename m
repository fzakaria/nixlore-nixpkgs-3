From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacs24: use substituteAll for exec-path in site-start.el
Date: Mon, 18 May 2015 18:22:09 +0000
Message-ID: <7892.patch.a236091f7fee@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892/commits/a236091f7fee0df9621b3a5fb42a2e3847dc95df
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-24/default.nix   | 16 +++-------------
 pkgs/applications/editors/emacs-24/site-start.el |  3 +++
 2 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index b0d4c34c8db1..513a73e904f0 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -26,17 +26,7 @@ let
      ]) ++ [
        aspell
      ]);
-  addSiteLisp = lib.optionalString
-    (0 < (lib.length addExecPath))
-    ''
-      ;; Where to find additional programs on NixOS
-      (setq exec-path (append exec-path '(
-        ${lib.strings.concatMapStringsSep "\n"
-          (p: ''"${p}/bin"'') addExecPath})))
-    '';
-in
-
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "emacs-24.5";
 
   builder = ./builder.sh;
@@ -69,10 +59,10 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && withX)
     "-I${cairo}/include/cairo";
 
-  inherit addSiteLisp;
+  nixExecPath = map (p: ''"${p}/bin"'') addExecPath;
   postInstall = ''
     mkdir -p $out/share/emacs/site-lisp/
-    echo "$addSiteLisp" | cat ${./site-start.el} - > $out/share/emacs/site-lisp/site-start.el
+    substituteAll ${./site-start.el} $out/share/emacs/site-lisp/site-start.el
   '';
 
   doCheck = true;
diff --git a/pkgs/applications/editors/emacs-24/site-start.el b/pkgs/applications/editors/emacs-24/site-start.el
index 023d6412ed84..4beb44453ddc 100644
--- a/pkgs/applications/editors/emacs-24/site-start.el
+++ b/pkgs/applications/editors/emacs-24/site-start.el
@@ -15,3 +15,6 @@
 ;;; NOTE: You might want to add 
 (eval-after-load 'tramp
   '(add-to-list 'tramp-remote-path "/run/current-system/sw/bin"))
+
+;; Path for executables, that emacs shells out to
+(setq exec-path (append exec-path '(@nixExecPath@)))

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] man-pages: use resholve for scripts
Date: Fri, 01 Jan 2027 23:55:35 +0000
Message-ID: <610364.patch.7a92404c176b@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/7a92404c176b82662b192df1ade8973e71cf9622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 85 ++++++++++++++++++++++++---
 1 file changed, 78 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 4ebcddbd6c43..6934244305c3 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -1,13 +1,21 @@
 {
   lib,
   stdenv,
+  resholve,
   fetchurl,
+  bash,
+  coreutils,
+  diffutils,
   directoryListingUpdater,
-  gawk,
+  findutils,
+  git,
+  gnugrep,
+  gnused,
   groff,
   man,
-  pcre2,
   nixosTests,
+  pcre2,
+  xdg-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,11 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '.so man7/groff_man.7' '.so ${lib.getMan groff}/share/man/man7/groff_man.7'
   '';
 
-  nativeInstallCheckInputs = [
-    gawk
-    man
-    pcre2
-  ];
+  nativeInstallCheckInputs = [ man ];
 
   dontBuild = true;
   enableParallelInstalling = true;
@@ -63,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
     export DISTDATE="$(date --utc --date="@$SOURCE_DATE_EPOCH")"
   '';
 
+  preFixup = lib.concatStringsSep "\n" (
+    map (resholve.phraseSolution "man-pages-resholved") finalAttrs.passthru.solutions
+  );
+
   installCheckPhase = ''
     runHook preInstallCheck
 
@@ -79,6 +87,69 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = directoryListingUpdater {
       url = "https://www.kernel.org/pub/linux/docs/man-pages/";
     };
+    solutions = [
+      {
+        scripts = [
+          "bin/diffman-git"
+          "bin/git-bisect-rebase--callback"
+          "bin/git-bisect-rebase--continue"
+          "bin/git-bisect-rebase--iteration"
+          "bin/git-bisect-rebase"
+          "bin/lman"
+          "bin/mansect"
+          "bin/mansectf"
+          "bin/pdfman"
+          "bin/sortman"
+        ];
+        interpreter = lib.getExe bash;
+        inputs = [
+          "bin"
+          bash
+          coreutils
+          diffutils
+          findutils
+          findutils
+          git
+          gnugrep
+          gnused
+          groff
+          man
+          pcre2
+          xdg-utils
+        ];
+        execer = [
+          "cannot:${lib.getExe git}"
+          "cannot:${lib.getExe' diffutils "diff"}"
+          "cannot:${lib.getExe' pcre2 "pcre2grep"}"
+          "cannot:${lib.getExe' xdg-utils "xdg-open"}"
+          "cannot:bin/git-bisect-rebase--continue"
+          "cannot:bin/git-bisect-rebase--iteration"
+          "cannot:bin/lman"
+          "cannot:bin/mansect"
+          "cannot:bin/sortman"
+        ];
+      }
+
+      {
+        # grepc_c and grepc_mk aren't parsable by resholve/oil.
+        # Fortunately, they don't have any external dependencies.
+        scripts = [ "bin/grepc" ];
+        interpreter = lib.getExe bash;
+        inputs = [
+          bash
+          coreutils
+          findutils
+          gnugrep
+          pcre2
+        ];
+        keep = {
+          "$x" = true;
+        };
+        execer = [
+          "cannot:${lib.getExe' pcre2 "pcre2grep"}"
+        ];
+      }
+    ];
   };
 
   meta = {

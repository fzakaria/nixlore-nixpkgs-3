From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pharo6 fixes
Date: Thu, 20 Apr 2017 12:47:03 +0000
Message-ID: <25058.patch.481936b402e2@nixpkgs.nixlore.dev>
In-Reply-To: <25058@nixpkgs.nixlore.dev>
References: <25058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25058/commits/481936b402e2ddc04a3a2b8f67a3547c106c0d30
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/images/build-image.nix | 22 +++++++++----------
 pkgs/development/pharo/wrapper/pharo-vm.sh    | 11 ++++------
 2 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/pharo/images/build-image.nix b/pkgs/development/pharo/images/build-image.nix
index d56db9c5482f..6ad244c7679f 100644
--- a/pkgs/development/pharo/images/build-image.nix
+++ b/pkgs/development/pharo/images/build-image.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, bash, pharo-vm, unzip, makeDesktopItem, ... }:
+{ stdenv, fetchurl, bash, pharo-vm, unzip, makeDesktopItem, xvfb_run, ... }:
 
 basename: version: url: sha256:
 
@@ -18,19 +18,19 @@ stdenv.mkDerivation rec {
     categories = "Development";
   };
   sourceRoot = ".";
-  buildInputs = [ bash pharo-vm unzip ];
+  buildInputs = [ bash pharo-vm unzip xvfb_run ];
 
   # Create script to run the image.
   # Copies into a read/write directory first. Seems to be needed.
   buildPhase = ''
     cat > run.sh <<EOF
     #!${bash}/bin/bash
-    tempdir=\$(mktemp -d)
-    function cleanup { rm -rf \$tempdir; }
-    trap cleanup EXIT
-    cp $out/share/pharo-image/* \$tempdir
-    chmod u+w \$tempdir/*.changes
-    exec ${pharo-vm}/bin/pharo-vm \$tempdir/*.image "\$@"
+    prefix=\$(mktemp -u -p \$(pwd) -t "${name}-XXXXXXXX")
+    trap "rm -f \$prefix.image \$prefix.changes" EXIT TERM INT HUP QUIT CHLD
+    cp $out/share/pharo-image/*.image \$prefix.image
+    cp $out/share/pharo-image/*.changes \$prefix.changes
+    chmod u+w \$prefix.changes
+    ${pharo-vm}/bin/pharo-vm \$prefix.image "\$@"
     EOF
   '';
 
@@ -45,13 +45,13 @@ stdenv.mkDerivation rec {
     cp *.image *.changes $out/share/pharo-image/
   '';
 
-#  doInstallCheck = true;
+  doInstallCheck = true;
   installCheckPhase = ''
     (set +e
      export HOME=.
      echo "starting image to check for crash..."
-     timeout 3 $out/bin/${executable-name} -nodisplay --no-quit eval 'true'
-     test "$?" == 123 && echo "ok")
+     xvfb-run timeout 3 $out/bin/${executable-name}
+     test "$?" == 124 && echo -e "OK.")
   '';
 }
 
diff --git a/pkgs/development/pharo/wrapper/pharo-vm.sh b/pkgs/development/pharo/wrapper/pharo-vm.sh
index e182e0b61575..65e4775b135b 100644
--- a/pkgs/development/pharo/wrapper/pharo-vm.sh
+++ b/pkgs/development/pharo/wrapper/pharo-vm.sh
@@ -10,13 +10,13 @@
 PATH=$PATH:@file@/bin
 
 # Search for the image filename in the command line arguments
-for arg in $*; do
+for arg in $* $SQUEAK_IMAGE; do
     case ${arg} in
         -*) # ignore
         ;;
         *) # either an option argument or the image name
-            if test -f ${arg}; then
-                magic=$(file -b -m @magic@ "$arg")
+            if test -e ${arg}; then
+                magic=$(file -L -b -m @magic@ "$arg")
                 case "$magic" in
                     "Smalltalk image V3 32b"*)
                         image=${arg}
@@ -40,9 +40,6 @@ for arg in $*; do
     esac
 done
 
-# Extra arguments to pass to the VM
-args=""
-
 # Print a message to explain our DWIM'ery.
 if [ -n "$image" ]; then
     echo "using VM selected by image type."
@@ -56,5 +53,5 @@ fi
 
 # Run the VM
 set -f
-exec -- ${vm} $args "$@"
+exec -- ${vm} $@
 

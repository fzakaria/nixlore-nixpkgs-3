From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appimageTools: clean appimage-exec.sh options
Date: Tue, 10 Mar 2020 17:55:55 +0000
Message-ID: <82266.patch.fdfcc8baaa4a@nixpkgs.nixlore.dev>
In-Reply-To: <82266@nixpkgs.nixlore.dev>
References: <82266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82266/commits/fdfcc8baaa4a2f8982bb8834f4c2db5e0cff0d65
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/appimage-exec.sh | 39 ++++++++------------
 pkgs/build-support/appimage/default.nix      | 10 ++---
 2 files changed, 21 insertions(+), 28 deletions(-)

diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
index 1273effe5fe2..ef941c6cdb32 100755
--- a/pkgs/build-support/appimage/appimage-exec.sh
+++ b/pkgs/build-support/appimage/appimage-exec.sh
@@ -4,12 +4,9 @@ if [ -n "$DEBUG" ] ; then
 fi
 
 PATH="@path@:$PATH"
-apprun_opt=true
-
-#DEBUG=0
 
 # src : AppImage
-# dest : let's unpack() create the directory
+# out : target directory, assumed to not exist yet
 unpack() {
   local src=$1
   local out=$2
@@ -66,7 +63,8 @@ apprun() {
   if [ ! -x "$APPDIR" ]; then
     mkdir -p "$(dirname "$APPDIR")"
     unpack "$APPIMAGE" "$APPDIR"
-  else echo "$(basename "$APPIMAGE")" installed in "$APPDIR"
+  else
+    echo "$(basename "$APPIMAGE")" installed in "$APPDIR"
   fi
 
   export PATH="$PATH:$PWD/usr/bin"
@@ -91,8 +89,10 @@ Usage: appimage-run [appimage-run options] <AppImage> [AppImage options]
 
 -h      show this message
 -d      debug mode
--x      <directory> : extract appimage in the directory then exit.
--w      <directory> : run uncompressed appimage directory (used in appimageTools)
+-x      <APPDIR> : extract appimage in the directory then exit.
+
+<AppImage> could be an uncompressed appimage directory (APPDIR).
+This is the use case in appimageTools.
 
 [AppImage options]: Options are passed on to the appimage.
 If you want to execute a custom command in the appimage's environment, set the APPIMAGE_DEBUG_EXEC environment variable.
@@ -101,7 +101,7 @@ EOF
   exit 1
 }
 
-while getopts "x:w:dh" option; do
+while getopts "x:dh" option; do
     case "${option}" in
         d)  set -x
             ;;
@@ -109,10 +109,6 @@ while getopts "x:w:dh" option; do
             unpack_opt=true
             APPDIR=${OPTARG}
             ;;
-        w)  # WrapAppImage
-            export APPDIR=${OPTARG}
-            wrap_opt=true
-            ;;
         h)  usage
             ;;
         *)
@@ -122,21 +118,18 @@ while getopts "x:w:dh" option; do
 done
 shift $((OPTIND-1))
 
-if [[ $wrap_opt = true ]] && [[ -d "$APPDIR" ]]; then
+if [[ $unpack_opt = true ]] && [[ -f "$1" ]]; then
+  APPIMAGE="$1"
+  unpack "$APPIMAGE" "$APPDIR"
+  exit
+elif [[ -d "$1" ]]; then
+  export APPDIR="$1"
+  shift
   wrap "$@"
   exit
-else
+elif [[ -f "$1" ]]; then
   APPIMAGE="$(realpath "$1")" || usage
   shift
-fi
-
-if [[ $unpack_opt = true ]] && [[ -f "$APPIMAGE" ]]; then
-  unpack "$APPIMAGE" "$APPDIR"
-  exit
-fi
-
-if [[ $apprun_opt = true ]] && [[ -f "$APPIMAGE" ]]; then
   apprun
   wrap "$@"
-  exit
 fi
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 993032c5601f..a77882810135 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -20,19 +20,19 @@ rec {
   # for compatibility, deprecated
   extractType1 = extract;
   extractType2 = extract;
-  wrapType1 = wrapType2;
+  wrapType1 = wrap;
+  wrapType2 = wrap;
 
-  wrapAppImage = args@{ name, src, extraPkgs, ... }: buildFHSUserEnv (defaultFhsEnvArgs // {
+  wrapAppImage = args@{ name, src, extraPkgs ? pkgs: [], ... }: buildFHSUserEnv (defaultFhsEnvArgs // {
     inherit name;
 
     targetPkgs = pkgs: [ appimage-exec ]
       ++ defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs pkgs;
 
-    runScript = "appimage-exec.sh -w ${src}";
+    runScript = "appimage-exec.sh ${src}";
   } // (removeAttrs args (builtins.attrNames (builtins.functionArgs wrapAppImage))));
 
-  wrapType2 = args@{ name, src, extraPkgs ? pkgs: [], ... }: wrapAppImage (args // {
-    inherit name extraPkgs;
+  wrap = args@{ name, src, ... }: wrapAppImage (args // {
     src = extract { inherit name src; };
   });
 

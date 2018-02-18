From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: Use response files for cc
Date: Sun, 18 Feb 2018 11:47:00 +0000
Message-ID: <35102.patch.e6895fca27c7@nixpkgs.nixlore.dev>
In-Reply-To: <35102@nixpkgs.nixlore.dev>
References: <35102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35102/commits/e6895fca27c7f31d2f50dd13394dc28ce9c26495
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around issues on OS that has a limited on the number of
arguments that can be passed to a process.

This change will passes all arguments in a temporary response file,
but only if we were able to expand response params with
expandResponseParams (that way we can safely assume there are
no unexpanded response params).

It also treats -L and -l linker options passed to cc-wrapper.sh
specially.  It puts these in a response file and adds that file to
the list of options with `-Wl,@...`.  This helps avoid issues when
the wrapped cc binary itself calls the linker.

Finally because ld cannot handle response files it shrinks the -L
options in macos-sierra-reexport-hack.bash using temporary local
symlinks with short names.
---
 .../bintools-wrapper/ld-wrapper.sh            | 19 +++--
 .../macos-sierra-reexport-hack.bash           | 70 ++++++++++++++-----
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   | 63 ++++++++++++++---
 pkgs/test/macos-sierra-shared/default.nix     |  2 +-
 4 files changed, 120 insertions(+), 34 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 991ed0fe263c..c53f1e5fa822 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -202,9 +202,16 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
     printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
 fi
 
-PATH="$path_backup"
-# Old bash workaround, see above.
-exec @prog@ \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
+params=(${extraBefore+"${extraBefore[@]}"} \
+        ${params+"${params[@]}"} \
+        ${extraAfter+"${extraAfter[@]}"})
+
+if [ "$(basename @prog@)" = "ld-reexport-delegate" ]; then
+    responseFile=$(mktemp)
+    printf " %q\n" "${params+"${params[@]}"}" >$responseFile
+    PATH="$path_backup"
+    exec @prog@ "@$responseFile"
+else
+    PATH="$path_backup"
+    exec @prog@ ${params+"${params[@]}"}
+fi
diff --git a/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash
index a0c4e9edfcdb..ecf162ddd4f3 100644
--- a/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash
+++ b/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash
@@ -7,11 +7,15 @@ if [ -n "@coreutils_bin@" ]; then
   PATH="@coreutils_bin@/bin"
 fi
 
+source @out@/nix-support/utils.sh
+
+expandResponseParams "$@"
+
 declare -r recurThreshold=300
 
 declare overflowCount=0
-for ((n=0; n < $#; ++n)); do
-    case "${!n}" in
+for p in "${params+"${params[@]}"}";  do
+    case "$p" in
         -l*) let overflowCount+=1 ;;
         -reexport-l*) let overflowCount+=1 ;;
         *) ;;
@@ -21,15 +25,15 @@ done
 declare -a allArgs=()
 
 if (( "$overflowCount" <= "$recurThreshold" )); then
-    allArgs=("$@")
+    allArgs=("${params+"${params[@]}"}")
 else
     declare -a childrenLookup=() childrenLink=()
 
-    while (( $# )); do
-        case "$1" in
+    for p in "${params+"${params[@]}"}"; do
+        case "$p" in
             -L/*)
-                childrenLookup+=("$1")
-                allArgs+=("$1")
+                childrenLookup+=("$p")
+                allArgs+=("$p")
                 ;;
             -L)
                 echo "cctools LD does not support '-L foo' or '-l foo'" >&2
@@ -41,18 +45,16 @@ else
                 ;;
             -lazy_library | -lazy_framework | -lto_library)
                 # We aren't linking any "azy_library", "to_library", etc.
-                allArgs+=("$1")
+                allArgs+=("$p")
                 ;;
-            -lazy-l | -weak-l)    allArgs+=("$1") ;;
+            -lazy-l | -weak-l)    allArgs+=("$p") ;;
                 # We can't so easily prevent header issues from these.
-            -lSystem)             allArgs+=("$1") ;;
+            -lSystem)             allArgs+=("$p") ;;
                 # Special case as indirection seems like a bad idea for something
                 # so fundamental. Can be removed for simplicity.
-            -l?* | -reexport-l?*) childrenLink+=("$1") ;;
-            *)                    allArgs+=("$1") ;;
+            -l?* | -reexport-l?*) childrenLink+=("$p") ;;
+            *)                    allArgs+=("$p") ;;
         esac
-
-        shift
     done
 
     declare n=0
@@ -87,22 +89,52 @@ else
             | @targetPrefix@as -Q -- -o $symbolBloatObject
     fi
 
+    responseFileBoth=$(mktemp)
+    printf " %q\n" "${childrenLookup[@]}" >$responseFileBoth
+    printf " %q\n" "$symbolBloatObject" >>$responseFileBoth    
     # first half of libs
+    responseFile1=$(mktemp)
+    printf " %q\n" "${childrenLink[@]:0:$((${#childrenLink[@]} / 2 ))}" >$responseFile1
     @targetPrefix@ld -macosx_version_min $MACOSX_DEPLOYMENT_TARGET -arch x86_64 -dylib \
       -o "$out/lib/lib${children[0]}.dylib" \
       -install_name "$out/lib/lib${children[0]}.dylib" \
-      "${childrenLookup[@]}" "$symbolBloatObject" \
-      "${childrenLink[@]:0:$((${#childrenLink[@]} / 2 ))}"
+      "@$responseFileBoth" "@$responseFile1"
 
     # second half of libs
+    responseFile2=$(mktemp)
+    printf " %q\n" "${childrenLink[@]:$((${#childrenLink[@]} / 2 ))}" >$responseFile2
     @targetPrefix@ld -macosx_version_min $MACOSX_DEPLOYMENT_TARGET -arch x86_64 -dylib \
       -o "$out/lib/lib${children[1]}.dylib" \
       -install_name "$out/lib/lib${children[1]}.dylib" \
-      "${childrenLookup[@]}" "$symbolBloatObject" \
-      "${childrenLink[@]:$((${#childrenLink[@]} / 2 ))}"
+      "@$responseFileBoth" "@$responseFile2"
 
     allArgs+=("-L$out/lib" "-l${children[0]}" "-l${children[1]}")
 fi
 
+templinks="$(mktemp -d "$PWD/XXXX")"
+prefix="$(basename $templinks)/"
+function finish {
+    rm "$prefix"*
+    rmdir "$templinks"
+}
+trap finish EXIT
+
+declare -i n=0
+shorterArgs=()
+nParams=${#allArgs[@]}
+while (( "$n" < "$nParams" )); do
+    p=${allArgs[n]}
+    case "$p" in
+        -L/*)
+            if [ -d "${p:2}" ]; then
+                ln -s "${p:2}" "$prefix$n"
+                shorterArgs+=("-L$prefix$n")
+            fi
+            ;;
+        *)
+            shorterArgs+=("$p") ;;
+    esac
+    n+=1
+done
 PATH="$path_backup"
-exec @prog@ "${allArgs[@]}"
+@prog@ "${shorterArgs[@]}"
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index c2e6c1406358..625f40fd53fc 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -171,16 +171,63 @@ fi
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
     # Old bash workaround, see ld-wrapper for explanation.
     echo "extra flags before to @prog@:" >&2
-    printf "  %q\n" ${extraBefore+"${extraBefore[@]}"}  >&2
+    printf "  %q\n" "${extraBefore+"${extraBefore[@]}"}"  >&2
     echo "original flags to @prog@:" >&2
-    printf "  %q\n" ${params+"${params[@]}"} >&2
+    printf "  %q\n" "${params+"${params[@]}"}" >&2
     echo "extra flags after to @prog@:" >&2
-    printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
+    printf "  %q\n" "${extraAfter+"${extraAfter[@]}"}" >&2
 fi
 
 PATH="$path_backup"
-# Old bash workaround, see above.
-exec @prog@ \
-    ${extraBefore+"${extraBefore[@]}"} \
-    ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
+
+params=(${extraBefore+"${extraBefore[@]}"} \
+        ${params+"${params[@]}"} \
+        ${extraAfter+"${extraAfter[@]}"})
+
+# If the response files args have been expanded we can safely put the
+# params into a response file
+nParams=${#params[@]}
+if [ -x "@expandResponseParams@" ] && (( "$nParams" >= 500 )); then
+    # Convert -L and -l linker options to a response file
+    if [ "$dontLink" != 1 ]; then
+        rest=()
+        link=()
+        declare -i n=0
+        while (( "$n" < "$nParams" )); do
+            p=${params[n]}
+            p2=${params[n+1]:-} # handle `p` being last one
+            if [ "$p" = -L ]; then
+                n+=1; link+=("$p"); link+=("$p2")
+            elif [ "${p:0:2}" = -L ]; then
+                link+=("$p")
+            elif [ "$p" = -l ]; then
+                n+=1; link+=("$p"); link+=("$p2")
+            elif [ "${p:0:2}" = -l ]; then
+                link+=("$p");
+            else
+                rest+=("$p")
+            fi
+            n+=1
+        done
+        if [ "${#link[@]}" != 0 ]; then
+            # Make a response file with linker only flags
+            linkerResponseFile=$(mktemp)
+            printf " %q\n" "${link+"${link[@]}"}" >$linkerResponseFile
+            rest+=("-Wl,@$linkerResponseFile")
+            params=(${rest+"${rest[@]}"})
+        fi
+    fi
+
+    # Make a response file with $params in it
+    responseFile=$(mktemp)
+    printf " %q\n" "${params+"${params[@]}"}" >$responseFile
+
+    if (( "${NIX_DEBUG:-0}" >= 1 )); then
+        echo "response file $responseFile for @prog@:" >&2
+        cat $responseFile >&2
+    fi
+
+    @prog@ "@$responseFile"
+else
+    exec @prog@ ${params+"${params[@]}"}
+fi
diff --git a/pkgs/test/macos-sierra-shared/default.nix b/pkgs/test/macos-sierra-shared/default.nix
index 73b359ffe6a4..352046d28165 100644
--- a/pkgs/test/macos-sierra-shared/default.nix
+++ b/pkgs/test/macos-sierra-shared/default.nix
@@ -3,7 +3,7 @@
 let
   makeBigExe = stdenv: prefix: rec {
 
-    count = 320;
+    count = 500;
 
     sillyLibs = lib.genList (i: stdenv.mkDerivation rec {
       name = "${prefix}-fluff-${toString i}";

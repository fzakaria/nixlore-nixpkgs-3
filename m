From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] patchDesktopFileExec: make the desktop file work if copied and gc-ed
Date: Tue, 03 Sep 2019 23:23:08 +0000
Message-ID: <68035.patch.835a903ad380@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/835a903ad38074f7779fd56183f7ff7be4acc5c7
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/patch-desktop-file-exec.sh    | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh b/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
index 4e309a065708..3eedb4fd073e 100755
--- a/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
+++ b/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
@@ -2,9 +2,18 @@
 # the shebang is here for shellcheck
 
 # This setup hook will do the following to any installed desktop file:
-# replace Exec=/any/path/to/foo by Exec=$out/bin/foo if
+# replace Exec=/any/path/to/foo by a shell script lauching
+# * $out/bin/foo if it exists
+# * foo (from $PATH) otherwise
+# This transformation is only done if
 # $out/bin/foo exists and is executable
 # It can also pick foo in buildInputs.
+# The goal is that:
+# * no manual patching is needed for desktop file which hardcode /usr/bin/foo
+# * if the store path containing foo still exists, then it is used
+# * if the desktop file is copied (usually, done by the menu editor of desktop environments),
+# foo is updated and then the original store path containing foo is garbage-collected,
+# the desktop file still executes foo from $PATH.
 
 fixupOutputHooks+=('autoPatchDesktopFileExec;')
 
@@ -24,11 +33,8 @@ patchDesktopFileExecIn () {
         for line in $lines; do
             execname="$(<<<"$line" cut -d= -f2 | sed -r 's@\s*(\S*).*@\1@')";
             case "$execname" in
-                # skip cases which need unescaping
-                \"*)
-                    echo "Quoted Exec= clause in $desktopFile, skipping";
-                    continue;;
-                *\\*)
+                # skip cases which need unescaping, this also makes the setup hook idempotent
+                \"* | *\\* | *\`* | *\$* )
                     echo "Quoted Exec= clause in $desktopFile, skipping";
                     continue;;
                 *)
@@ -37,10 +43,17 @@ patchDesktopFileExecIn () {
                     success=;
                     IFS=:
                     for dir in $dirs; do
-                        absolute="$dir/$(basename "$execname")";
+                        relative="$(basename "$execname")";
+                        absolute="$dir/$relative";
                         if [[ -x $absolute ]]; then
-                            echo "Fixing Exec=$execname to Exec=$absolute in $desktopFile"
-                            substituteInPlace "$desktopFile" --replace "$line" "${line/$execname/$absolute}"
+                            # after bash quoting of this file
+                            # /bin/sh -c "x='python'; if test -x '/nix/store/hash/bin/python'; then '/nix/store/hash/bin/python'; fi; exec \$x \"\$@\"" "python"
+                            # after desktop file quoting
+                            # /bin/sh -c 'x='python'; if test -x '/nix/store/hash/bin/python'; then '/nix/store/hash/bin/python'; fi; exec $x "$@"' 'python'
+                            # shellcheck disable=2016
+                            launcher="/bin/sh -c \"x='$relative'; if test -x '$absolute'; then x='$absolute'; fi;"' exec \$x \"\$@\"" "'"$relative"'"'
+                            echo "Fixing Exec=$execname to Exec=$launcher in $desktopFile"
+                            substituteInPlace "$desktopFile" --replace "$line" "${line/$execname/$launcher}"
                             success=1;
                             break;
                         fi;

From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] adding missing files
Date: Mon, 15 Jan 2018 15:53:10 +0000
Message-ID: <33903.patch.15d6cef55823@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903/commits/15d6cef558238ee0d18a5057f8935799d7b58e1b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/lua.section.md       |   4 +-
 maintainers/scripts/lua-packages.csv          |  44 +++++++
 maintainers/scripts/update-luarocks-packages  | 122 ++++++++++++++++++
 .../scripts/update-luarocks-packages.sh       | 113 ----------------
 .../lua-modules/generated-packages.nix        |   2 +-
 pkgs/top-level/all-packages.nix               |  13 +-
 pkgs/top-level/lua-packages.nix               |   2 +-
 7 files changed, 179 insertions(+), 121 deletions(-)
 create mode 100644 maintainers/scripts/lua-packages.csv
 create mode 100755 maintainers/scripts/update-luarocks-packages
 delete mode 100755 maintainers/scripts/update-luarocks-packages.sh

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index b511601ea97e..03ec4dd966aa 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -119,8 +119,8 @@ Luarocks2nix is a tool capable of generating nix derivations from a rockspec fil
    upload the file on luarocks.org.
 2. nix won't work with all packages. If the package lists `external_dependencies` in its rockspec file then it won't work.
 
-You can run `nix-shell -p luarocks-nix` and then `luarocks convert2nix
-PKG_NAME`. Once you have checked the package works without modifications, you can add it to `maintainers/scripts/update-luarocks-packages.sh`
+You can run `nix-shell -p luarocks-nix` and then `luarocks nix PKG_NAME`.
+Once you have checked the package works without modifications, you can add it to `maintainers/scripts/luarocks.sh`
 Nix rely on luarocks to install lua packages, basically it runs:
 `luarocks make --deps-mode=none --tree $out`
 
diff --git a/maintainers/scripts/lua-packages.csv b/maintainers/scripts/lua-packages.csv
new file mode 100644
index 000000000000..eb372451441b
--- /dev/null
+++ b/maintainers/scripts/lua-packages.csv
@@ -0,0 +1,44 @@
+ansicolors,
+argparse,
+basexx,
+cqueues
+dkjson
+fifo
+lgi
+lpeg_patterns
+lpty,
+lrexlib-gnu,
+lrexlib-posix,
+ltermbox,
+lua-cjson,
+lua-cmsgpack,
+lua_cliargs,
+lua-iconv,
+lua-term,
+lua-zlib,
+luacheck,
+luadbi,
+luaexpat,
+luaffi,http://luarocks.org/dev,
+luaevent,
+luabitop,
+luasocket,
+luafilesystem,
+luaposix,
+luasec,
+luazip,
+luuid,
+http,
+penlight,
+say,
+std.normalize,
+std._debug,
+luv,
+luasystem,
+mediator_lua,http://luarocks.org/manifests/teto
+mpack,http://luarocks.org/manifests/teto
+nvim-client,http://luarocks.org/manifests/teto
+busted,http://luarocks.org/manifests/teto
+luassert,http://luarocks.org/manifests/teto
+coxpcall,https://luarocks.org/manifests/hisham
+lpeg,https://luarocks.org/manifests/gvvaughan
diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
new file mode 100755
index 000000000000..9f34ad096493
--- /dev/null
+++ b/maintainers/scripts/update-luarocks-packages
@@ -0,0 +1,122 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p nix-prefetch-scripts luarocks-nix -i bash
+
+# You'll likely want to use
+# ``
+# nixpkgs $ maintainers/scripts/update-luarocks-packages.sh > pkgs/development/lua-modules/generated-packages.nix
+# ``
+# to update all libraries in that folder.
+# to debug, redirect stderr to stdout with 2>&1
+
+
+# stop the script upon C-C
+set -eu -o pipefail
+
+if [ $# -lt 1 ]; then
+    echo "Usage: $0 GENERATED_FILENAME"
+    echo "(most likely pkgs/development/lua-modules/generated-packages.nix)"
+    exit 1
+fi
+
+GENERATED_NIXFILE="$1"
+PACKAGE=""
+# we have to use a temp file else
+TMP_FILE="$(mktemp)"
+
+exit_trap()
+{
+  local lc="$BASH_COMMAND" rc=$?
+  test $rc -eq 0 || echo "*** error $rc: $lc"
+}
+
+trap exit_trap EXIT
+
+
+# -p <PKG> package
+while getopts "p:" opt; do
+  case $opt in
+    p)
+      echo "Generating nix derivation for $OPTARG !" >&2
+      PACKAGE="$OPTARG"
+      ;;
+    \?)
+      echo "Invalid option: -$OPTARG" >&2
+      ;;
+  esac
+done
+
+# read returns a non-zero return code when it reaches EOF
+# so disable the checks just for the 2 read
+set +e
+read -d '' -r HEADER <<EOM
+/* ${GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
+Regenerate it with:
+nixpkgs$ ${0} ${GENERATED_NIXFILE}
+
+These packages are manually refined in lua-overrides.nix
+*/
+{
+self
+, lua
+, stdenv
+, fetchurl
+, pkgs
+, ...
+} @ args:
+self: super:
+with self;
+{
+EOM
+
+read -d '' -r FOOTER <<'EOM'
+}
+/* GENERATED */
+EOM
+
+set -e
+
+
+function convert_pkg () {
+    pkg="$1"
+	server=""
+	if [ ! -z "$2" ]; then
+		server=" --server=$2"
+	fi
+
+    version="${3:-}"
+
+    set -x
+    echo "looking at $pkg (version $version) from server $server" >&2
+    cmd="luarocks nix $server $pkg $version"
+    drv="$($cmd)"
+    if [ $? -ne 0 ]; then
+        echo "Failed to convert $pkg" >&2
+        echo "$drv" >&2
+    else
+        echo "$drv" | tee -a "$TMP_FILE"
+    fi
+}
+
+# source maintainers/scripts/lua_packages.sh
+
+# params needed when called via callPackage
+echo "$HEADER" | tee "$TMP_FILE"
+
+if [ ! -z "$PACKAGE" ]; then
+    convert_pkg "$PACKAGE"
+else
+    # list of packages with format
+    # name,server,version
+    while IFS=, read -r pkg_name server version
+    do
+        if [ -z "$pkg_name" ]; then
+            echo "Skipping empty package name" >&2
+        fi
+        echo "PKG $pkg_name version $version from server $server" >&2
+        convert_pkg "$pkg_name" "$server" "$version"
+    done < maintainers/scripts/lua-packages.csv
+fi
+# close the set
+echo "$FOOTER" | tee -a "$TMP_FILE"
+
+cp "$TMP_FILE" "$GENERATED_NIXFILE"
diff --git a/maintainers/scripts/update-luarocks-packages.sh b/maintainers/scripts/update-luarocks-packages.sh
deleted file mode 100755
index 20626297a2cd..000000000000
--- a/maintainers/scripts/update-luarocks-packages.sh
+++ /dev/null
@@ -1,113 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p lua5_2.withPackages(ps:[ps.luarocks-nix]) nix-prefetch-scripts
-
-# You'll likely want to use
-# ``
-# nixpkgs $ maintainers/scripts/update-luarocks-packages.sh > pkgs/top-level/lua-generated-packages.nix
-# ``
-# to update all libraries in that folder.
-
-
-# stop the script upon C-C
-set -eu -o pipefail
-
-if [ $# -lt 1 ]; then
-    echo "Usage: $0 GENERATED_FILENAME"
-    echo "(most likely pkgs/top-level/lua-generated-packages.nix)"
-    exit 1
-fi
-
-GENERATED_NIXFILE="$1"
-PACKAGE=""
-# we have to use a temp file else
-TMP_FILE="$(mktemp)"
-
-exit_trap()
-{
-  local lc="$BASH_COMMAND" rc=$?
-  test $rc -eq 0 || echo "*** error $rc: $lc"
-}
-
-trap exit_trap EXIT
-
-
-# -p <PKG> package
-while getopts "p:" opt; do
-  case $opt in
-    p)
-      echo "Generating nix derivation for $OPTARG !" >&2
-      PACKAGE="$OPTARG"
-      ;;
-    \?)
-      echo "Invalid option: -$OPTARG" >&2
-      ;;
-  esac
-done
-
-# read returns a non-zero return code when it reaches EOF
-# so disable the checks just for the 2 read
-set +e
-read -d '' -r HEADER <<EOM
-/* ${GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
-Regenerate it with:
-nixpkgs$ ${0} ${GENERATED_NIXFILE}
-*/
-{
-self
-, lua
-, buildLuaPackage
-, stdenv
-, fetchurl
-, luaAtLeast
-, luaOlder
-, isLua51
-, isLua52
-, ...
-} @ args:
-with self;
-rec {
-EOM
-
-read -d '' -r FOOTER <<'EOM'
-}
-/* GENERATED */
-EOM
-
-set -e
-
-
-function convert_pkg () {
-    pkg="$1"
-	server=""
-	if [ ! -z "$2" ]; then
-		server=" --server=$2"
-	fi
-
-    echo "looking at $pkg from server $server" >&2
-    drv=$(luarocks convert2nix $server "$pkg")
-    if [ $? -gt 0 ]; then
-        echo "Failed to convert $pkg" >&2
-        echo "$drv" >&2
-    else
-        echo "$drv" | tee -a "$TMP_FILE"
-    fi
-}
-
-# list of packages
-source maintainers/scripts/lua_packages.sh
-
-# params needed when called via callPackage
-echo "$HEADER" | tee $TMP_FILE
-
-if [ ! -z $PACKAGE ]; then
-    convert_pkg "$PACKAGE" "${pkg_list[$PACKAGE]}"
-else
-    for pkg_name in "${!pkg_list[@]}";
-    do
-        convert_pkg $pkg_name "${pkg_list[$pkg_name]}"
-    done
-fi
-# close the set
-echo "$FOOTER" | tee -a "$TMP_FILE"
-
-cp "$TMP_FILE" "$GENERATED_NIXFILE"
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 08da6435af84..119a7b2b7972 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1,6 +1,6 @@
 /* pkgs/development/lua-modules/generated-packages.nix is an auto-generated file -- DO NOT EDIT!
 Regenerate it with:
-nixpkgs$ maintainers/scripts/update-luarocks-packages.sh pkgs/development/lua-modules/generated-packages.nix
+nixpkgs$ maintainers/scripts/update-luarocks-packages pkgs/development/lua-modules/generated-packages.nix
 */
 {
 # , lua
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0980cb28c1e..64199565385e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7881,10 +7881,15 @@ in
 
   luarocks = luaPackages.luarocks;
 
-  # fork that adds the 'convert2nix' command to luarocks
-  # hopefully it can be installed as an addon once luarocks
-  # completes addon support
-  luarocks-nix = luaPackages.luarocks-nix;
+  # fork that adds the 'nix' command to luarocks
+  luarocks-nix = luarocks.overrideAttrs(old: {
+    src = fetchFromGitHub {
+      owner = "teto";
+      repo = "luarocks";
+      rev = "d669e8e118e6ca8bff05f32dbc9e5589e6ac45d2";
+      sha256 = "1lay3905a5sx2a4y68lbys0913qs210hcj9kn2lbqinw86c1vyc3";
+    };
+  });
 
 
   toluapp = callPackage ../development/tools/toluapp {
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 3bce347453e0..07838a50d83b 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -29,7 +29,7 @@ let
   isLuaJIT = (builtins.parseDrvName lua.name).name == "luajit";
 
   # Check whether a derivation provides a lua module.
-  hasLuaModule = drv: drv? luaModule ;
+  hasLuaModule = drv: drv ? luaModule ;
 
   callPackage = pkgs.newScope self;
 

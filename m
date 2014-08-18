From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gcc-wrapper: Expand @file arguments for gcc/ld.
Date: Mon, 18 Aug 2014 09:48:33 +0000
Message-ID: <3654.patch.cf7b32b52d2b@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/cf7b32b52d2bc747fb776c593c1d5db5b5fac721
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now actually use the functionality by adding a small helper function
in utils.sh, which among running the expander does the actual checking
whether the expander is available and if it's necessary to expand
anything at all.

What's missing now is a way to push back the arguments into a new
temporary response file, which we need if the argument list gets too
long. This was particularily the reason for setting argsExpanded to 1 in
that case in order to write the temporary response file later.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/builder.sh     |  2 +-
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh |  4 +++-
 pkgs/build-support/gcc-wrapper/ld-wrapper.sh  |  3 ++-
 pkgs/build-support/gcc-wrapper/utils.sh       | 19 +++++++++++++++++++
 4 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/builder.sh b/pkgs/build-support/gcc-wrapper/builder.sh
index 81087880fe93..cffec50df391 100644
--- a/pkgs/build-support/gcc-wrapper/builder.sh
+++ b/pkgs/build-support/gcc-wrapper/builder.sh
@@ -210,7 +210,7 @@ doSubstitute "$addFlags" "$out/nix-support/add-flags.sh"
 
 doSubstitute "$setupHook" "$out/nix-support/setup-hook"
 
-cp -p $utils $out/nix-support/utils.sh
+doSubstitute "$utils" "$out/nix-support/utils.sh"
 
 
 # Propagate the wrapped gcc so that if you install the wrapper, you get
diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index 8190e5a11252..da337d5a153e 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -17,7 +17,9 @@ dontLink=0
 getVersion=0
 nonFlagArgs=0
 
-params=("$@")
+argsExpanded=1
+expandResponseFileArgs "$@" || argsExpanded=0
+
 for i in "${params[@]}"; do
     if test "$i" = "-c"; then
         dontLink=1
diff --git a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
index 822c4a03a218..7aebe6c0510f 100644
--- a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
@@ -10,9 +10,10 @@ fi
 
 source @out@/nix-support/utils.sh
 
+argsExpanded=1
+expandResponseFileArgs "$@" || argsExpanded=0
 
 # Optionally filter out paths not refering to the store.
-params=("$@")
 if test "$NIX_ENFORCE_PURITY" = "1" -a -n "$NIX_STORE" \
         -a \( -z "$NIX_IGNORE_LD_THROUGH_GCC" -o -z "$NIX_LDFLAGS_SET" \); then
     rest=()
diff --git a/pkgs/build-support/gcc-wrapper/utils.sh b/pkgs/build-support/gcc-wrapper/utils.sh
index 753b3772e956..b3e00406f88b 100644
--- a/pkgs/build-support/gcc-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-wrapper/utils.sh
@@ -22,3 +22,22 @@ badPath() {
         "${p:0:4}" != "/tmp" -a \
         "${p:0:${#NIX_BUILD_TOP}}" != "$NIX_BUILD_TOP"
 }
+
+
+# Iterates through the passed array, looking for @file arguments and return a
+# new array containing the arguments from @file if the file exists.
+#
+# NOTE: This function has a side-effect of writing to the $params array, and
+# returns 0 if expansion was needed and 1 if it wasn't necessary.
+expandResponseFileArgs() {
+    if test -e "@out@/nix-support/expand-response-files"; then
+        for arg in "$@"; do
+            if test "${arg:0:1}" = "@" -a -e "${arg:1}"; then
+                eval "$("@out@/nix-support/expand-response-files" "$@")"
+                return 0
+            fi
+        done
+    fi
+    params=("$@")
+    return 1
+}

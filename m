From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] stdenv: add _prepend function for structured-attrs compatibility
Date: Sun, 12 Apr 2020 00:44:23 +0000
Message-ID: <85042.patch.70abbde0e85a@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/70abbde0e85a8c484000c02815a59e3b46ad7f68
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll want to use this at a handful of spots in stdenv's scripts
that say things like

    configureFlags="--enable-foo --disable-bar $configureFlags"

and can instead say

    _prepend configureFlags --enable-foo --disable-bar
---
 pkgs/stdenv/generic/setup.sh | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ac43c7e8250d..a6a9636b59e4 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -183,6 +183,25 @@ addToSearchPath() {
     addToSearchPathWithCustomDelimiter ":" "$@"
 }
 
+# Prepend elements to variable "$1", which may come from an attr.
+#
+# This is useful in generic setup code, which must (for now) support
+# both derivations with and without __structuredAttrs true, so the
+# variable may be an array or a space-separated string.
+#
+# Expressions for individual packages should simply switch to array
+# syntax when they switch to setting __structuredAttrs = true.
+_prepend() {
+    local varName="$1"; shift
+    if [ -n "$__structuredAttrs" ]; then
+        # e.g., buildFlags=( "$@" ${buildFlags+"${buildFlags[@]}"} )
+        eval $varName'=( "$@" ${'$varName'+"${'$varName'[@]}"} )'
+    else
+        # e.g., buildFlags="$* $buildFlags"
+        eval $varName'="$* ${'$varName'-}"'
+    fi
+}
+
 # Add $1/lib* into rpaths.
 # The function is used in multiple-outputs.sh hook,
 # so it is defined here but tried after the hook.

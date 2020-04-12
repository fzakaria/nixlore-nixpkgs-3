From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] stdenv: add _accumFlagsArray, for structured-attrs-compatible code
Date: Sun, 12 Apr 2020 00:44:26 +0000
Message-ID: <85042.patch.d3239a238294@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/d3239a238294df804e740f9036dc3aa67374233c
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll use this shell function in a number of spots in setup.sh
that use a pattern like this (often with still more items in it):

    local flagsArray=(
        SHELL=$SHELL
        $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
    )

which assumes `makeFlags` is a string to be split, and can
instead say:

    local flagsArray=(
        SHELL=$SHELL
    )
    _accumFlagsArray makeFlags makeFlagsArray

in order to behave correctly both with and without structured attrs.

In every case this pattern appears, the local variable is named
`flagsArray`.  So we keep this function a little simpler to read
by baking that name into its interface.

Similarly, in a lot of cases there are some input variables that
should be treated as arrays even in the old-API case; and every
such input variable has a name ending in `Array` and vice versa.
So we bake that convention into the interface too, in order to
save the complexity of specifying which to treat which way.

That all only makes sense as long as this function is for
stdenv's internal use.  If we find we want to use it more widely
(and take off the leading `_` from the name), it'll be better to
make the interface more explicit and just eat the complexity that
that adds.
---
 pkgs/stdenv/generic/setup.sh | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 539efae05816..4aec1460cce3 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -202,6 +202,33 @@ _prepend() {
     fi
 }
 
+# Accumulate into `flagsArray` the flags from the named variables.
+#
+# If __structuredAttrs, the variables are all treated as arrays
+# and simply concatenated onto `flagsArray`.
+#
+# If not __structuredAttrs, then:
+#   * Each variable is treated as a string, and split on whitespace;
+#   * except variables whose names end in "Array", which are treated
+#     as arrays.
+_accumFlagsArray() {
+    local name
+    if [ -n "$__structuredAttrs" ]; then
+        for name in "$@"; do
+            eval 'flagsArray+=( ${'$name'+"${'$name'[@]}"} )'
+        done
+    else
+        for name in "$@"; do
+            case "$name" in
+                *Array)
+                    eval 'flagsArray+=( ${'$name'+"${'$name'[@]}"} )' ;;
+                *)
+                    eval 'flagsArray+=( ${'$name'-} )' ;;
+            esac
+        done
+    fi
+}
+
 # Add $1/lib* into rpaths.
 # The function is used in multiple-outputs.sh hook,
 # so it is defined here but tried after the hook.

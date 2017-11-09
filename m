From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] stdenv setup: Guard against dependency cycles
Date: Thu, 09 Nov 2017 01:20:33 +0000
Message-ID: <31414.patch.318997605cc5@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414/commits/318997605cc53c63e810138964226fde17c1d5c9
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the last stdenv setup.hs commit, the package accumulation arrays
now only contain *fully* processed packages, but if a package is a
dependency of itself, it is only *partially* progressed when the
function encounters it again. Normally, dependencies are entire
derivations, ensuring the dependency graph is in fact acyclic, but it's
perfectly possible to stuff two dependencies in the same derivation
output such that each depends on each other.

Maybe that's an absurd thing no one would do, but I wanted to be
conservative introducing this change so I added a separate stack for
partially visited packages, ensuring that we'd error out on encountering
such a thing. If we actually find this is done intentionally, it would
be easy to change behavior such that the package silently isn't
traversed again.
---
 pkgs/stdenv/generic/setup.sh | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index bd43563fe576..66e206a8dc3c 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -315,7 +315,10 @@ runHook preHook
 runHook addInputsHook
 
 
-# Recursively find all build inputs.
+# Recursively find all build inputs, accumulating them with a
+# topological sort (i.e. total order respecting dependency partial
+# order).
+declare -a inProgressStack
 findInputs() {
     local pkg="$1"; shift
     local var="$1"; shift
@@ -325,13 +328,25 @@ findInputs() {
     # nix-shell doesn't use impure bash. This should replace the O(n)
     # case with an O(1) hash map lookup, assuming bash is implemented
     # well :D.
-    local varSlice="$var[*]"
+
     # ${..-} to hack around old bash empty array problem
+
+    local varSlice="$var[*]"
     case "${!varSlice-}" in
         *" $pkg "*) return 0 ;;
     esac
     unset -v varSlice
 
+    case "${inProgressStack[@]-}" in
+        *" $pkg "*)
+            echo "(impure) cyclic dependency encountered: $pkg" >&2
+            exit 1
+            ;;
+    esac
+
+    # We are currently accumulating this package's deps, so push it to
+    # the stack.
+    inProgressStack+=("$pkg")
 
     if ! [ -e "$pkg" ]; then
         echo "build input $pkg does not exist" >&2
@@ -349,7 +364,16 @@ findInputs() {
         done
     done
 
+    # Mark it completely done
     eval "$var"'+=("$pkg")'
+
+    # TODO(@Ericson2314): Use `${inProgressStack[-1]}` once Darwin nix-shell
+    # doesn't use impure bash.
+
+    # We are done processing this package's deps, so we can assert that it is
+    # top of the stack and pop it.
+    [[ "${inProgressStack[${#inProgressStack[@]} - 1]}" = "$pkg" ]]
+    unset "inProgressStack[${#inProgressStack[@]} - 1]"
 }
 
 # Add package to the future PATH and run setup hooks

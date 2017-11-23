From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: define NIX_MAX_CORES
Date: Thu, 23 Nov 2017 10:37:37 +0000
Message-ID: <31965.patch.a62aaaaf795d@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965/commits/a62aaaaf795d961a0e634d911d89551940bb2cc7
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `build-cores` is less than the number of CPUs, `make -l$NIX_BUILD_CORES`
keeps the remaining CPUs unutilized even when `max-jobs` is greater than 1.
This is good if you want to dedicate those CPUs to something other than Nix
builds, and it is bad if you want to balance `build-cores` with `max-jobs` to
maximize utilization of the system without overloading it. To achieve the latter
goal `make -l` should be given the optimal load average which is now available
in `$NIX_MAX_CORES`.

The implementation mirrors Ninja:
https://github.com/ninja-build/ninja/blob/e234a7bd/src/ninja.cc#L222-L233
https://github.com/ninja-build/ninja/blob/e234a7bd/src/util.cc#L473-L481
---
 pkgs/stdenv/generic/setup.sh | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 686ed68cedeb..2fb3801b3c75 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -453,6 +453,22 @@ fi
 export NIX_INDENT_MAKE=1
 
 
+# Guess the optimal parallelism using the same formula as Ninja; return nothing
+# if it can not be determined.  (Note that "make" ignores "-l" without value.)
+guessParallelism() {
+    local n=$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || true)
+    if [ "$n" -ge 1 ]; then
+        if [ "$n" -le 2 ]; then
+            expr "$n" + 1
+        else
+            expr "$n" + 2
+        fi
+    fi
+}
+
+# NIX_MAX_CORES is the optimal load average (when known).
+: ${NIX_MAX_CORES=$(guessParallelism)}
+
 # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
 # means that we're supposed to try and auto-detect the number of
 # available CPU cores at run-time.
@@ -460,12 +476,7 @@ export NIX_INDENT_MAKE=1
 if [ -z "${NIX_BUILD_CORES:-}" ]; then
   NIX_BUILD_CORES="1"
 elif [ "$NIX_BUILD_CORES" -le 0 ]; then
-  NIX_BUILD_CORES=$(nproc 2>/dev/null || true)
-  if expr >/dev/null 2>&1 "$NIX_BUILD_CORES" : "^[0-9][0-9]*$"; then
-    :
-  else
-    NIX_BUILD_CORES="1"
-  fi
+  NIX_BUILD_CORES=${NIX_MAX_CORES:-1}
 fi
 export NIX_BUILD_CORES
 

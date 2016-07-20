From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badPath: resolve path before check
Date: Wed, 20 Jul 2016 22:43:55 +0000
Message-ID: <17132.patch.80bb68ea4706@nixpkgs.nixlore.dev>
In-Reply-To: <17132@nixpkgs.nixlore.dev>
References: <17132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17132/commits/80bb68ea4706a27e7ff650749725b6161d8ac797
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was raised at https://github.com/NixOS/nixpkgs/issues/8676:
paths like `//tmp/...` are reported as bad and pathes like
`/tmp/../bin/` are reported as good.
---
 pkgs/build-support/cc-wrapper/utils.sh        | 3 +++
 pkgs/build-support/gcc-cross-wrapper/utils.sh | 7 +++++--
 pkgs/build-support/gcc-wrapper-old/utils.sh   | 7 +++++--
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/utils.sh b/pkgs/build-support/cc-wrapper/utils.sh
index 3ab512d85c4e..ab6c251e7a23 100644
--- a/pkgs/build-support/cc-wrapper/utils.sh
+++ b/pkgs/build-support/cc-wrapper/utils.sh
@@ -14,6 +14,9 @@ badPath() {
     # the temporary build directory).
     if [ "${p:0:1}" != / ]; then return 1; fi
 
+    # realpath fails if path to the file does not exist
+    p=$(realpath -q "$p" || echo "$p")
+
     # Otherwise, the path should refer to the store or some temporary
     # directory (including the build directory).
     test \
diff --git a/pkgs/build-support/gcc-cross-wrapper/utils.sh b/pkgs/build-support/gcc-cross-wrapper/utils.sh
index 753b3772e956..71ad2c1abaf4 100644
--- a/pkgs/build-support/gcc-cross-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-cross-wrapper/utils.sh
@@ -9,11 +9,14 @@ skip () {
 # `/nix/store/.../lib/foo.so' isn't.
 badPath() {
     local p=$1
-    
+
     # Relative paths are okay (since they're presumably relative to
     # the temporary build directory).
     if test "${p:0:1}" != "/"; then return 1; fi
-    
+
+    # realpath fails if path to the file does not exist
+    p=$(realpath -q "$p" || echo "$p")
+
     # Otherwise, the path should refer to the store or some temporary
     # directory (including the build directory).
     test \
diff --git a/pkgs/build-support/gcc-wrapper-old/utils.sh b/pkgs/build-support/gcc-wrapper-old/utils.sh
index fa19f91bf5d2..6a0877f895f2 100644
--- a/pkgs/build-support/gcc-wrapper-old/utils.sh
+++ b/pkgs/build-support/gcc-wrapper-old/utils.sh
@@ -9,13 +9,16 @@ skip () {
 # `/nix/store/.../lib/foo.so' isn't.
 badPath() {
     local p=$1
-    
+
     # Relative paths are okay (since they're presumably relative to
     # the temporary build directory).
     if test "${p:0:1}" != "/"; then return 1; fi
-    
+
     @extraPathTests@
 
+    # realpath fails if path to the file does not exist
+    p=$(realpath -q "$p" || echo "$p")
+
     # Otherwise, the path should refer to the store or some temporary
     # directory (including the build directory).
     test \

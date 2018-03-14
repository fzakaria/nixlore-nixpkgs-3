From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: set -Wno-error globally
Date: Wed, 14 Mar 2018 19:52:27 +0000
Message-ID: <37017.patch.8f74295b7533@nixpkgs.nixlore.dev>
In-Reply-To: <37017@nixpkgs.nixlore.dev>
References: <37017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37017/commits/8f74295b7533d03fc0a9d494ab1a682e2554994a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 9 +++++++++
 1 file changed, 9 insertions(+)
 mode change 100644 => 100755 pkgs/build-support/cc-wrapper/cc-wrapper.sh

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
old mode 100644
new mode 100755
index c2e6c1406358..737e7e0b1d32
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -137,6 +137,15 @@ source @out@/nix-support/add-hardening.sh
 extraAfter=($NIX_@infixSalt@_CFLAGS_COMPILE "${hardeningCFlags[@]}")
 extraBefore=()
 
+# Don't error on warning
+# Provides better compatibility because "Clang" and "GCC"
+# differ greatly in what they consider a warning.
+# This is the default but we need to override it here
+# because some packages set "-Werror" (even in releases!)
+# See https://groups.google.com/forum/#!topic/nix-devel/xueZrmpSDoo
+# for discussion
+extraAfter+=("-Wno-error")
+
 if [ "$dontLink" != 1 ]; then
 
     # Add the flags that should only be passed to the compiler when

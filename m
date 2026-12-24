From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] cc-wrapper: fix conditional involving warning suppression
Date: Thu, 24 Dec 2026 09:41:51 +0000
Message-ID: <606832.patch.6ff4f8c1f698@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6ff4f8c1f6981dc235f4c94e0f93ab4beb7d97bf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094151.yvn6-eiC4KeJzzNnimTmWOVIdbkn9iJTRFIKx4U3hs4@z>

Setting NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING is supposed to just avoid
a warning, but because of how the conditional was written setting the
environment variable caused the `elif` branch to run (which adds `target
<default> <machineFlags>`). This fixes the conditional.

Follow-up to 2a23ed26a92c

(cherry picked from commit ac1c24cfe5b7fe4b995015fb97dbe65b40f93f04)
---
 pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index d5515604c0bc..28aa531f5061 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -26,8 +26,10 @@ while (("$n" < "$nParams")); do
     esac
 done
 
-if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]] && (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
-    echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
+if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]]; then
+    if (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
+        echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
+    fi
 elif [[ $0 != *cpp ]]; then
     extraBefore+=(-target @defaultTarget@ @machineFlags@)
 

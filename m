From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks: do not pass missing dirs to find
Date: Thu, 12 May 2016 10:33:47 +0000
Message-ID: <15405.patch.02c202d95f24@nixpkgs.nixlore.dev>
In-Reply-To: <15405@nixpkgs.nixlore.dev>
References: <15405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15405/commits/02c202d95f24557541519208c411c723064a22d4
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find fails when called with an inexistent search path.
That situation may arise when the output is created after by a postFixup hook.
---
 pkgs/build-support/setup-hooks/separate-debug-info.sh | 2 ++
 pkgs/development/tools/misc/patchelf/setup-hook.sh    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 518be9647334..ecc9881e343b 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -6,6 +6,8 @@ dontStrip=1
 fixupOutputHooks+=(_separateDebugInfo)
 
 _separateDebugInfo() {
+    [ -e "$prefix" ] || return 0
+
     local dst="${debug:-$out}"
     if [ "$prefix" = "$dst" ]; then return; fi
 
diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index 563ef57fce11..bc1cddd4879c 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -6,6 +6,8 @@ fixupOutputHooks+=('if [ -z "$dontPatchELF" ]; then patchELF "$prefix"; fi')
 
 patchELF() {
     local dir="$1"
+    [ -e "$dir" ] || return 0
+
     header "shrinking RPATHs of ELF executables and libraries in $dir"
 
     local i

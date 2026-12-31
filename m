From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] bintools-wrapper: pass -platform_version when only the minimum version is set
Date: Thu, 31 Dec 2026 13:01:30 +0000
Message-ID: <609808.patch.a659194b429c@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/a659194b429c72ddf548cab9270a6cceb72a3e81
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC passes `-macos_version_min` without an SDK version, so the wrapper adds `-sdk_version`. mold ignores that flag with a warning and records the minimum macOS version as the SDK version instead.

Replace `-macos_version_min` with `-platform_version`, which sets both.

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bintools-wrapper/add-darwin-ldflags-before.sh        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
index 75d9484846a8..c69a1b3b3a4d 100644
--- a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
+++ b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
@@ -20,6 +20,7 @@
 havePlatformVersionFlag=
 haveDarwinSDKVersion=
 haveDarwinPlatformVersion=
+minVersionIndex=
 
 # Roles will set by add-flags.sh, but add-flags.sh can be skipped when the
 # cc-wrapper has added the linker flags. Both the cc-wrapper and the binutils
@@ -40,6 +41,7 @@ while (( n < nParams )); do
         # the current platform
         -@darwinPlatform@_version_min)
             haveDarwinPlatformVersion=1
+            minVersionIndex=$n
             ;;
 
         # legacy aliases
@@ -71,6 +73,13 @@ if [ ! "$havePlatformVersionFlag" ]; then
     if [ ! "$haveDarwinSDKVersion" ] && [ ! "$haveDarwinPlatformVersion" ]; then
         # Nothing provided. Use the modern "-platform_version" to set both.
         extraBefore+=(-platform_version @darwinPlatform@ "${@darwinMinVersionVariable@_@suffixSalt@:-@darwinMinVersion@}" @darwinSdkVersion@)
+    elif [ ! "$haveDarwinSDKVersion" ] && [ "$minVersionIndex" ]; then
+        # Only the platform version was provided. Use "-platform_version" to set both.
+        params=(
+            "${params[@]:0:minVersionIndex}"
+            -platform_version @darwinPlatform@ "${params[minVersionIndex+1]-}" @darwinSdkVersion@
+            "${params[@]:minVersionIndex+2}"
+        )
     elif [ ! "$haveDarwinSDKVersion" ]; then
         # Add missing sdk version
         extraBefore+=(-sdk_version @darwinSdkVersion@)

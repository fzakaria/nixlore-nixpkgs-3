From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onnxruntime: accept microsoft-gsl 5
Date: Sat, 26 Dec 2026 20:02:09 +0000
Message-ID: <607742.patch.43794b1e551d@nixpkgs.nixlore.dev>
In-Reply-To: <607742@nixpkgs.nixlore.dev>
References: <607742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607742/commits/43794b1e551d09c069b94d6cce4e80af0dbc63f5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../onnxruntime/accept-microsoft-gsl-5.patch  | 31 +++++++++++++++++++
 pkgs/by-name/on/onnxruntime/package.nix       |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime/accept-microsoft-gsl-5.patch

diff --git a/pkgs/by-name/on/onnxruntime/accept-microsoft-gsl-5.patch b/pkgs/by-name/on/onnxruntime/accept-microsoft-gsl-5.patch
new file mode 100644
index 000000000000..ac46e27181f0
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/accept-microsoft-gsl-5.patch
@@ -0,0 +1,31 @@
+From 2cd92c0364f1ff22823220e300a53d414e45d3e9 Mon Sep 17 00:00:00 2001
+From: Joel Kiptoo <deusjoel150@gmail.com>
+Date: Mon, 12 Oct 2026 13:41:18 +0300
+Subject: [PATCH] Accept an installed Microsoft.GSL 5
+
+---
+ cmake/external/onnxruntime_external_deps.cmake | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/cmake/external/onnxruntime_external_deps.cmake b/cmake/external/onnxruntime_external_deps.cmake
+index b7bc9aff89c084da5d12fbc4dd7bafcabd0576d4..cbe8556d607a36b050315468fcc87e21d7c50878 100644
+--- a/cmake/external/onnxruntime_external_deps.cmake
++++ b/cmake/external/onnxruntime_external_deps.cmake
+@@ -425,11 +425,16 @@ onnxruntime_fetchcontent_declare(
+   # containing microsoft/GSL#1213 (commit 543d0dd).
+   PATCH_COMMAND ${Patch_EXECUTABLE} --binary --ignore-whitespace -p1 < ${PROJECT_SOURCE_DIR}/patches/gsl/1213.patch
+   EXCLUDE_FROM_ALL
+-  FIND_PACKAGE_ARGS 4.0 NAMES Microsoft.GSL
++  # Microsoft.GSL's version file only accepts the same major version, so no
++  # version is requested here and the minimum is checked below.
++  FIND_PACKAGE_ARGS NAMES Microsoft.GSL
+ )
+ set(GSL_TARGET "Microsoft.GSL::GSL")
+ set(GSL_INCLUDE_DIR "$<TARGET_PROPERTY:${GSL_TARGET},INTERFACE_INCLUDE_DIRECTORIES>")
+ onnxruntime_fetchcontent_makeavailable(GSL)
++if (GSL_FOUND AND GSL_VERSION VERSION_LESS 4.0)
++  message(FATAL_ERROR "Microsoft.GSL ${GSL_VERSION} was found, but 4.0 or newer is required")
++endif()
+ 
+ if (NOT GSL_FOUND AND NOT onnxruntime_BUILD_SHARED_LIB)
+   install(TARGETS GSL EXPORT ${PROJECT_NAME}Targets
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..667d7bc6190f 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -150,6 +150,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # https://github.com/microsoft/onnxruntime/issues/9155
     # Patch adapted from https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch
     ./remove-MATH_NO_EXCEPT-macro.patch
+
+    # https://github.com/microsoft/onnxruntime/pull/33302
+    ./accept-microsoft-gsl-5.patch
   ]
   ++ lib.optionals cudaSupport [
     # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream

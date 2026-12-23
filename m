From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpulimit: 0.2 -> 1.0.3, switch to denji's fork
Date: Wed, 23 Dec 2026 02:31:53 +0000
Message-ID: <606246.patch.d4ebc74d2483@nixpkgs.nixlore.dev>
In-Reply-To: <606246@nixpkgs.nixlore.dev>
References: <606246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606246/commits/d4ebc74d24830b11b6cdec4c88c223ca6fff265e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Apple silicon, cpulimit 0.2 treats Mach ticks as nanoseconds.
That can let a process use more than 40 times its CPU limit.

The original project's main branch hasn't changed since 2015.
The denji fork fixes the time conversion and other issues. It also
addresses build issues we encountered.
---
 .../cp/cpulimit/get-missing-basename.patch    | 12 ---------
 pkgs/by-name/cp/cpulimit/package.nix          | 25 ++++++++-----------
 .../cp/cpulimit/remove-sys-sysctl.h.patch     | 21 ----------------
 3 files changed, 11 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/cp/cpulimit/get-missing-basename.patch
 delete mode 100644 pkgs/by-name/cp/cpulimit/remove-sys-sysctl.h.patch

diff --git a/pkgs/by-name/cp/cpulimit/get-missing-basename.patch b/pkgs/by-name/cp/cpulimit/get-missing-basename.patch
deleted file mode 100644
index d27eda0b6fa9..000000000000
--- a/pkgs/by-name/cp/cpulimit/get-missing-basename.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/process_group.c b/src/process_group.c
-index 06d73a6..3ca66b0 100644
---- a/src/process_group.c
-+++ b/src/process_group.c
-@@ -20,6 +20,7 @@
-  */
- 
- #include <string.h>
-+#include <libgen.h>
- #include <stdlib.h>
- #include <limits.h>
- #include <sys/time.h>
diff --git a/pkgs/by-name/cp/cpulimit/package.nix b/pkgs/by-name/cp/cpulimit/package.nix
index 0c99b63edaa5..bcbde4dd8f12 100644
--- a/pkgs/by-name/cp/cpulimit/package.nix
+++ b/pkgs/by-name/cp/cpulimit/package.nix
@@ -2,33 +2,30 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  procps,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpulimit";
-  version = "0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
-    owner = "opsengine";
+    owner = "denji";
     repo = "cpulimit";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1dz045yhcsw1rdamzpz4bk8mw888in7fyqk1q1b3m1yk4pd1ahkh";
+    tag = finalAttrs.version;
+    hash = "sha256-6J/Gpuv4tVnyZ7xHLTKF9aQsBObH5/415fqJw6A4/ww=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  enableParallelBuilding = true;
 
-  patches = [
-    ./remove-sys-sysctl.h.patch
-    ./get-missing-basename.patch
-  ];
+  doCheck = true;
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ procps ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp src/cpulimit $out/bin
-  '';
+  installFlags = [ "PREFIX=$(out)" ];
 
   meta = {
-    homepage = "https://github.com/opsengine/cpulimit";
+    homepage = "https://github.com/denji/cpulimit";
+    changelog = "https://github.com/denji/cpulimit/releases/tag/${finalAttrs.version}";
     description = "CPU usage limiter";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/cp/cpulimit/remove-sys-sysctl.h.patch b/pkgs/by-name/cp/cpulimit/remove-sys-sysctl.h.patch
deleted file mode 100644
index a152cab3acc7..000000000000
--- a/pkgs/by-name/cp/cpulimit/remove-sys-sysctl.h.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Remove references to sys/sysctl.h which were deprecated long ago.
-
-diff --git a/src/cpulimit.c b/src/cpulimit.c
-index 50eabea..eba4615 100644
---- a/src/cpulimit.c
-+++ b/src/cpulimit.c
-@@ -38,7 +38,9 @@
- #include <string.h>
- #include <sys/stat.h>
- #include <sys/time.h>
-+#ifdef __APPLE__
- #include <sys/sysctl.h>
-+#endif
- #include <sys/resource.h>
- #include <sys/types.h>
- #include <sys/wait.h>
-
--#ifdef __APPLE__ || __FREEBSD__
-+#if defined(__APPLE__) || defined(__FREEBSD__)
- #include <libgen.h>
- #endif
\ No newline at end of file

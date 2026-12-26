From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: fix platform names in Linux cross-builds
Date: Sat, 26 Dec 2026 21:27:29 +0000
Message-ID: <607776.patch.52ae8ce0d01e@nixpkgs.nixlore.dev>
In-Reply-To: <607776@nixpkgs.nixlore.dev>
References: <607776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607776/commits/52ae8ce0d01e747aff725bec317246d89bd72a64
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../interpreters/python/cpython/default.nix   | 44 ++++++++++---------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 2fb9abbc269a..70dc4a9d210d 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -335,27 +335,24 @@ let
   # win32 is added by Fedora’s patch
   machdep = if stdenv.hostPlatform.isWindows then "win32" else stdenv.hostPlatform.parsed.kernel.name;
 
-  # https://github.com/python/cpython/blob/e488e300f5c01289c10906c2e53a8e43d6de32d8/configure.ac#L428
-  # The configure script uses "arm" as the CPU name for all 32-bit ARM
-  # variants when cross-compiling, but native builds include the version
-  # suffix, so we do the same.
-  pythonHostPlatform =
-    let
-      cpu =
-        {
-          # According to PEP600, Python's name for the Power PC
-          # architecture is "ppc", not "powerpc".  Without the Rosetta
-          # Stone below, the PEP600 requirement that "${ARCH} matches
-          # the return value from distutils.util.get_platform()" fails.
-          # https://peps.python.org/pep-0600/
-          powerpc = "ppc";
-          powerpcle = "ppcle";
-          powerpc64 = "ppc64";
-          powerpc64le = "ppc64le";
-        }
-        .${stdenv.hostPlatform.parsed.cpu.name} or stdenv.hostPlatform.parsed.cpu.name;
-    in
-    "${machdep}-${cpu}";
+  pythonHostPlatform = "${machdep}-${stdenv.hostPlatform.uname.processor}";
+
+  # configure drops the ARM version and uses GNU CPU names for PowerPC and MIPS64EL.
+  # https://github.com/python/cpython/pull/164671
+  overrideHostPlatform =
+    with stdenv.hostPlatform;
+    passthru.pythonAtLeast "3.14"
+    && stdenv.buildPlatform != stdenv.hostPlatform
+    && isLinux
+    && (
+      isPower
+      || lib.elem parsed.cpu.name [
+        "armv5tel"
+        "armv6l"
+        "armv7l"
+        "mips64el"
+      ]
+    );
 
   execSuffix = stdenv.hostPlatform.extensions.executable;
 in
@@ -573,6 +570,11 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_func_dlopen=no"
   ];
 
+  # Use the same platform name in build-details.json and the setup hook.
+  ${if overrideHostPlatform then "makeFlags" else null} = [
+    "_PYTHON_HOST_PLATFORM=${pythonHostPlatform}"
+  ];
+
   preConfigure = ''
     # Attempt to purify some of the host info collection
     sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' config.guess

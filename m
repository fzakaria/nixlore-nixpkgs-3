From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lean4: run test suite
Date: Thu, 12 Nov 2026 23:14:41 +0000
Message-ID: <587419.patch.e88e8429eeb7@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/e88e8429eeb76559aa6631b38b1f6986ccf5735a
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231441.3y9E7TGrFEuAvyXAt8wa_XLTKejfJeZ0ax1FIIxDTVo@z>

---
 .../le/lean4/macos-test-flags-gnu.patch       | 42 ++++++++++++
 pkgs/by-name/le/lean4/package.nix             | 67 +++++++++++++++----
 2 files changed, 95 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/le/lean4/macos-test-flags-gnu.patch

diff --git a/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch b/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch
new file mode 100644
index 000000000000..e7d6c6254e99
--- /dev/null
+++ b/pkgs/by-name/le/lean4/macos-test-flags-gnu.patch
@@ -0,0 +1,42 @@
+diff --git a/tests/lake/tests/common.sh b/tests/lake/tests/common.sh
+index 6d2c7023a4..2f8d544145 100644
+--- a/tests/lake/tests/common.sh
++++ b/tests/lake/tests/common.sh
+@@ -29,15 +29,9 @@ LIB_PREFIX=lib
+ SHARED_LIB_EXT=so
+ fi
+ 
+-if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
+-  sed_i() { sed -i '' "$@"; }
+-  stat_ch() { stat -f %l -- "$1"; }
+-  TAIL=gtail
+-else
+-  sed_i() { sed -i "$@"; }
+-  stat_ch() { stat -c %h -- "$1"; }
+-  TAIL=tail
+-fi
++sed_i() { sed -i "$@"; }
++stat_ch() { stat -c %h -- "$1"; }
++TAIL=tail
+ 
+ if [ "$OS" = Windows_NT ]; then
+   norm_path() { cygpath -u "$1";  }
+diff --git a/tests/pkg/ver_clash/run_test.sh b/tests/pkg/ver_clash/run_test.sh
+index ee7b1ef6a4..fc81bdb67e 100644
+--- a/tests/pkg/ver_clash/run_test.sh
++++ b/tests/pkg/ver_clash/run_test.sh
+@@ -31,13 +31,7 @@ cd "$WORK_DIR"
+ # Since committing a Git repository to a Git repository is not well-supported,
+ # We reinitialize the repositories on each test.
+ 
+-# Stolen from the lake test suite
+-UNAME="$(uname)"
+-if [ "$UNAME" = Darwin ] || [ "$UNAME" = FreeBSD ]; then
+-  sed_i() { sed -i '' "$@"; }
+-else
+-  sed_i() { sed -i "$@"; }
+-fi
++sed_i() { sed -i "$@"; }
+ 
+ # Stolen from the lake test suite
+ init_git() {
diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8596eb305485..8d474fb65eb6 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -5,6 +5,8 @@
   cctools,
   fetchFromGitHub,
   gitMinimal,
+  runtimeShell,
+  which,
   gmp,
   cadical,
   leangz,
@@ -13,7 +15,11 @@
   pkg-config,
   libuv,
   enableMimalloc ? true,
+  ctestCheckHook,
+  coreutils,
   perl,
+  python3,
+  tzdata,
   versionCheckHook,
 
   # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
@@ -45,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WjyIRo2BvfnNq13r+YSnTc6VaYupKJIsgfQhFBMa0aU=";
   };
 
+  patches = [
+    # Darwin's stdenv uses GNU sed and the GNU coreutils
+    ./macos-test-flags-gnu.patch
+  ];
+
   postPatch =
     let
       pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
@@ -56,16 +67,21 @@ stdenv.mkDerivation (finalAttrs: {
         stage0/src/CMakeLists.txt \
         stage0/src/runtime/CMakeLists.txt \
         --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
-    ''
-    # Remove tests that fails in sandbox.
-    # It expects `sourceRoot` to be a git repository.
-    + ''
-      rm -rf src/lake/examples/git/
-    '';
 
-  preConfigure = ''
-    patchShebangs stage0/src/bin/ src/bin/
-  '';
+      patchShebangs --build stage0/src/bin/ src/bin/ tests/
+
+      substituteInPlace src/lean.mk.in \
+        --replace-fail 'SHELL = /usr/bin/env bash' \
+                      'SHELL = ${runtimeShell}'
+
+      substituteInPlace src/lake/Lake/CLI/Check.lean \
+        --replace-fail 'cmd := "which"' \
+                      'cmd := "${lib.getExe which}"'
+
+      substituteInPlace tests/lake/tests/fake-bwrap.sh \
+        --replace-fail 'ENV_BIN=/usr/bin/env' \
+                      'ENV_BIN=${coreutils}/bin/env'
+    '';
 
   nativeBuildInputs = [
     cadical'
@@ -90,11 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${cadical'}/bin
   '';
 
-  nativeCheckInputs = [
-    gitMinimal
-    perl
-  ];
-
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
   mimalloc-src = fetchFromGitHub {
@@ -133,6 +144,34 @@ stdenv.mkDerivation (finalAttrs: {
     "stage${toString leanStage}"
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+    perl
+    python3
+    tzdata
+  ];
+
+  ctestFlags = [
+    "--test-dir"
+    "stage${toString leanStage}"
+  ];
+
+  disabledTests = [
+    # Assumes we are in a git repo
+    "lint.py"
+
+    # Fails without network access
+    "elab/async_dns.lean"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fails on Darwin
+    "elab/async_systems_info.lean"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  doCheck = true;
+
   installFlags = [
     "-C"
     "stage${toString leanStage}"
